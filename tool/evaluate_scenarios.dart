// ignore_for_file: avoid_print

import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/baselines/baselines.dart';
import 'package:mbg_map_batch_go/data/data.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';

class _EvalSpec {
  const _EvalSpec({
    required this.name,
    required this.datasetLabel,
    required this.seed,
    required this.syntheticCount,
    required this.config,
    this.serveTimesMin = const [660, 690, 720],
  });

  final String name;
  final String datasetLabel;
  final int seed;
  final int? syntheticCount;
  final ScenarioConfig config;
  final List<int> serveTimesMin;
}

class _MethodMetrics {
  const _MethodMetrics({
    required this.result,
    required this.elapsedMs,
  });

  final OptimizationResult result;
  final int elapsedMs;
}

int _vehiclesUsed(OptimizationResult result) =>
    result.routes.where((r) => r.isNotEmpty).length;

List<List<int>> _kmeansStart(
  MbgDataset dataset,
  ScenarioConfig config,
  int seed,
) {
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
    seed: seed,
  );
  return List<List<int>>.generate(
    config.vehicleCount,
    (v) => v < clusters.length
        ? clusters[v].map((s) => indexById[s.id]!).toList()
        : <int>[],
  );
}

List<List<int>> _indicesOf(
  OptimizationResult result,
  Map<String, int> indexById,
  int vehicleCount,
) {
  final routes = [
    for (final route in result.routes)
      [for (final school in route) indexById[school.id]!],
  ];
  while (routes.length < vehicleCount) {
    routes.add(<int>[]);
  }
  return routes;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Run 24-scenario H1-H4 evaluation', () async {
    final realDataset = await MbgDataLoader.loadDataset();
    final depot = realDataset.depot;

    final specs = <_EvalSpec>[
      // 4 Real SPPG Jemur Wonosari (6 schools)
      const _EvalSpec(
        name: 'R1-Normal',
        datasetLabel: 'Nyata 6',
        seed: 42,
        syntheticCount: null,
        config: ScenarioConfig(
          vehicleCount: 3,
          vehicleCapacity: 1100,
          isTrafficJam: false,
          menuType: MenuType.normal,
          temperatureLevel: TemperatureLevel.hot,
        ),
      ),
      const _EvalSpec(
        name: 'R2-Macet-Telur',
        datasetLabel: 'Nyata 6',
        seed: 42,
        syntheticCount: null,
        config: ScenarioConfig(
          vehicleCount: 3,
          vehicleCapacity: 1100,
          isTrafficJam: true,
          menuType: MenuType.eggOrCoconutMilk,
          temperatureLevel: TemperatureLevel.warm,
        ),
      ),
      const _EvalSpec(
        name: 'R3-2Kend-Ambient',
        datasetLabel: 'Nyata 6',
        seed: 42,
        syntheticCount: null,
        config: ScenarioConfig(
          vehicleCount: 2,
          vehicleCapacity: 1100,
          isTrafficJam: true,
          menuType: MenuType.eggOrCoconutMilk,
          temperatureLevel: TemperatureLevel.ambient,
        ),
      ),
      const _EvalSpec(
        name: 'R4-Kap1800',
        datasetLabel: 'Nyata 6',
        seed: 42,
        syntheticCount: null,
        config: ScenarioConfig(
          vehicleCount: 3,
          vehicleCapacity: 1800,
          isTrafficJam: false,
          menuType: MenuType.normal,
          temperatureLevel: TemperatureLevel.warm,
        ),
      ),
    ];

    const seeds = [11, 22, 33, 42, 77];
    const counts = [10, 15, 20];

    // 15 Synthetic standard scenarios (5 seeds x 3 scales)
    for (var sIdx = 0; sIdx < seeds.length; sIdx++) {
      final seed = seeds[sIdx];
      for (var cIdx = 0; cIdx < counts.length; cIdx++) {
        final count = counts[cIdx];
        final isJam = (sIdx + cIdx).isOdd;
        final isEgg = sIdx.isEven;
        final cap = (cIdx == 2 || sIdx % 3 == 0) ? 1100 : 1500;
        final temp = isEgg ? TemperatureLevel.ambient : TemperatureLevel.warm;
        specs.add(
          _EvalSpec(
            name: 'S$count-seed$seed',
            datasetLabel: 'Sintetis $count',
            seed: seed,
            syntheticCount: count,
            config: ScenarioConfig(
              vehicleCount: 3,
              vehicleCapacity: cap,
              isTrafficJam: isJam,
              menuType: isEgg ? MenuType.eggOrCoconutMilk : MenuType.normal,
              temperatureLevel: temp,
            ),
          ),
        );
      }
    }

    // 5 Stress scenarios (wider serve-time windows + jam + egg + ambient)
    const stressConfigs = [
      (
        name: 'Stress15-s42',
        count: 15,
        seed: 42,
        veh: 3,
        cap: 1200,
        serve: [540, 660, 780],
      ),
      (
        name: 'Stress15-s77',
        count: 15,
        seed: 77,
        veh: 2,
        cap: 1800,
        serve: [540, 690, 810],
      ),
      (
        name: 'Stress20-s42',
        count: 20,
        seed: 42,
        veh: 3,
        cap: 1400,
        serve: [540, 660, 810],
      ),
      (
        name: 'Stress20-s77',
        count: 20,
        seed: 77,
        veh: 3,
        cap: 1100,
        serve: [540, 690, 810],
      ),
      (
        name: 'Stress20-s99',
        count: 20,
        seed: 99,
        veh: 2,
        cap: 2200,
        serve: [540, 660, 810],
      ),
    ];

    for (final sc in stressConfigs) {
      specs.add(
        _EvalSpec(
          name: sc.name,
          datasetLabel: 'Sintetis ${sc.count} (Stres)',
          seed: sc.seed,
          syntheticCount: sc.count,
          serveTimesMin: sc.serve,
          config: ScenarioConfig(
            vehicleCount: sc.veh,
            vehicleCapacity: sc.cap,
            isTrafficJam: true,
            menuType: MenuType.eggOrCoconutMilk,
            temperatureLevel: TemperatureLevel.ambient,
          ),
        ),
      );
    }

    const times = CookingTimes();
    final rows = <Map<String, _MethodMetrics>>[];

    for (final spec in specs) {
      final dataset = spec.syntheticCount == null
          ? realDataset
          : () {
              final schools = SyntheticSchoolGenerator.generate(
                count: spec.syntheticCount!,
                depotLat: depot.lat,
                depotLng: depot.lng,
                seed: spec.seed,
                serveTimesMin: spec.serveTimesMin,
              );
              return MbgDataset(
                depot: depot,
                schools: schools,
                matrix: TravelMatrix.fromHaversine(
                  depot: depot,
                  schools: schools,
                ),
              );
            }();

      final annealingConfig = AnnealingConfig(seed: spec.seed);
      final indexById = <String, int>{
        for (var i = 0; i < dataset.schools.length; i++)
          dataset.schools[i].id: i,
      };
      final cost = buildRoutesCost(
        dataset: dataset,
        config: spec.config,
        times: times,
      );

      final swB1 = Stopwatch()..start();
      final b1 = B1GreedyBaseline.solve(
        dataset: dataset,
        config: spec.config,
        times: times,
      );
      swB1.stop();

      final swB2 = Stopwatch()..start();
      final b2 = B2SaDistanceBaseline.solve(
        dataset: dataset,
        config: spec.config,
        annealingConfig: annealingConfig,
        times: times,
      );
      swB2.stop();

      final swB3 = Stopwatch()..start();
      final b3 = B3RouteThenScheduleBaseline.solve(
        dataset: dataset,
        config: spec.config,
        annealingConfig: annealingConfig,
        times: times,
      );
      swB3.stop();

      final kmStart = _kmeansStart(dataset, spec.config, spec.seed);

      final swKm = Stopwatch()..start();
      final kmSa = SimulatedAnnealing(annealingConfig).run(
        initialRoutes: kmStart,
        cost: cost,
      );
      final utamaKm = evaluateRouteIndices(
        routes: kmSa.routes,
        dataset: dataset,
        config: spec.config,
        times: times,
        methodName: 'Utama-KM',
      );
      swKm.stop();

      final swMulti = Stopwatch()..start();
      AnnealingResult best = kmSa;
      for (final seedRes in [b1, b3]) {
        final sa = SimulatedAnnealing(annealingConfig).run(
          initialRoutes:
              _indicesOf(seedRes, indexById, spec.config.vehicleCount),
          cost: cost,
        );
        if (sa.cost < best.cost) best = sa;
      }
      final utamaMulti = evaluateRouteIndices(
        routes: best.routes,
        dataset: dataset,
        config: spec.config,
        times: times,
        methodName: 'Utama-Multi',
      );
      swMulti.stop();

      rows.add({
        'Utama': _MethodMetrics(
          result: utamaMulti,
          elapsedMs: swMulti.elapsedMilliseconds + swKm.elapsedMilliseconds,
        ),
        'Utama-KM': _MethodMetrics(
          result: utamaKm,
          elapsedMs: swKm.elapsedMilliseconds,
        ),
        'B1': _MethodMetrics(result: b1, elapsedMs: swB1.elapsedMilliseconds),
        'B2': _MethodMetrics(result: b2, elapsedMs: swB2.elapsedMilliseconds),
        'B3': _MethodMetrics(result: b3, elapsedMs: swB3.elapsedMilliseconds),
      });
    }

    // Print per-scenario markdown table
    print('=== SCENARIO_TABLE_START ===');
    print(
      '| # | Skenario | Dataset | Seed | Utama Cost | Utama-KM Cost | B1 Cost | B2 Cost | B3 Cost | Utama (km / ovl / uns / hi / veh / ms) | B1 (km / ovl / uns / hi) | B2 (km / ovl / uns / hi) | B3 (km / ovl / uns / hi) |',
    );
    print('|---|---|---|---|---:|---:|---:|---:|---:|---|---|---|---|');
    for (var i = 0; i < specs.length; i++) {
      final s = specs[i];
      final r = rows[i];
      String fmtShort(OptimizationResult res) {
        final cb = res.costBreakdown;
        return '${cb.totalDistanceKm.toStringAsFixed(1)} / ${cb.overloadPortions} / ${cb.unsafePortions} / ${cb.highRiskPortions}';
      }
      final u = r['Utama']!;
      final uk = r['Utama-KM']!;
      final b1 = r['B1']!;
      final b2 = r['B2']!;
      final b3 = r['B3']!;
      print(
        '| ${i + 1} | ${s.name} | ${s.datasetLabel} | ${s.seed} '
        '| ${u.result.costBreakdown.totalCost.toStringAsFixed(1)} '
        '| ${uk.result.costBreakdown.totalCost.toStringAsFixed(1)} '
        '| ${b1.result.costBreakdown.totalCost.toStringAsFixed(1)} '
        '| ${b2.result.costBreakdown.totalCost.toStringAsFixed(1)} '
        '| ${b3.result.costBreakdown.totalCost.toStringAsFixed(1)} '
        '| ${fmtShort(u.result)} / ${_vehiclesUsed(u.result)}/${s.config.vehicleCount} / ${u.elapsedMs} '
        '| ${fmtShort(b1.result)} '
        '| ${fmtShort(b2.result)} '
        '| ${fmtShort(b3.result)} |',
      );
    }
    print('=== SCENARIO_TABLE_END ===');

    // Aggregate H1-H4 stats
    print('=== SUMMARY_START ===');
    for (final method in ['Utama', 'Utama-KM', 'B1', 'B2', 'B3']) {
      double sumCost = 0, sumDist = 0;
      int sumOvl = 0, sumUns = 0, sumHi = 0, sumMs = 0;
      for (final r in rows) {
        final m = r[method]!;
        final cb = m.result.costBreakdown;
        sumCost += cb.totalCost;
        sumDist += cb.totalDistanceKm;
        sumOvl += cb.overloadPortions;
        sumUns += cb.unsafePortions;
        sumHi += cb.highRiskPortions;
        sumMs += m.elapsedMs;
      }
      final n = rows.length;
      print(
        '$method: avgCost=${(sumCost / n).toStringAsFixed(2)}, '
        'avgDist=${(sumDist / n).toStringAsFixed(2)}, '
        'totalOvl=$sumOvl, totalUns=$sumUns, totalHi=$sumHi, '
        'avgMs=${(sumMs / n).toStringAsFixed(1)}',
      );
    }

    for (final baseline in ['B1', 'B2', 'B3']) {
      int uWin = 0, uTie = 0, uLose = 0;
      int kmWin = 0, kmTie = 0, kmLose = 0;
      for (final r in rows) {
        final uc = r['Utama']!.result.costBreakdown.totalCost;
        final ukc = r['Utama-KM']!.result.costBreakdown.totalCost;
        final bc = r[baseline]!.result.costBreakdown.totalCost;
        if ((uc - bc).abs() < 1e-6) {
          uTie++;
        } else if (uc < bc) {
          uWin++;
        } else {
          uLose++;
        }
        if ((ukc - bc).abs() < 1e-6) {
          kmTie++;
        } else if (ukc < bc) {
          kmWin++;
        } else {
          kmLose++;
        }
      }
      print(
        'Utama vs $baseline: win=$uWin, tie=$uTie, lose=$uLose | '
        'Utama-KM vs $baseline: win=$kmWin, tie=$kmTie, lose=$kmLose',
      );
    }
    print('=== SUMMARY_END ===');

    expect(specs.length, greaterThanOrEqualTo(20));
  });
}
