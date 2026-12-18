import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/baselines/baselines.dart';
import 'package:mbg_map_batch_go/data/data.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';

const _config = ScenarioConfig(
  vehicleCount: 2,
  vehicleCapacity: 1100,
  isTrafficJam: false,
  menuType: MenuType.normal,
  temperatureLevel: TemperatureLevel.hot,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('adapter cost equals the cost B1 reports for the same routes', () async {
    final dataset = await MbgDataLoader.loadDataset();
    final routes = [
      [0, 1, 2],
      [3, 4, 5],
    ];

    final viaAdapter = buildRoutesCost(dataset: dataset, config: _config)(routes);
    final viaBaseline = B1GreedyBaseline.evaluateRoutes(
      methodName: 'check',
      routes: [
        [dataset.schools[0], dataset.schools[1], dataset.schools[2]],
        [dataset.schools[3], dataset.schools[4], dataset.schools[5]],
      ],
      dataset: dataset,
      config: _config,
    ).costBreakdown.totalCost;

    expect(viaAdapter, closeTo(viaBaseline, 1e-9));
  });

  test('evaluateRouteIndices returns the same routes and schedules shape', () async {
    final dataset = await MbgDataLoader.loadDataset();
    final result = evaluateRouteIndices(
      routes: [
        [5, 4, 3],
        [0, 1, 2],
      ],
      dataset: dataset,
      config: _config,
      methodName: 'check',
    );

    expect(result.routes.length, 2);
    expect(result.routes[0].map((s) => s.id).toList(),
        [dataset.schools[5].id, dataset.schools[4].id, dataset.schools[3].id]);
    expect(result.schedules.length, 2);
    expect(result.schedules[0].stops.length, 3);
  });

  test('SA with the adapter never ends worse than its start and keeps all stops', () async {
    final dataset = await MbgDataLoader.loadDataset();
    final cost = buildRoutesCost(dataset: dataset, config: _config);
    final initial = [
      [0, 1, 2, 3, 4, 5],
      <int>[],
    ];

    final result = SimulatedAnnealing(
      const AnnealingConfig(iterations: 3000, seed: 1),
    ).run(initialRoutes: initial, cost: cost);

    expect(result.cost, lessThanOrEqualTo(cost(initial)));
    expect(result.cost, closeTo(cost(result.routes), 1e-9));
    final served = result.routes.expand((r) => r).toList()..sort();
    expect(served, [0, 1, 2, 3, 4, 5]);
  });

  test('same seed gives the same SA routes through the adapter', () async {
    final dataset = await MbgDataLoader.loadDataset();
    final cost = buildRoutesCost(dataset: dataset, config: _config);
    const sa = AnnealingConfig(iterations: 1000, seed: 9);

    final a = SimulatedAnnealing(sa).run(
      initialRoutes: [
        [0, 1, 2, 3, 4, 5],
        <int>[],
      ],
      cost: cost,
    );
    final b = SimulatedAnnealing(sa).run(
      initialRoutes: [
        [0, 1, 2, 3, 4, 5],
        <int>[],
      ],
      cost: cost,
    );
    expect(a.routes, b.routes);
    expect(a.cost, b.cost);
  });
}
