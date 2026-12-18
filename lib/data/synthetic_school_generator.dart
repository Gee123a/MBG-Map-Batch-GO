import 'dart:math';

import 'geo_utils.dart' as geo;
import 'school.dart';

/// Generates synthetic school scenarios (10, 15, or 20 schools) within [radiusKm]
/// of a depot, all labeled with `isSynthetic: true`.
class SyntheticSchoolGenerator {

  /// Generates [count] synthetic schools around ([depotLat], [depotLng]) within
  /// [radiusKm] (default 6.0 km per proposal), using [seed] for reproducibility.
  static List<School> generate({
    required int count,
    required double depotLat,
    required double depotLng,
    double radiusKm = 6.0,
    int seed = 42,
    int minPortions = 100,
    int maxPortions = 450,
    List<int> serveTimesMin = const [660, 690, 720],
  }) {
    if (count <= 0) {
      throw ArgumentError.value(count, 'count', 'Must be positive');
    }
    if (radiusKm <= 0) {
      throw ArgumentError.value(radiusKm, 'radiusKm', 'Must be positive');
    }

    final rng = Random(seed);
    final schools = <School>[];
    final latRad = depotLat * pi / 180.0;
    final kmPerDegLat = (geo.kEarthRadiusKm * pi) / 180.0;
    final kmPerDegLng = kmPerDegLat * cos(latRad);

    for (var i = 1; i <= count; i++) {
      // sqrt(u) gives uniform area distribution inside the 6 km circle.
      final distKm = radiusKm * sqrt(rng.nextDouble());
      final angle = 2.0 * pi * rng.nextDouble();
      final dLat = (distKm * cos(angle)) / kmPerDegLat;
      final dLng = (distKm * sin(angle)) / kmPerDegLng;

      final portions =
          minPortions + rng.nextInt((maxPortions - minPortions) + 1);
      final serveTime = serveTimesMin[rng.nextInt(serveTimesMin.length)];

      schools.add(
        School(
          id: 'syn_school_${seed}_$i',
          name: 'Sekolah Sintetis $i (Seed $seed)',
          lat: depotLat + dLat,
          lng: depotLng + dLng,
          portionCount: portions,
          serveTimeMin: serveTime,
          isSynthetic: true,
        ),
      );
    }
    return schools;
  }

  /// Great-circle Haversine distance in kilometers between two coordinates.
  static double haversineKm(
    double lat1,
    double lng1,
    double lat2,
    double lng2,
  ) => geo.haversineKm(lat1, lng1, lat2, lng2);
}
