import 'package:mbg_map_batch_go/data/data.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';

import 'b1_greedy.dart';
import 'baseline_result.dart';

/// Evaluasi satu solusi rute yang berisi indeks sekolah di `dataset.schools`.
///
/// Memakai jalur evaluasi yang sama dengan B1, B2, dan B3, yaitu jadwal masak
/// mundur lalu [MbgCostFunction]. Dengan begitu biaya yang dipakai SA selalu
/// sama dengan biaya yang dilaporkan di tabel banding.
OptimizationResult evaluateRouteIndices({
  required List<List<int>> routes,
  required MbgDataset dataset,
  required ScenarioConfig config,
  CookingTimes times = const CookingTimes(),
  String methodName = 'Evaluasi',
}) {
  final schools = dataset.schools;
  final schoolRoutes = [
    for (final route in routes) [for (final index in route) schools[index]],
  ];
  return B1GreedyBaseline.evaluateRoutes(
    methodName: methodName,
    routes: schoolRoutes,
    dataset: dataset,
    config: config,
    times: times,
  );
}

/// Fungsi biaya untuk [SimulatedAnnealing]. Setiap panggilan mengevaluasi
/// satu solusi rute dan mengembalikan total biaya eksak.
RoutesCost buildRoutesCost({
  required MbgDataset dataset,
  required ScenarioConfig config,
  CookingTimes times = const CookingTimes(),
}) {
  return (routes) => evaluateRouteIndices(
        routes: routes,
        dataset: dataset,
        config: config,
        times: times,
      ).costBreakdown.totalCost;
}
