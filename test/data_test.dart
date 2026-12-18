import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/data/data.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const depotLat = -7.3204;
  const depotLng = 112.7407;

  group('SyntheticSchoolGenerator', () {
    for (final count in [10, 15, 20]) {
      test('generates $count schools within 6 km with isSynthetic=true', () {
        final schools = SyntheticSchoolGenerator.generate(
          count: count,
          depotLat: depotLat,
          depotLng: depotLng,
          radiusKm: 6.0,
          seed: 123,
        );

        expect(schools.length, count);
        for (final s in schools) {
          expect(s.isSynthetic, isTrue);
          final dist = SyntheticSchoolGenerator.haversineKm(
            depotLat,
            depotLng,
            s.lat,
            s.lng,
          );
          expect(dist, lessThanOrEqualTo(6.0001));
          expect(s.portionCount, greaterThan(0));
        }
      });
    }

    test('School JSON round-trip preserves snake_case and fields', () {
      const school = School(
        id: 'sch_1',
        name: 'SDN Contoh',
        lat: -7.321,
        lng: 112.741,
        portionCount: 250,
        serveTimeMin: 720,
        isSynthetic: false,
      );
      final encoded = jsonDecode(jsonEncode(school.toJson())) as Map<String, dynamic>;
      expect(encoded.containsKey('portion_count'), isTrue);
      expect(encoded.containsKey('serve_time_min'), isTrue);
      expect(encoded.containsKey('is_synthetic'), isTrue);

      final decoded = School.fromJson(encoded);
      expect(decoded.id, school.id);
      expect(decoded.portionCount, school.portionCount);
      expect(decoded.serveTimeMin, school.serveTimeMin);
      expect(decoded.isSynthetic, isFalse);
    });
  });

  group('TravelMatrix', () {
    test('lookup returns duration and distance for every pair', () {
      final ids = ['depot', 's1', 's2', 's3'];
      final durations = [
        [0.0, 5.0, 8.0, 12.0],
        [5.0, 0.0, 4.0, 9.0],
        [8.0, 4.0, 0.0, 6.0],
        [12.0, 9.0, 6.0, 0.0],
      ];
      final distances = [
        [0.0, 1.5, 2.4, 3.8],
        [1.5, 0.0, 1.2, 2.9],
        [2.4, 1.2, 0.0, 1.9],
        [3.8, 2.9, 1.9, 0.0],
      ];

      final matrix = TravelMatrix(
        locationIds: ids,
        durationsMin: durations,
        distancesKm: distances,
      );

      for (final from in ids) {
        for (final to in ids) {
          expect(matrix.hasPair(from, to), isTrue);
          final normal = matrix.durationMin(from, to);
          final jam = matrix.durationMin(from, to, isTrafficJam: true);
          final dist = matrix.distanceKm(from, to);

          expect(normal, isNonNegative);
          expect(jam, closeTo(normal * kTrafficJamFactor, 1e-9));
          expect(dist, isNonNegative);
        }
      }

      // JSON round-trip check
      final raw = jsonDecode(jsonEncode(matrix.toJson())) as Map<String, dynamic>;
      final restored = TravelMatrix.fromJson(raw);
      expect(restored.durationMin('depot', 's2'), 8.0);
      expect(restored.distanceKm('s1', 's3'), 2.9);
    });
  });

  group('MbgDataLoader (real assets)', () {
    test('loads schools.json and travel_matrix.json with all-pairs lookup', () async {
      final dataset = await MbgDataLoader.loadDataset();

      expect(dataset.depot.id, kDepotId);
      expect(dataset.depot.isSynthetic, isFalse);
      expect(dataset.schools.length, 6);
      for (final school in dataset.schools) {
        expect(school.isSynthetic, isFalse);
        expect(school.portionCount, greaterThan(0));
      }

      final allIds = [dataset.depot.id, ...dataset.schools.map((s) => s.id)];
      expect(dataset.matrix.size, allIds.length);

      for (final from in allIds) {
        for (final to in allIds) {
          expect(dataset.matrix.hasPair(from, to), isTrue);
          final dur = dataset.matrix.durationMin(from, to);
          final jamDur = dataset.matrix.durationMin(from, to, isTrafficJam: true);
          final dist = dataset.matrix.distanceKm(from, to);

          if (from == to) {
            expect(dur, 0.0);
            expect(dist, 0.0);
          } else {
            expect(dur, greaterThan(0.0));
            expect(jamDur, closeTo(dur * kTrafficJamFactor, 1e-9));
            expect(dist, greaterThan(0.0));
          }
        }
      }
    });
  });

  group('KMeansClusterer', () {
    for (final count in [10, 15, 20]) {
      test('clusters $count synthetic schools into k=3 non-empty groups', () {
        final schools = SyntheticSchoolGenerator.generate(
          count: count,
          depotLat: depotLat,
          depotLng: depotLng,
          radiusKm: 6.0,
          seed: 77,
        );

        final clusters = KMeansClusterer.cluster(schools: schools, k: 3, seed: 42);
        expect(clusters.length, 3);

        final flattenedIds = <String>{};
        for (final cluster in clusters) {
          expect(cluster, isNotEmpty);
          for (final s in cluster) {
            flattenedIds.add(s.id);
          }
        }
        expect(flattenedIds.length, count);
      });
    }

    test('is deterministic for same seed and handles edge cases', () {
      final schools = SyntheticSchoolGenerator.generate(
        count: 10,
        depotLat: depotLat,
        depotLng: depotLng,
        seed: 99,
      );

      final run1 = KMeansClusterer.cluster(schools: schools, k: 2, seed: 11);
      final run2 = KMeansClusterer.cluster(schools: schools, k: 2, seed: 11);
      expect(
        run1.map((c) => c.map((s) => s.id).toList()).toList(),
        run2.map((c) => c.map((s) => s.id).toList()).toList(),
      );

      expect(KMeansClusterer.cluster(schools: const [], k: 3), isEmpty);
      expect(
        () => KMeansClusterer.cluster(schools: schools, k: 0),
        throwsArgumentError,
      );
    });

    test('identical coordinates still produce k non-empty clusters', () {
      final identicalSchools = List.generate(
        6,
        (i) => School(
          id: 'dup_$i',
          name: 'Dup $i',
          lat: depotLat,
          lng: depotLng,
          portionCount: 150,
          serveTimeMin: 660,
          isSynthetic: true,
        ),
      );

      final clusters = KMeansClusterer.cluster(
        schools: identicalSchools,
        k: 3,
        seed: 7,
      );
      expect(clusters.length, 3);
      for (final c in clusters) {
        expect(c, isNotEmpty);
      }
      expect(clusters.expand((c) => c).length, 6);
    });
  });

  group('TravelMatrix.fromHaversine (synthetic scenarios)', () {
    const depot = School(
      id: kDepotId,
      name: 'Depot',
      lat: depotLat,
      lng: depotLng,
      portionCount: 0,
      serveTimeMin: 0,
      isSynthetic: false,
    );

    for (final count in [10, 15, 20]) {
      test('builds complete matrix for $count synthetic schools', () {
        final schools = SyntheticSchoolGenerator.generate(
          count: count,
          depotLat: depotLat,
          depotLng: depotLng,
          seed: 55,
        );
        final matrix = TravelMatrix.fromHaversine(
          depot: depot,
          schools: schools,
        );
        final ids = [depot.id, ...schools.map((s) => s.id)];
        expect(matrix.size, count + 1);

        for (final from in ids) {
          for (final to in ids) {
            expect(matrix.hasPair(from, to), isTrue);
            final dur = matrix.durationMin(from, to);
            final jam = matrix.durationMin(from, to, isTrafficJam: true);
            expect(jam, closeTo(dur * kTrafficJamFactor, 1e-9));
            if (from == to) {
              expect(dur, 0.0);
              expect(matrix.distanceKm(from, to), 0.0);
            } else {
              expect(dur, greaterThan(0.0));
              expect(matrix.distanceKm(from, to), greaterThan(0.0));
            }
          }
        }
      });
    }
  });
}
