import 'dart:math';

import 'school.dart';
import 'synthetic_school_generator.dart';

/// Clusters schools geographically into `k` groups (typically matching vehicle
/// count) using k-means over `(lat, lng)` with Haversine distance.
class KMeansClusterer {
  /// Partitions [schools] into `min(k, schools.length)` non-empty clusters.
  ///
  /// Uses a deterministic [seed] for initial centroid selection and re-seeds
  /// any empty cluster to the school farthest from its assigned centroid.
  static List<List<School>> cluster({
    required List<School> schools,
    required int k,
    int maxIterations = 50,
    int seed = 42,
  }) {
    if (k <= 0) {
      throw ArgumentError.value(k, 'k', 'Number of clusters must be positive');
    }
    if (schools.isEmpty) {
      return const [];
    }

    final effectiveK = min(k, schools.length);
    if (effectiveK == 1) {
      return [List<School>.from(schools)];
    }

    final rng = Random(seed);
    final centroids = _initCentroids(schools, effectiveK, rng);
    var assignments = List<int>.filled(schools.length, 0);

    for (var iter = 0; iter < maxIterations; iter++) {
      var changed = false;

      // Assignment step.
      for (var i = 0; i < schools.length; i++) {
        final s = schools[i];
        var bestCluster = 0;
        var bestDist = double.infinity;
        for (var c = 0; c < effectiveK; c++) {
          final dist = SyntheticSchoolGenerator.haversineKm(
            s.lat,
            s.lng,
            centroids[c].lat,
            centroids[c].lng,
          );
          if (dist < bestDist) {
            bestDist = dist;
            bestCluster = c;
          }
        }
        if (assignments[i] != bestCluster) {
          assignments[i] = bestCluster;
          changed = true;
        }
      }

      if (!changed && iter > 0) {
        break;
      }

      // Update step.
      final buckets = List.generate(effectiveK, (_) => <School>[]);
      for (var i = 0; i < schools.length; i++) {
        buckets[assignments[i]].add(schools[i]);
      }

      for (var c = 0; c < effectiveK; c++) {
        if (buckets[c].isEmpty) {
          // Re-seed empty cluster to the farthest school from its centroid.
          final farthest = _findFarthestSchool(schools, assignments, centroids);
          centroids[c] = (lat: farthest.lat, lng: farthest.lng);
        } else {
          final meanLat =
              buckets[c].fold<double>(0.0, (sum, s) => sum + s.lat) /
              buckets[c].length;
          final meanLng =
              buckets[c].fold<double>(0.0, (sum, s) => sum + s.lng) /
              buckets[c].length;
          centroids[c] = (lat: meanLat, lng: meanLng);
        }
      }
    }

    final finalBuckets = List.generate(effectiveK, (_) => <School>[]);
    for (var i = 0; i < schools.length; i++) {
      finalBuckets[assignments[i]].add(schools[i]);
    }
    return finalBuckets.where((b) => b.isNotEmpty).toList();
  }

  static List<({double lat, double lng})> _initCentroids(
    List<School> schools,
    int k,
    Random rng,
  ) {
    final indices = List<int>.generate(schools.length, (i) => i)..shuffle(rng);
    return [
      for (var i = 0; i < k; i++)
        (lat: schools[indices[i]].lat, lng: schools[indices[i]].lng),
    ];
  }

  static School _findFarthestSchool(
    List<School> schools,
    List<int> assignments,
    List<({double lat, double lng})> centroids,
  ) {
    var farthest = schools.first;
    var maxDist = -1.0;
    for (var i = 0; i < schools.length; i++) {
      final c = centroids[assignments[i]];
      final dist = SyntheticSchoolGenerator.haversineKm(
        schools[i].lat,
        schools[i].lng,
        c.lat,
        c.lng,
      );
      if (dist > maxDist) {
        maxDist = dist;
        farthest = schools[i];
      }
    }
    return farthest;
  }
}
