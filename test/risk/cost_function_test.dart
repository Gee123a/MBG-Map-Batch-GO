import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/data/scenario_config.dart';
import 'package:mbg_map_batch_go/data/school.dart';
import 'package:mbg_map_batch_go/risk/risk.dart';

void main() {
  const schoolA = School(
    id: 'a',
    name: 'School A',
    lat: -7.32,
    lng: 112.74,
    portionCount: 300,
    serveTimeMin: 720, // 12:00
    isSynthetic: false,
  );

  const schoolB = School(
    id: 'b',
    name: 'School B',
    lat: -7.33,
    lng: 112.73,
    portionCount: 250,
    serveTimeMin: 660, // 11:00
    isSynthetic: false,
  );

  test('clean feasible route has zero penalties and cost equals distanceKm', () {
    final result = MbgCostFunction.evaluate(
      routes: const [
        VehicleRouteCostInput(
          vehicleLabel: 'K1',
          distanceKm: 12.5,
          stops: [
            StopEvaluationInput(
              school: schoolA,
              arrivalTimeMin: 705, // 15 min before 720 (ok: >= 10 min)
              foodAgeMinutes: 60,
            ),
            StopEvaluationInput(
              school: schoolB,
              arrivalTimeMin: 650, // exactly 10 min before 660 (ok)
              foodAgeMinutes: 90,
            ),
          ],
        ),
      ],
      vehicleCapacity: 600,
      menuType: MenuType.normal,
      temperatureLevel: TemperatureLevel.hot,
    );

    expect(result.unsafeStopCount, 0);
    expect(result.highRiskStopCount, 0);
    expect(result.overloadVehicleCount, 0);
    expect(result.totalDistanceKm, 12.5);
    expect(result.totalCost, 12.5);
    expect(result.safePortions, 550);
    expect(result.safePortionPercent, 100.0);
  });

  test('applies 100000 unsafe penalty for foodAge > 240 or arrival < 10 min before serveTime', () {
    final result = MbgCostFunction.evaluate(
      routes: const [
        VehicleRouteCostInput(
          distanceKm: 8.0,
          stops: [
            // Late arrival (711 > 720 - 10), even though foodAge is 60
            StopEvaluationInput(
              school: schoolA,
              arrivalTimeMin: 711,
              foodAgeMinutes: 60,
            ),
            // Food age > 240 (hot normal -> highRiskProbability < 0.5, so only unsafe)
            StopEvaluationInput(
              school: schoolB,
              arrivalTimeMin: 640,
              foodAgeMinutes: 245,
            ),
          ],
        ),
      ],
      vehicleCapacity: 600,
      menuType: MenuType.normal,
      temperatureLevel: TemperatureLevel.hot,
    );

    expect(result.unsafeStopCount, 2);
    expect(result.highRiskStopCount, 0);
    expect(result.overloadVehicleCount, 0);
    expect(result.unsafePenalty, 200000.0);
    expect(result.totalCost, 200008.0);
    expect(result.safePortions, 0);
  });

  test('applies 20000 high risk penalty and 5000 overload penalty accurately', () {
    // 150 min + ambient + eggOrCoconutMilk => highRiskProbability > 0.5, not unsafe
    // Total portions = 300 + 250 = 550 > vehicleCapacity 500 => 1 overloaded vehicle
    final result = MbgCostFunction.evaluate(
      routes: const [
        VehicleRouteCostInput(
          distanceKm: 10.25,
          stops: [
            StopEvaluationInput(
              school: schoolA,
              arrivalTimeMin: 700,
              foodAgeMinutes: 150,
            ),
            StopEvaluationInput(
              school: schoolB,
              arrivalTimeMin: 640,
              foodAgeMinutes: 60,
            ),
          ],
        ),
      ],
      vehicleCapacity: 500,
      menuType: MenuType.eggOrCoconutMilk,
      temperatureLevel: TemperatureLevel.ambient,
    );

    expect(result.unsafeStopCount, 0);
    expect(result.highRiskStopCount, 1);
    expect(result.overloadVehicleCount, 1);
    expect(result.highRiskPenalty, 20000.0);
    expect(result.overloadPenalty, 5000.0);
    expect(result.totalCost, closeTo(25010.25, 1e-9));
    expect(result.safePortions, 250);
    expect(result.totalPortions, 550);
  });
}
