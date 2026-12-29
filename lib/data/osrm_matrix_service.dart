import 'dart:convert';

import 'package:http/http.dart' as http;

import 'school.dart';
import 'sppg_catalog.dart';
import 'travel_matrix.dart';

const String kDefaultOsrmTableBaseUrl =
    'https://router.project-osrm.org/table/v1/driving';

/// Result of resolving a [TravelMatrix] via OSRM or Haversine fallback.
class OsrmMatrixResult {
  const OsrmMatrixResult({
    required this.matrix,
    required this.source,
    required this.isFallback,
  });

  final TravelMatrix matrix;
  final String source;
  final bool isFallback;
}

/// Fetches real driving duration & distance matrices from OSRM without an API key.
///
/// Works for `assets/data/schools.json`, user-entered datasets, and verified
/// [GeocodedAnchor] sets from [SppgCatalog].
class OsrmMatrixService {
  const OsrmMatrixService({
    this.baseUrl = kDefaultOsrmTableBaseUrl,
    this.timeout = const Duration(seconds: 20),
  });

  final String baseUrl;
  final Duration timeout;

  /// Builds the OSRM table API URL for an ordered list of `(lng, lat)` pairs.
  Uri buildTableUri(List<({double lat, double lng})> coords) {
    final coordList = coords.map((c) => '${c.lng},${c.lat}').join(';');
    return Uri.parse('$baseUrl/$coordList?annotations=duration,distance');
  }

  /// Parses an OSRM `/table/v1/driving` JSON payload into a [TravelMatrix].
  ///
  /// Throws [FormatException] when OSRM reports an error or returns any `null`
  /// unreachable route so callers never silently store `0` minutes.
  static TravelMatrix parseResponse({
    required List<String> locationIds,
    required String rawJson,
  }) {
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final code = decoded['code'] as String?;
    if (code != 'Ok') {
      throw FormatException(
        'OSRM returned code=$code: ${decoded['message'] ?? ''}',
      );
    }

    final rawDurations = decoded['durations'] as List<dynamic>?;
    final rawDistances = decoded['distances'] as List<dynamic>?;
    if (rawDurations == null || rawDistances == null) {
      throw const FormatException(
        'OSRM response missing durations or distances.',
      );
    }

    final n = locationIds.length;
    if (rawDurations.length != n || rawDistances.length != n) {
      throw FormatException(
        'OSRM matrix size does not match locationIds length ($n).',
      );
    }

    final durationsMin = List.generate(n, (i) {
      final row = rawDurations[i] as List<dynamic>;
      return List.generate(n, (j) {
        if (i == j) return 0.0;
        final val = row[j] as num?;
        if (val == null) {
          throw FormatException(
            'No OSRM road route for ${locationIds[i]} -> ${locationIds[j]}',
          );
        }
        return double.parse((val.toDouble() / 60.0).toStringAsFixed(2));
      });
    });

    final distancesKm = List.generate(n, (i) {
      final row = rawDistances[i] as List<dynamic>;
      return List.generate(n, (j) {
        if (i == j) return 0.0;
        final val = row[j] as num?;
        if (val == null) {
          throw FormatException(
            'No OSRM road distance for ${locationIds[i]} -> ${locationIds[j]}',
          );
        }
        return double.parse((val.toDouble() / 1000.0).toStringAsFixed(3));
      });
    });

    return TravelMatrix(
      locationIds: locationIds,
      durationsMin: durationsMin,
      distancesKm: distancesKm,
    );
  }

  /// Fetches an OSRM matrix for `[depot, ...schools]`.
  Future<TravelMatrix> fetchForDataset({
    required School depot,
    required List<School> schools,
    http.Client? client,
  }) async {
    final locations = <School>[depot, ...schools];
    return fetchForCoordinates(
      locationIds: locations.map((s) => s.id).toList(),
      coords: locations.map((s) => (lat: s.lat, lng: s.lng)).toList(),
      client: client,
    );
  }

  /// Fetches an OSRM matrix for verified [GeocodedAnchor] rows only.
  ///
  /// Throws [ArgumentError] if fewer than 2 anchors have coordinates.
  Future<TravelMatrix> fetchForAnchors({
    required List<GeocodedAnchor> anchors,
    http.Client? client,
  }) async {
    final verified = anchors.where((a) => a.hasCoordinates).toList();
    if (verified.length < 2) {
      throw ArgumentError(
        'Need at least 2 verified geocoded anchors for OSRM routing, '
        'got ${verified.length}.',
      );
    }
    return fetchForCoordinates(
      locationIds: verified.map((a) => a.id ?? a.name).toList(),
      coords: verified.map((a) => (lat: a.bestLat!, lng: a.bestLng!)).toList(),
      client: client,
    );
  }

  /// Fetches an OSRM matrix for arbitrary ordered coordinates.
  Future<TravelMatrix> fetchForCoordinates({
    required List<String> locationIds,
    required List<({double lat, double lng})> coords,
    http.Client? client,
  }) async {
    if (locationIds.length != coords.length) {
      throw ArgumentError('locationIds and coords must have the same length.');
    }
    if (locationIds.length < 2) {
      throw ArgumentError('Need at least 2 locations for an OSRM matrix.');
    }

    final ownsClient = client == null;
    final httpClient = client ?? http.Client();
    try {
      final response = await httpClient
          .get(
            buildTableUri(coords),
            headers: const {
              'User-Agent': 'MBG-Map-Batch-GO/1.0 (school-meal-routing)',
            },
          )
          .timeout(timeout);
      if (response.statusCode != 200) {
        throw FormatException(
          'OSRM HTTP ${response.statusCode}: ${response.body}',
        );
      }
      return parseResponse(locationIds: locationIds, rawJson: response.body);
    } finally {
      if (ownsClient) httpClient.close();
    }
  }

  /// Tries OSRM first and falls back to Haversine only if the network fails.
  Future<OsrmMatrixResult> fetchWithFallback({
    required School depot,
    required List<School> schools,
    http.Client? client,
  }) async {
    try {
      final matrix = await fetchForDataset(
        depot: depot,
        schools: schools,
        client: client,
      );
      return OsrmMatrixResult(
        matrix: matrix,
        source: 'osrm_driving_car',
        isFallback: false,
      );
    } catch (_) {
      return OsrmMatrixResult(
        matrix: TravelMatrix.fromHaversine(depot: depot, schools: schools),
        source: 'haversine_fallback_osrm_unavailable',
        isFallback: true,
      );
    }
  }
}
