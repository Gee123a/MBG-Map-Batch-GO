import 'dart:math';

import 'geo_utils.dart';
import 'school.dart';

/// Clusters schools geographically into `k` groups (typically matching vehicle
/// count) using k-means over `(lat, lng)` with Haversine distance.
class KMeansClusterer {
  /// Partitions [schools] into `min(k, schools.length)` non-empty clusters.
  ///
  /// Uses a deterministic [seed] for initial centroid selection, avoids
  /// duplicate centroids when re-seeding empty clusters, and guarantees
  /// `min(k, schools.length)` non-empty clusters even for identical coordinates.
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
          final dist = haversineKm(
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

      final usedReseedIndices = <int>{};
      for (var c = 0; c < effectiveK; c++) {
        if (buckets[c].isEmpty) {
          final idx = _findFarthestUnusedSchoolIndex(
            schools,
            assignments,
            centroids,
            usedReseedIndices,
          );
          usedReseedIndices.add(idx);
          centroids[c] = (lat: schools[idx].lat, lng: schools[idx].lng);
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

    // Guarantee effectiveK non-empty clusters even if all coordinates are identical.
    for (var c = 0; c < effectiveK; c++) {
      if (finalBuckets[c].isEmpty) {
        final donorIndex = _largestBucketIndex(finalBuckets);
        finalBuckets[c].add(finalBuckets[donorIndex].removeLast());
      }
    }

    return finalBuckets;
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

  static int _findFarthestUnusedSchoolIndex(
    List<School> schools,
    List<int> assignments,
    List<({double lat, double lng})> centroids,
    Set<int> usedIndices,
  ) {
    var bestIdx = 0;
    var maxDist = -1.0;
    for (var i = 0; i < schools.length; i++) {
      if (usedIndices.contains(i)) continue;
      final c = centroids[assignments[i]];
      final dist = haversineKm(
        schools[i].lat,
        schools[i].lng,
        c.lat,
        c.lng,
      );
      if (dist > maxDist) {
        maxDist = dist;
        bestIdx = i;
      }
    }
    return bestIdx;
  }

  static int _largestBucketIndex(List<List<School>> buckets) {
    var bestIdx = 0;
    for (var i = 1; i < buckets.length; i++) {
      if (buckets[i].length > buckets[bestIdx].length) {
        bestIdx = i;
      }
    }
    return bestIdx;
  }
}
