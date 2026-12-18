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

    expect(result.unsafePortions, 0);
    expect(result.highRiskPortions, 0);
    expect(result.overloadPortions, 0);
    expect(result.totalDistanceKm, 12.5);
    expect(result.totalCost, 12.5);
    expect(result.safePortions, 550);
    expect(result.safePortionPercent, 100.0);
  });

  test('computes unsafe penalty as 100000 * (unsafePortions / totalPortions)', () {
    // 2 unsafe stops of 100 portions each = 200 unsafe out of 1000 total => 100000 * 0.2 = 20000
    const unsafeStop1 = School(
      id: 'u1',
      name: 'Unsafe 1',
      lat: -7.32,
      lng: 112.74,
      portionCount: 100,
      serveTimeMin: 720,
      isSynthetic: false,
    );
    const unsafeStop2 = School(
      id: 'u2',
      name: 'Unsafe 2',
      lat: -7.325,
      lng: 112.735,
      portionCount: 100,
      serveTimeMin: 660,
      isSynthetic: false,
    );
    const safeStop = School(
      id: 's1',
      name: 'Safe 1',
      lat: -7.33,
      lng: 112.73,
      portionCount: 800,
      serveTimeMin: 720,
      isSynthetic: false,
    );

    final result = MbgCostFunction.evaluate(
      routes: const [
        VehicleRouteCostInput(
          distanceKm: 8.0,
          stops: [
            // Late arrival (711 > 720 - 10)
            StopEvaluationInput(
              school: unsafeStop1,
              arrivalTimeMin: 711,
              foodAgeMinutes: 60,
            ),
            // Food age > 240 (hot normal -> highRiskProbability < 0.5, so only unsafe)
            StopEvaluationInput(
              school: unsafeStop2,
              arrivalTimeMin: 640,
              foodAgeMinutes: 245,
            ),
            StopEvaluationInput(
              school: safeStop,
              arrivalTimeMin: 700,
              foodAgeMinutes: 60,
            ),
          ],
        ),
      ],
      vehicleCapacity: 1000,
      menuType: MenuType.normal,
      temperatureLevel: TemperatureLevel.hot,
    );

    expect(result.totalPortions, 1000);
    expect(result.unsafeStopCount, 2);
    expect(result.unsafePortions, 200);
    expect(result.highRiskPortions, 0);
    expect(result.overloadPortions, 0);
    expect(result.unsafePenalty, closeTo(20000.0, 1e-9));
    expect(result.totalCost, closeTo(20008.0, 1e-9));
    expect(result.safePortions, 800);
    expect(result.safePortionPercent, closeTo(80.0, 1e-9));
  });

  test('computes highRisk and overload penalties as ratios over totalPortions', () {
    // schoolA (300 portions): 150 min + ambient + eggOrCoconutMilk => highRisk, not unsafe
    // schoolB (250 portions): safe
    // totalPortions = 550, vehicleCapacity = 500 => overloadPortions = 50
    // highRiskPenalty = 20000 * (300 / 550)
    // overloadPenalty = 5000 * (50 / 550)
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

    const expectedHighRiskPenalty = 20000.0 * (300.0 / 550.0);
    const expectedOverloadPenalty = 5000.0 * (50.0 / 550.0);

    expect(result.unsafePortions, 0);
    expect(result.highRiskPortions, 300);
    expect(result.overloadPortions, 50);
    expect(result.overloadVehicleCount, 1);
    expect(result.highRiskPenalty, closeTo(expectedHighRiskPenalty, 1e-9));
    expect(result.overloadPenalty, closeTo(expectedOverloadPenalty, 1e-9));
    expect(
      result.totalCost,
      closeTo(expectedHighRiskPenalty + expectedOverloadPenalty + 10.25, 1e-9),
    );
    expect(result.safePortions, 250);
    expect(result.totalPortions, 550);
  });

  test('handles empty routes with zero totalPortions safely', () {
    final result = MbgCostFunction.evaluate(
      routes: const [],
      vehicleCapacity: 500,
      menuType: MenuType.normal,
      temperatureLevel: TemperatureLevel.hot,
    );

    expect(result.totalCost, 0.0);
    expect(result.totalPortions, 0);
    expect(result.safePortionPercent, 100.0);
  });

  test('computes overload per vehicle without netting under-capacity vehicles and applies additive unsafe+highRisk penalties', () {
    // K1: 600 portions (capacity 500 => 100 overload), stop is both unsafe (250 min) and highRisk
    // K2: 200 portions (capacity 500 => 0 overload, does NOT offset K1's 100 overload), stop is safe
    const bigSchool = School(
      id: 'big',
      name: 'Big School',
      lat: -7.32,
      lng: 112.74,
      portionCount: 600,
      serveTimeMin: 720,
      isSynthetic: false,
    );
    const smallSchool = School(
      id: 'small',
      name: 'Small School',
      lat: -7.33,
      lng: 112.73,
      portionCount: 200,
      serveTimeMin: 720,
      isSynthetic: false,
    );

    final result = MbgCostFunction.evaluate(
      routes: const [
        VehicleRouteCostInput(
          vehicleLabel: 'K1',
          distanceKm: 5.0,
          stops: [
            StopEvaluationInput(
              school: bigSchool,
              arrivalTimeMin: 700,
              foodAgeMinutes: 250, // > 240 => unsafe AND highRisk for ambient+egg
            ),
          ],
        ),
        VehicleRouteCostInput(
          vehicleLabel: 'K2',
          distanceKm: 3.0,
          stops: [
            StopEvaluationInput(
              school: smallSchool,
              arrivalTimeMin: 700,
              foodAgeMinutes: 60, // safe
            ),
          ],
        ),
      ],
      vehicleCapacity: 500,
      menuType: MenuType.eggOrCoconutMilk,
      temperatureLevel: TemperatureLevel.ambient,
    );

    const expectedUnsafe = 100000.0 * (600.0 / 800.0);
    const expectedHighRisk = 20000.0 * (600.0 / 800.0);
    const expectedOverload = 5000.0 * (100.0 / 800.0);

    expect(result.totalPortions, 800);
    expect(result.unsafePortions, 600);
    expect(result.highRiskPortions, 600);
    expect(result.overloadPortions, 100);
    expect(result.overloadVehicleCount, 1);
    expect(result.safePortions, 200);
    expect(
      result.totalCost,
      closeTo(expectedUnsafe + expectedHighRisk + expectedOverload + 8.0, 1e-9),
    );
  });
}
