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

  test('routes match B2 (stage 1 is the same distance-only SA)', () async {
    final base = await MbgDataLoader.loadDataset();
    final schools = SyntheticSchoolGenerator.generate(
      depotLat: base.depot.lat,
      depotLng: base.depot.lng,
      count: 15,
      seed: 99,
    );
    final dataset = MbgDataset(
      depot: base.depot,
      schools: schools,
      matrix: TravelMatrix.fromHaversine(depot: base.depot, schools: schools),
    );
    const config = ScenarioConfig(
      vehicleCount: 3,
      vehicleCapacity: 1800,
      isTrafficJam: true,
      menuType: MenuType.eggOrCoconutMilk,
      temperatureLevel: TemperatureLevel.warm,
    );
    const saConfig = AnnealingConfig(iterations: 2000, seed: 7);

    final b2 = B2SaDistanceBaseline.solve(
      dataset: dataset,
      config: config,
      annealingConfig: saConfig,
    );
    final b3 = B3RouteThenScheduleBaseline.solve(
      dataset: dataset,
      config: config,
      annealingConfig: saConfig,
    );

    List<List<String>> ids(OptimizationResult r) =>
        r.routes.map((route) => route.map((s) => s.id).toList()).toList();
    expect(ids(b3), ids(b2));
    expect(b3.methodName, isNot(b2.methodName));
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
