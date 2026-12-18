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

    final result = B2SaDistanceBaseline.solve(
      dataset: dataset,
      config: config,
    );

    expect(result.methodName, B2SaDistanceBaseline.methodLabel);
    expect(result.routes.length, 2);
    expect(result.schedules.length, 2);

    final servedIds = result.routes.expand((r) => r.map((s) => s.id)).toList();
    expect(servedIds.length, 6);
    expect(servedIds.toSet().length, 6);
    expect(result.costBreakdown.totalDistanceKm, greaterThan(0));
  });

  test('is deterministic for the same seed on synthetic 15-school scenario', () async {
    final base = await MbgDataLoader.loadDataset();
    final syntheticSchools = SyntheticSchoolGenerator.generate(
      depotLat: base.depot.lat,
      depotLng: base.depot.lng,
      count: 15,
      seed: 99,
    );
    final syntheticDataset = MbgDataset(
      depot: base.depot,
      schools: syntheticSchools,
      matrix: TravelMatrix.fromHaversine(
        depot: base.depot,
        schools: syntheticSchools,
      ),
    );
    const config = ScenarioConfig(
      vehicleCount: 3,
      vehicleCapacity: 1800,
      isTrafficJam: true,
      menuType: MenuType.eggOrCoconutMilk,
      temperatureLevel: TemperatureLevel.warm,
    );
    const saConfig = AnnealingConfig(iterations: 2000, seed: 7);

    final run1 = B2SaDistanceBaseline.solve(
      dataset: syntheticDataset,
      config: config,
      annealingConfig: saConfig,
    );
    final run2 = B2SaDistanceBaseline.solve(
      dataset: syntheticDataset,
      config: config,
      annealingConfig: saConfig,
    );

    final ids1 = run1.routes.map((r) => r.map((s) => s.id).toList()).toList();
    final ids2 = run2.routes.map((r) => r.map((s) => s.id).toList()).toList();
    expect(ids1, ids2);
    expect(ids1.expand((e) => e).toSet().length, 15);
  });

  test('handles empty schools and rejects non-positive vehicleCount', () async {
    final base = await MbgDataLoader.loadDataset();
    final emptyDataset = MbgDataset(
      depot: base.depot,
      schools: const [],
      matrix: base.matrix,
    );
    const config = ScenarioConfig(
      vehicleCount: 2,
      vehicleCapacity: 500,
      isTrafficJam: false,
      menuType: MenuType.normal,
      temperatureLevel: TemperatureLevel.hot,
    );

    final emptyResult = B2SaDistanceBaseline.solve(
      dataset: emptyDataset,
      config: config,
    );
    expect(emptyResult.routes.length, 2);
    expect(emptyResult.routes.every((r) => r.isEmpty), isTrue);
    expect(emptyResult.costBreakdown.totalCost, 0.0);

    expect(
      () => B2SaDistanceBaseline.solve(
        dataset: base,
        config: const ScenarioConfig(
          vehicleCount: 0,
          vehicleCapacity: 500,
          isTrafficJam: false,
          menuType: MenuType.normal,
          temperatureLevel: TemperatureLevel.hot,
        ),
      ),
      throwsArgumentError,
    );
  });
}
