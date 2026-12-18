import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/baselines/baselines.dart';
import 'package:mbg_map_batch_go/data/data.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('solves real SPPG Jemur Wonosari dataset and serves all 6 schools once', () async {
    final dataset = await MbgDataLoader.loadDataset();
    const config = ScenarioConfig(
      vehicleCount: 2,
      vehicleCapacity: 1100,
      isTrafficJam: false,
      menuType: MenuType.normal,
      temperatureLevel: TemperatureLevel.hot,
    );

    final result = B3RouteThenScheduleBaseline.solve(
      dataset: dataset,
      config: config,
    );

    expect(result.methodName, B3RouteThenScheduleBaseline.methodLabel);
    expect(result.routes.length, 2);
    expect(result.schedules.length, 2);

    final servedIds = result.routes.expand((r) => r.map((s) => s.id)).toList();
    expect(servedIds.length, 6);
    expect(servedIds.toSet().length, 6);
  });

  test('schedules are computed from the fixed routes (one schedule per route)', () async {
    final dataset = await MbgDataLoader.loadDataset();
    const config = ScenarioConfig(
      vehicleCount: 2,
      vehicleCapacity: 1100,
      isTrafficJam: false,
      menuType: MenuType.normal,
      temperatureLevel: TemperatureLevel.hot,
    );

    final result = B3RouteThenScheduleBaseline.solve(
      dataset: dataset,
      config: config,
    );

    for (var v = 0; v < result.routes.length; v++) {
      final route = result.routes[v];
      final schedule = result.schedules[v];
      expect(schedule.stops.length, route.length);
      if (route.isEmpty) {
        expect(schedule.departureMin, isNull);
      } else {
        expect(schedule.departureMin, isNotNull);
        expect(
          schedule.stops.map((s) => s.id).toList(),
          route.map((s) => s.id).toList(),
        );
      }
    }
  });

  test('stage-1 penalty is exactly 5000 when every portion is over capacity', () async {
    final dataset = await MbgDataLoader.loadDataset();
    final allInOne = [
      [0, 1, 2, 3, 4, 5],
      <int>[],
    ];

    final noOverload = B3RouteThenScheduleBaseline.routingCost(
      routes: allInOne,
      dataset: dataset,
      vehicleCapacity: 1000000,
    );
    final allOver = B3RouteThenScheduleBaseline.routingCost(
      routes: allInOne,
      dataset: dataset,
      vehicleCapacity: 0,
    );

    // Dengan kapasitas 0 semua porsi dihitung overload, jadi rasionya 1.
    expect(allOver - noOverload, closeTo(5000.0, 1e-6));
  });

  test('empty vehicles add no distance and no penalty', () async {
    final dataset = await MbgDataLoader.loadDataset();
    final withEmpty = B3RouteThenScheduleBaseline.routingCost(
      routes: [
        [0, 1, 2, 3, 4, 5],
        <int>[],
        <int>[],
      ],
      dataset: dataset,
      vehicleCapacity: 1000000,
    );
    final withoutEmpty = B3RouteThenScheduleBaseline.routingCost(
      routes: [
        [0, 1, 2, 3, 4, 5],
      ],
      dataset: dataset,
      vehicleCapacity: 1000000,
    );
    expect(withEmpty, closeTo(withoutEmpty, 1e-9));
  });

  test('is deterministic for the same seed', () async {
    final base = await MbgDataLoader.loadDataset();
    const config = ScenarioConfig(
      vehicleCount: 2,
      vehicleCapacity: 1100,
      isTrafficJam: false,
      menuType: MenuType.normal,
      temperatureLevel: TemperatureLevel.hot,
    );
    const saConfig = AnnealingConfig(iterations: 1000, seed: 3);

    final a = B3RouteThenScheduleBaseline.solve(
      dataset: base,
      config: config,
      annealingConfig: saConfig,
    );
    final b = B3RouteThenScheduleBaseline.solve(
      dataset: base,
      config: config,
      annealingConfig: saConfig,
    );
    expect(
      a.routes.map((r) => r.map((s) => s.id).toList()).toList(),
      b.routes.map((r) => r.map((s) => s.id).toList()).toList(),
    );
    expect(a.costBreakdown.totalCost, b.costBreakdown.totalCost);
  });
}
