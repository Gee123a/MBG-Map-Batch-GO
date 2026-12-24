import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/app/input_selection.dart';
import 'package:mbg_map_batch_go/app/scenario_run.dart';
import 'package:mbg_map_batch_go/baselines/baselines.dart';
import 'package:mbg_map_batch_go/data/data.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';

InputSelection _selection(DatasetChoice dataset, MethodChoice method) {
  return InputSelection(
    dataset: dataset,
    method: method,
    config: const ScenarioConfig(
      vehicleCount: 2,
      vehicleCapacity: 1100,
      isTrafficJam: false,
      menuType: MenuType.normal,
      temperatureLevel: TemperatureLevel.hot,
    ),
  );
}

const _fastSa = AnnealingConfig(iterations: 2000, seed: 5);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'runs B1, B2, B3 on the real dataset and serves all 6 schools',
    () async {
      final run = await ScenarioRunner.run(
        _selection(DatasetChoice.real6, MethodChoice.b1Greedy),
        annealingConfig: _fastSa,
      );

      expect(run.comparisons.length, 3);
      expect(run.comparisons.map((c) => c.methodName).toList(), [
        B1GreedyBaseline.methodLabel,
        B2SaDistanceBaseline.methodLabel,
        B3RouteThenScheduleBaseline.methodLabel,
      ]);
      expect(run.isSynthetic, isFalse);
      expect(run.computeTime, greaterThan(Duration.zero));
      for (final c in run.comparisons) {
        final ids = c.routes.expand((r) => r.map((s) => s.id)).toList();
        expect(ids.toSet().length, 6);
      }
    },
  );

  test('integrated is never worse than B1 or B3 (multi-start includes their routes)', () async {
    for (final choice in [DatasetChoice.real6, DatasetChoice.synthetic10]) {
      final run = await ScenarioRunner.run(
        _selection(choice, MethodChoice.integrated),
        annealingConfig: _fastSa,
      );
      final b1 = run.comparisons[0].costBreakdown.totalCost;
      final b3 = run.comparisons[2].costBreakdown.totalCost;
      expect(
        run.integrated.costBreakdown.totalCost,
        lessThanOrEqualTo(b1 < b3 ? b1 + 1e-6 : b3 + 1e-6),
        reason: 'dataset ${choice.name}',
      );
    }
  });

  test(
    'synthetic dataset has the requested school count and is labeled',
    () async {
      final run = await ScenarioRunner.run(
        _selection(DatasetChoice.synthetic10, MethodChoice.b2SaDistance),
        annealingConfig: _fastSa,
      );

      expect(run.dataset.schools.length, 10);
      expect(run.isSynthetic, isTrue);
      expect(run.selectedResult.methodName, B2SaDistanceBaseline.methodLabel);
    },
  );

  test(
    'integrated method runs and is the selected result when chosen',
    () async {
      final run = await ScenarioRunner.run(
        _selection(DatasetChoice.real6, MethodChoice.integrated),
        annealingConfig: _fastSa,
      );
      expect(run.selectedResult.methodName, kIntegratedMethodLabel);
      expect(identical(run.selectedResult, run.integrated), isTrue);
      final ids = run.integrated.routes
          .expand((r) => r.map((s) => s.id))
          .toList();
      expect(ids.toSet().length, 6);
    },
  );

  test('formatMinuteOfDay formats clock times and negatives', () {
    expect(formatMinuteOfDay(null), '-');
    expect(formatMinuteOfDay(570), '09:30');
    expect(formatMinuteOfDay(0), '00:00');
    expect(formatMinuteOfDay(1440 + 30), '00:30');
    expect(formatMinuteOfDay(-30), 'H-1 23:30');
  });
}
