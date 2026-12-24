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

/// Seeds SA per skenario untuk uji H1-H4 (proposal 2.2: hasil dirata-rata).
const _saSeeds = [1, 2, 3, 4, 5];

/// Rata-rata satu metode pada satu skenario, atas semua [_saSeeds].
class _SeedMean {
  double unsafe = 0, highRisk = 0, overload = 0, distanceKm = 0;
  int worstMs = 0;

  void add(OptimizationResult result, [int elapsedMs = 0]) {
    final cb = result.costBreakdown;
    unsafe += cb.unsafePortions / _saSeeds.length;
    highRisk += cb.highRiskPortions / _saSeeds.length;
    overload += cb.overloadPortions / _saSeeds.length;
    distanceKm += cb.totalDistanceKm / _saSeeds.length;
    if (elapsedMs > worstMs) worstMs = elapsedMs;
  }
}

/// Menjalankan semua metode dengan [_saSeeds] pada satu skenario.
///
/// `SA` mulai dari k-means saja, jadi tidak memakai rute B1/B3.
/// `SA tanpa BN` sama, tetapi penalti risiko tinggi dikeluarkan dari biaya.
/// `B1` dan `B2` tanpa jadwal masak per rute: semua masakan matang sebelum
/// rute paling mendesak dimuat, dengan antrean dapur yang sama seperti SA.
/// `B1 sekaligus` dan `B2 sekaligus` adalah uji tambahan: bunyi proposal
/// "matang bersamaan" secara harfiah, tanpa batas kecepatan dapur.
/// `B2 jadwal` memakai rute B2 dengan jadwal masak mundur per rute.
Map<String, _SeedMean> _runSeeds(
  MbgDataset dataset,
  ScenarioConfig config,
  CookingTimes times,
) {
  final means = {
    for (final m in [
      'SA',
      'SA tanpa BN',
      'B1',
      'B2',
      'B3',
      'B2 jadwal',
      'B1 sekaligus',
      'B2 sekaligus',
    ])
      m: _SeedMean(),
  };
  OptimizationResult evaluate(List<List<int>> routes) => evaluateRouteIndices(
        routes: routes,
        dataset: dataset,
        config: config,
        times: times,
      );

  for (final seed in _saSeeds) {
    final annealing = AnnealingConfig(seed: seed);
    final start = _kmeansStart(dataset, config, seed);
    final watch = Stopwatch()..start();
    final sa = SimulatedAnnealing(annealing).run(
      initialRoutes: start,
      cost: buildRoutesCost(dataset: dataset, config: config, times: times),
    );
    watch.stop();
    final withoutBn = SimulatedAnnealing(annealing).run(
      initialRoutes: start,
      cost: (routes) {
        final cb = evaluate(routes).costBreakdown;
        return cb.totalCost - cb.highRiskPenalty;
      },
    );
    final b2 = B2SaDistanceBaseline.solve(
      dataset: dataset,
      config: config,
      annealingConfig: annealing,
      times: times,
    );
    means['SA']!.add(evaluate(sa.routes), watch.elapsedMilliseconds);
    means['SA tanpa BN']!.add(evaluate(withoutBn.routes));
    final b1 =
        B1GreedyBaseline.solve(dataset: dataset, config: config, times: times);
    OptimizationResult withPlan(OptimizationResult r, CookingPlan plan) =>
        B1GreedyBaseline.evaluateRoutes(
          methodName: r.methodName,
          routes: r.routes,
          dataset: dataset,
          config: config,
          times: times,
          cookingPlan: plan,
        );
    means['B1']!.add(b1);
    means['B2']!.add(withPlan(b2, CookingPlan.allBeforeFirstRoute));
    means['B1 sekaligus']!.add(withPlan(b1, CookingPlan.allAtOnce));
    means['B2 sekaligus']!.add(withPlan(b2, CookingPlan.allAtOnce));
    means['B2 jadwal']!.add(b2);
    means['B3']!.add(
      B3RouteThenScheduleBaseline.solve(
        dataset: dataset,
        config: config,
        annealingConfig: annealing,
        times: times,
      ),
    );
  }
  return means;
}

/// Mencetak hasil uji H1-H4 dengan bunyi hipotesis asli dari proposal.
void _printHypotheses(
  List<_EvalSpec> specs,
  List<int> totals,
  List<Map<String, _SeedMean>> rows,
) {
  String safe(int i, String m) =>
      ((1 - rows[i][m]!.unsafe / totals[i]) * 100).toStringAsFixed(1);

  print('=== HYPOTHESES_START ===');
  print('## Porsi aman (%), rata-rata ${_saSeeds.length} seed SA\n');
  print(
    '| # | Skenario | SA | B1 | B2 | B3 | B2 jadwal | B1 sekaligus '
    '| B2 sekaligus |',
  );
  print('|---|---|---:|---:|---:|---:|---:|---:|---:|');
  for (var i = 0; i < rows.length; i++) {
    print(
      '| ${i + 1} | ${specs[i].name} | ${safe(i, 'SA')} | ${safe(i, 'B1')} '
      '| ${safe(i, 'B2')} | ${safe(i, 'B3')} | ${safe(i, 'B2 jadwal')} '
      '| ${safe(i, 'B1 sekaligus')} | ${safe(i, 'B2 sekaligus')} |',
    );
  }

  print('\n## Porsi berisiko tinggi, jarak, dan kelebihan muatan\n');
  print(
    '| # | Skenario | Total porsi | Risiko SA | Risiko SA tanpa BN '
    '| km SA | km B3 | Lebih muatan SA | Lebih muatan B3 | ms SA terlama |',
  );
  print('|---|---|---:|---:|---:|---:|---:|---:|---:|---:|');
  for (var i = 0; i < rows.length; i++) {
    final sa = rows[i]['SA']!, noBn = rows[i]['SA tanpa BN']!;
    final b3 = rows[i]['B3']!;
    print(
      '| ${i + 1} | ${specs[i].name} | ${totals[i]} '
      '| ${sa.highRisk.toStringAsFixed(0)} | ${noBn.highRisk.toStringAsFixed(0)} '
      '| ${sa.distanceKm.toStringAsFixed(1)} | ${b3.distanceKm.toStringAsFixed(1)} '
      '| ${sa.overload.toStringAsFixed(0)} | ${b3.overload.toStringAsFixed(0)} '
      '| ${sa.worstMs} |',
    );
  }

  // Lebih sedikit lebih baik untuk kedua metrik ini.
  String score(String other, double Function(_SeedMean) metric) {
    var win = 0, tie = 0, lose = 0;
    for (final r in rows) {
      final diff = metric(r['SA']!) - metric(r[other]!);
      if (diff.abs() < 1e-6) {
        tie++;
      } else if (diff < 0) {
        win++;
      } else {
        lose++;
      }
    }
    return '$win unggul, $tie seri, $lose kalah';
  }

  double sum(String m, double Function(_SeedMean) metric) =>
      rows.fold(0, (total, r) => total + metric(r[m]!));

  print('\n## Ringkasan H1-H4 (SA dibanding pembanding)\n');
  for (final m in ['B1', 'B2', 'B2 jadwal', 'B1 sekaligus', 'B2 sekaligus']) {
    print('- H1 porsi aman vs $m: ${score(m, (x) => x.unsafe)}');
  }
  print('- H2 porsi aman vs B3: ${score('B3', (x) => x.unsafe)}');
  print(
    '- H2 jarak rata-rata: SA '
    '${(sum('SA', (x) => x.distanceKm) / rows.length).toStringAsFixed(1)} km, B3 '
    '${(sum('B3', (x) => x.distanceKm) / rows.length).toStringAsFixed(1)} km',
  );
  print(
    '- H3 porsi berisiko tinggi vs tanpa BN: '
    '${score('SA tanpa BN', (x) => x.highRisk)}; total '
    '${sum('SA', (x) => x.highRisk).toStringAsFixed(0)} vs '
    '${sum('SA tanpa BN', (x) => x.highRisk).toStringAsFixed(0)}',
  );
  final worst = rows.map((r) => r['SA']!.worstMs).reduce((a, b) => a > b ? a : b);
  print('- H4 waktu terlama satu kali SA: $worst ms (komputer uji, bukan ponsel)');
  for (final m in rows.first.keys) {
    print(
      '- Total porsi tidak aman $m: ${sum(m, (x) => x.unsafe).toStringAsFixed(0)}',
    );
  }
  print('=== HYPOTHESES_END ===');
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
    final seedRows = <Map<String, _SeedMean>>[];
    final totals = <int>[];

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

      seedRows.add(_runSeeds(dataset, spec.config, times));
      totals.add(b1.costBreakdown.totalPortions);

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

    _printHypotheses(specs, totals, seedRows);

    expect(specs.length, greaterThanOrEqualTo(20));
  });
}
