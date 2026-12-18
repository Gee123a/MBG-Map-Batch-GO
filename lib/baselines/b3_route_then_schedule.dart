import 'dart:math' as math;

import 'package:mbg_map_batch_go/data/data.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';

import 'b1_greedy.dart';
import 'baseline_result.dart';

/// Baseline B3: rute dulu, jadwal kemudian, dua tahap terpisah.
///
/// Tahap 1 (rute): SA dengan gerakan tetangga yang sama dengan B2. Objektifnya
/// adalah total jarak (km) ditambah `5000 × (overloadPortions / totalPortions)`.
/// Kapasitas ikut sebagai batasan rute, sedangkan jadwal dan risiko tidak.
/// Tahap 2 (jadwal): rute tetap dievaluasi dengan jadwal masak mundur dan
/// [B1GreedyBaseline.evaluateRoutes].
///
/// Kendaraan tanpa sekolah tidak punya rute, jadwal (null), jarak 0, dan
/// overload 0.
class B3RouteThenScheduleBaseline {
  const B3RouteThenScheduleBaseline._();

  static const String methodLabel = 'B3 Rute lalu Jadwal';

  /// Bobot penalti muatan di tahap rute.
  static const double overloadWeight = 5000.0;

  static OptimizationResult solve({
    required MbgDataset dataset,
    required ScenarioConfig config,
    AnnealingConfig annealingConfig = const AnnealingConfig(),
    CookingTimes times = const CookingTimes(),
  }) {
    if (config.vehicleCount <= 0) {
      throw ArgumentError.value(
        config.vehicleCount,
        'vehicleCount',
        'Must be positive',
      );
    }

    // Tahap 1: rute.
    final routes = _optimizeRoutes(
      dataset: dataset,
      config: config,
      annealingConfig: annealingConfig,
    );

    // Tahap 2: jadwal dan biaya akhir dari rute tetap.
    final schools = dataset.schools;
    final schoolRoutes = [
      for (final route in routes) [for (final i in route) schools[i]],
    ];
    return B1GreedyBaseline.evaluateRoutes(
      methodName: methodLabel,
      routes: schoolRoutes,
      dataset: dataset,
      config: config,
      times: times,
    );
  }

  /// Objektif tahap 1 untuk satu solusi rute (indeks sekolah).
  static double routingCost({
    required List<List<int>> routes,
    required MbgDataset dataset,
    required int vehicleCapacity,
  }) {
    final schools = dataset.schools;
    final totalPortions =
        schools.fold<int>(0, (sum, s) => sum + s.portionCount);

    var distanceKm = 0.0;
    var overloadPortions = 0;
    for (final route in routes) {
      if (route.isEmpty) continue;
      var prevId = dataset.depot.id;
      var load = 0;
      for (final index in route) {
        final school = schools[index];
        distanceKm += dataset.matrix.distanceKm(prevId, school.id);
        load += school.portionCount;
        prevId = school.id;
      }
      overloadPortions += math.max(0, load - vehicleCapacity);
    }

    final penalty = totalPortions == 0
        ? 0.0
        : overloadWeight * (overloadPortions / totalPortions);
    return distanceKm + penalty;
  }

  static List<List<int>> _optimizeRoutes({
    required MbgDataset dataset,
    required ScenarioConfig config,
    required AnnealingConfig annealingConfig,
  }) {
    final schools = dataset.schools;
    if (schools.isEmpty) {
      return List.generate(config.vehicleCount, (_) => <int>[]);
    }

    final indexById = <String, int>{
      for (var i = 0; i < schools.length; i++) schools[i].id: i,
    };
    final clusters = KMeansClusterer.cluster(
      schools: schools,
      k: config.vehicleCount,
      seed: annealingConfig.seed,
    );
    final initialRoutes = List<List<int>>.generate(
      config.vehicleCount,
      (v) => v < clusters.length
          ? clusters[v].map((s) => indexById[s.id]!).toList()
          : <int>[],
    );

    final result = SimulatedAnnealing(annealingConfig).run(
      initialRoutes: initialRoutes,
      cost: (routes) => routingCost(
        routes: routes,
        dataset: dataset,
        vehicleCapacity: config.vehicleCapacity,
      ),
    );
    return result.routes;
  }
}
