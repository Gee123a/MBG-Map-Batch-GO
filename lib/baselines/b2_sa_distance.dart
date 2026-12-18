import 'package:mbg_map_batch_go/data/data.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';

import 'b1_greedy.dart';
import 'baseline_result.dart';

/// Baseline B2: Simulated Annealing optimizing route distance only.
///
/// Uses [KMeansClusterer] for initial vehicle assignments and runs
/// [SimulatedAnnealing] with a pure distance objective (ignoring backward
/// cooking schedules, capacity, and Bayesian portion risk). Afterwards,
/// the resulting routes are evaluated with [B1GreedyBaseline.evaluateRoutes]
/// using the shared schedule and [MbgCostFunction] for fair comparison.
class B2SaDistanceBaseline {
  const B2SaDistanceBaseline._();

  static const String methodLabel = 'B2 SA Rute Saja';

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

    final schools = dataset.schools;
    if (schools.isEmpty) {
      return B1GreedyBaseline.evaluateRoutes(
        methodName: methodLabel,
        routes: List.generate(config.vehicleCount, (_) => <School>[]),
        dataset: dataset,
        config: config,
        times: times,
      );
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

    final sa = SimulatedAnnealing(annealingConfig);
    final result = sa.run(
      initialRoutes: initialRoutes,
      cost: (routes) => _totalDistanceKm(
        routes: routes,
        schools: schools,
        depotId: dataset.depot.id,
        matrix: dataset.matrix,
      ),
    );

    final optimizedRoutes = result.routes
        .map((route) => route.map((idx) => schools[idx]).toList())
        .toList();

    return B1GreedyBaseline.evaluateRoutes(
      methodName: methodLabel,
      routes: optimizedRoutes,
      dataset: dataset,
      config: config,
      times: times,
    );
  }

  static double _totalDistanceKm({
    required List<List<int>> routes,
    required List<School> schools,
    required String depotId,
    required TravelMatrix matrix,
  }) {
    var total = 0.0;
    for (final route in routes) {
      if (route.isEmpty) continue;
      var prevId = depotId;
      for (final idx in route) {
        final schoolId = schools[idx].id;
        total += matrix.distanceKm(prevId, schoolId);
        prevId = schoolId;
      }
    }
    return total;
  }
}
