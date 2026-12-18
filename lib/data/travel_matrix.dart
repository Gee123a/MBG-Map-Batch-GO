import 'geo_utils.dart';
import 'school.dart';

/// Traffic multiplier from the proposal when traffic jam mode is active.
const double kTrafficJamFactor = 1.5;

/// Travel duration (minutes) and distance (km) matrix between locations.
///
/// Indices correspond to the ordered list of locations (`0` is the depot).
class TravelMatrix {
  TravelMatrix({
    required this.locationIds,
    required this.durationsMin,
    required this.distancesKm,
  }) : _indexById = {
         for (var i = 0; i < locationIds.length; i++) locationIds[i]: i,
       } {
    final n = locationIds.length;
    if (durationsMin.length != n || distancesKm.length != n) {
      throw ArgumentError(
        'Matrix row count must match locationIds length ($n).',
      );
    }
    for (var i = 0; i < n; i++) {
      if (durationsMin[i].length != n || distancesKm[i].length != n) {
        throw ArgumentError(
          'Matrix column count at row $i must match locationIds length ($n).',
        );
      }
    }
  }

  final List<String> locationIds;
  final List<List<double>> durationsMin;
  final List<List<double>> distancesKm;
  final Map<String, int> _indexById;

  int get size => locationIds.length;

  /// Returns `true` if both [fromId] and [toId] exist in the matrix.
  bool hasPair(String fromId, String toId) {
    return _indexById.containsKey(fromId) && _indexById.containsKey(toId);
  }

  /// Travel duration in minutes from [fromId] to [toId].
  /// Applies [kTrafficJamFactor] (`1.5x`) when [isTrafficJam] is `true`.
  double durationMin(String fromId, String toId, {bool isTrafficJam = false}) {
    final fromIdx = _requireIndex(fromId);
    final toIdx = _requireIndex(toId);
    final base = durationsMin[fromIdx][toIdx];
    return isTrafficJam ? base * kTrafficJamFactor : base;
  }

  /// Travel distance in kilometers from [fromId] to [toId].
  double distanceKm(String fromId, String toId) {
    final fromIdx = _requireIndex(fromId);
    final toIdx = _requireIndex(toId);
    return distancesKm[fromIdx][toIdx];
  }

  int _requireIndex(String id) {
    final idx = _indexById[id];
    if (idx == null) {
      throw ArgumentError.value(id, 'id', 'Unknown location id in TravelMatrix');
    }
    return idx;
  }

  factory TravelMatrix.fromJson(Map<String, dynamic> json) {
    final ids = (json['location_ids'] as List<dynamic>).cast<String>();
    final durations = (json['durations_min'] as List<dynamic>)
        .map(
          (row) => (row as List<dynamic>)
              .map((v) => (v as num).toDouble())
              .toList(),
        )
        .toList();
    final distances = (json['distances_km'] as List<dynamic>)
        .map(
          (row) => (row as List<dynamic>)
              .map((v) => (v as num).toDouble())
              .toList(),
        )
        .toList();
    return TravelMatrix(
      locationIds: ids,
      durationsMin: durations,
      distancesKm: distances,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'location_ids': locationIds,
      'durations_min': durationsMin,
      'distances_km': distancesKm,
    };
  }

  /// Builds a travel matrix from Haversine distances using [roadFactor] (`1.3`)
  /// and [avgSpeedKmh] (`25.0`), suitable for synthetic school scenarios.
  factory TravelMatrix.fromHaversine({
    required School depot,
    required List<School> schools,
    double roadFactor = 1.3,
    double avgSpeedKmh = 25.0,
  }) {
    if (roadFactor <= 0) {
      throw ArgumentError.value(roadFactor, 'roadFactor', 'Must be positive');
    }
    if (avgSpeedKmh <= 0) {
      throw ArgumentError.value(avgSpeedKmh, 'avgSpeedKmh', 'Must be positive');
    }

    final locations = <School>[depot, ...schools];
    final n = locations.length;
    final ids = locations.map((s) => s.id).toList();
    final distances = List.generate(n, (_) => List<double>.filled(n, 0.0));
    final durations = List.generate(n, (_) => List<double>.filled(n, 0.0));

    for (var i = 0; i < n; i++) {
      for (var j = 0; j < n; j++) {
        if (i == j) continue;
        final km =
            haversineKm(
              locations[i].lat,
              locations[i].lng,
              locations[j].lat,
              locations[j].lng,
            ) *
            roadFactor;
        final roundedKm = double.parse(km.toStringAsFixed(3));
        final mins = (roundedKm / avgSpeedKmh) * 60.0;
        distances[i][j] = roundedKm;
        durations[i][j] = double.parse(mins.toStringAsFixed(2));
      }
    }

    return TravelMatrix(
      locationIds: ids,
      durationsMin: durations,
      distancesKm: distances,
    );
  }
}
