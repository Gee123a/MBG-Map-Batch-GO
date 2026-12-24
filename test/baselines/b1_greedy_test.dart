import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/baselines/baselines.dart';
import 'package:mbg_map_batch_go/data/data.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('B1GreedyBaseline', () {
    test('solves real SPPG Jemur Wonosari dataset covering all 6 schools', () async {
      final dataset = await MbgDataLoader.loadDataset();
      const config = ScenarioConfig(
        vehicleCount: 2,
        vehicleCapacity: 1100,
        isTrafficJam: false,
        menuType: MenuType.normal,
        temperatureLevel: TemperatureLevel.hot,
      );

      final result = B1GreedyBaseline.solve(dataset: dataset, config: config);

      expect(result.methodName, B1GreedyBaseline.methodLabel);
      expect(result.routes.length, 2);
      expect(result.schedules.length, 2);

      final visitedIds = result.routes.expand((r) => r).map((s) => s.id).toSet();
      expect(visitedIds.length, dataset.schools.length);
      expect(result.costBreakdown.totalPortions, 1920);
      expect(result.costBreakdown.totalDistanceKm, greaterThan(0.0));
      expect(result.costBreakdown.overloadPortions, 0);
    });

    test('records overload when total demand exceeds total vehicle capacity', () async {
      final dataset = await MbgDataLoader.loadDataset();
      const config = ScenarioConfig(
        vehicleCount: 2,
        vehicleCapacity: 800,
        isTrafficJam: true,
        menuType: MenuType.eggOrCoconutMilk,
        temperatureLevel: TemperatureLevel.warm,
      );

      final result = B1GreedyBaseline.solve(dataset: dataset, config: config);

      expect(result.routes.expand((r) => r).length, dataset.schools.length);
      expect(result.costBreakdown.overloadPortions, greaterThan(0));
      expect(result.costBreakdown.overloadPenalty, greaterThan(0.0));
    });

    test('solves synthetic 15-school scenario using TravelMatrix.fromHaversine', () {
      const depot = School(
        id: kDepotId,
        name: 'Depot',
        lat: -7.3335,
        lng: 112.7355,
        portionCount: 0,
        serveTimeMin: 0,
        isSynthetic: false,
      );
      final schools = SyntheticSchoolGenerator.generate(
        count: 15,
        depotLat: depot.lat,
        depotLng: depot.lng,
        seed: 42,
      );
      final matrix = TravelMatrix.fromHaversine(depot: depot, schools: schools);
      final dataset = MbgDataset(depot: depot, schools: schools, matrix: matrix);

      const config = ScenarioConfig(
        vehicleCount: 3,
        vehicleCapacity: 2000,
        isTrafficJam: false,
        menuType: MenuType.normal,
        temperatureLevel: TemperatureLevel.hot,
      );

      final result = B1GreedyBaseline.solve(dataset: dataset, config: config);
      expect(result.routes.expand((r) => r).length, 15);
      expect(result.costBreakdown.totalDistanceKm, greaterThan(0.0));
    });

    test('all routes finish cooking together, at the most urgent route', () {
      const depot = School(
        id: kDepotId,
        name: 'Depot',
        lat: -7.3335,
        lng: 112.7355,
        portionCount: 0,
        serveTimeMin: 0,
        isSynthetic: false,
      );
      // Capacity 100 puts each school in its own vehicle: 09:00 and 14:00.
      const schools = [
        School(
          id: 'pagi',
          name: 'Pagi',
          lat: -7.3300,
          lng: 112.7355,
          portionCount: 100,
          serveTimeMin: 540,
          isSynthetic: true,
        ),
        School(
          id: 'siang',
          name: 'Siang',
          lat: -7.3200,
          lng: 112.7355,
          portionCount: 100,
          serveTimeMin: 840,
          isSynthetic: true,
        ),
      ];
      final dataset = MbgDataset(
        depot: depot,
        schools: schools,
        matrix: TravelMatrix.fromHaversine(depot: depot, schools: schools),
      );
      const config = ScenarioConfig(
        vehicleCount: 3,
        vehicleCapacity: 100,
        isTrafficJam: false,
        menuType: MenuType.normal,
        temperatureLevel: TemperatureLevel.hot,
      );

      final b1 = B1GreedyBaseline.solve(dataset: dataset, config: config);
      final perRoute = B1GreedyBaseline.evaluateRoutes(
        methodName: 'per rute',
        routes: b1.routes,
        dataset: dataset,
        config: config,
      );

      expect(b1.routes.map((r) => r.length), [1, 1, 0]);
      expect(b1.schedules[2].cookFinishMin, isNull);
      expect(b1.schedules[0].cookFinishMin, perRoute.schedules[0].cookFinishMin);
      expect(b1.schedules[1].cookFinishMin, b1.schedules[0].cookFinishMin);
      expect(b1.schedules[1].cookStartMin, b1.schedules[0].cookStartMin);
      // Departure stays the same; the food just waits longer.
      expect(b1.schedules[1].departureMin, perRoute.schedules[1].departureMin);
      expect(
        b1.schedules[1].stops.single.foodAgeMin,
        840 - b1.schedules[0].cookFinishMin!,
      );
      expect(b1.schedules[1].stops.single.isUnsafe, isTrue);
      expect(b1.costBreakdown.unsafePortions, 100);
      expect(perRoute.costBreakdown.unsafePortions, 0);
    });

    test('handles empty schools and rejects non-positive vehicleCount', () {
      const depot = School(
        id: kDepotId,
        name: 'Depot',
        lat: -7.3335,
        lng: 112.7355,
        portionCount: 0,
        serveTimeMin: 0,
        isSynthetic: false,
      );
      final matrix = TravelMatrix.fromHaversine(depot: depot, schools: const []);
      final emptyDataset = MbgDataset(
        depot: depot,
        schools: const [],
        matrix: matrix,
      );

      const config = ScenarioConfig(
        vehicleCount: 2,
        vehicleCapacity: 500,
        isTrafficJam: false,
        menuType: MenuType.normal,
        temperatureLevel: TemperatureLevel.hot,
      );

      final result = B1GreedyBaseline.solve(dataset: emptyDataset, config: config);
      expect(result.costBreakdown.totalCost, 0.0);
      expect(result.costBreakdown.totalPortions, 0);

      expect(
        () => B1GreedyBaseline.solve(
          dataset: emptyDataset,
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
  });
}
