import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:mbg_map_batch_go/data/school.dart';

import 'map_config.dart';
import 'map_route.dart';

/// Fetches road-following polyline geometry from the public OSRM API.
///
/// Results are cached in memory per waypoint sequence. Synthetic school routes
/// and any network error, timeout, or invalid response return `null` so callers
/// cleanly fall back to straight-line polylines without affecting optimization
/// or `TravelMatrix`.
class OsrmRouteService {
  OsrmRouteService({
    http.Client? client,
    this.timeout = const Duration(seconds: 4),
    this.baseUrl = 'https://router.project-osrm.org',
    this.maxConcurrent = 2,
  })  : _client = client ?? http.Client(),
        _ownsClient = client == null;

  final http.Client _client;
  final bool _ownsClient;
  final Duration timeout;
  final String baseUrl;
  final int maxConcurrent;

  final Map<String, List<LatLng>> _cache = {};

  /// Releases the internal HTTP client if it was created by this service.
  void close() {
    if (_ownsClient) {
      _client.close();
    }
  }

  /// Fetches road coordinates for `depot -> stops` (skipping duplicate depot).
  /// Returns `null` for synthetic data, on failure, or if fewer than 2 distinct
  /// waypoints exist.
  Future<List<LatLng>?> fetchRoadPath({
    required School depot,
    required List<School> stops,
  }) async {
    if (depot.isSynthetic || stops.any((s) => s.isSynthetic)) {
      return null;
    }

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
      final response = await _client
          .get(
            uri,
            headers: kIsWeb
                ? null
                : const {'User-Agent': MapConfig.userAgentPackageName},
          )
          .timeout(timeout);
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

  /// Resolves [pathPoints] for all [routes] with bounded concurrency.
  /// Routes whose OSRM lookup fails or that use synthetic schools keep
  /// `pathPoints == null` (straight-line fallback).
  Future<List<MapVehicleRoute>> resolveRoutes({
    required School depot,
    required List<MapVehicleRoute> routes,
  }) async {
    final resolved = List<MapVehicleRoute>.from(routes);
    final batchSize = maxConcurrent < 1 ? 1 : maxConcurrent;

    for (var start = 0; start < routes.length; start += batchSize) {
      final end = (start + batchSize).clamp(0, routes.length);
      final indices = [for (var i = start; i < end; i++) i];
      await Future.wait(
        indices.map((i) async {
          final route = routes[i];
          if (route.stops.isEmpty) return;
          final path = await fetchRoadPath(depot: depot, stops: route.stops);
          if (path != null) {
            resolved[i] = route.copyWith(pathPoints: path);
          }
        }),
      );
    }

    return resolved;
  }
}
