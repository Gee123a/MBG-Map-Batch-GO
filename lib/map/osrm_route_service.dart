import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:mbg_map_batch_go/data/school.dart';

import 'map_route.dart';

/// Fetches road-following polyline geometry from the public OSRM API.
///
/// Results are cached in memory per waypoint sequence. Any network error,
/// timeout, or invalid response returns `null` so callers cleanly fall back
/// to straight-line polylines without affecting optimization or `TravelMatrix`.
class OsrmRouteService {
  OsrmRouteService({
    http.Client? client,
    this.timeout = const Duration(seconds: 4),
    this.baseUrl = 'https://router.project-osrm.org',
  }) : _client = client ?? http.Client();

  final http.Client _client;
  final Duration timeout;
  final String baseUrl;

  final Map<String, List<LatLng>> _cache = {};

  /// Fetches road coordinates for `depot -> stops` (skipping duplicate depot).
  /// Returns `null` on failure or if fewer than 2 distinct waypoints exist.
  Future<List<LatLng>?> fetchRoadPath({
    required School depot,
    required List<School> stops,
  }) async {
    final waypoints = <School>[
      depot,
      ...stops.where((s) => s.id != depot.id),
    ];
    if (waypoints.length < 2) return null;

    final coordsParam = waypoints
        .map((s) => '${s.lng.toStringAsFixed(6)},${s.lat.toStringAsFixed(6)}')
        .join(';');

    final cached = _cache[coordsParam];
    if (cached != null) return cached;

    final uri = Uri.parse(
      '$baseUrl/route/v1/driving/$coordsParam?overview=full&geometries=geojson',
    );

    try {
      final response = await _client.get(uri).timeout(timeout);
      if (response.statusCode != 200) return null;

      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) return null;
      final routes = decoded['routes'];
      if (routes is! List || routes.isEmpty) return null;

      final firstRoute = routes.first;
      if (firstRoute is! Map<String, dynamic>) return null;
      final geometry = firstRoute['geometry'];
      if (geometry is! Map<String, dynamic>) return null;
      final rawCoords = geometry['coordinates'];
      if (rawCoords is! List || rawCoords.length < 2) return null;

      final points = <LatLng>[];
      for (final item in rawCoords) {
        if (item is List && item.length >= 2) {
          final lng = (item[0] as num).toDouble();
          final lat = (item[1] as num).toDouble();
          points.add(LatLng(lat, lng));
        }
      }
      if (points.length < 2) return null;

      _cache[coordsParam] = points;
      return points;
    } catch (_) {
      return null;
    }
  }

  /// Resolves [pathPoints] for all [routes] in parallel.
  /// Routes whose OSRM lookup fails keep `pathPoints == null` (straight-line fallback).
  Future<List<MapVehicleRoute>> resolveRoutes({
    required School depot,
    required List<MapVehicleRoute> routes,
  }) async {
    return Future.wait(
      routes.map((route) async {
        if (route.stops.isEmpty) return route;
        final path = await fetchRoadPath(depot: depot, stops: route.stops);
        return path == null ? route : route.copyWith(pathPoints: path);
      }),
    );
  }
}
