import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/data/scenario_config.dart';
import 'package:mbg_map_batch_go/risk/risk.dart';

void main() {
  group('PortionRiskBn CPT validity', () {
    test('all growthCpt rows sum to 1.0', () {
      for (final ageEntry in PortionRiskBn.growthCpt.entries) {
        for (final tempEntry in ageEntry.value.entries) {
          final probs = tempEntry.value;
          expect(probs.length, 3);
          final sum = probs.reduce((a, b) => a + b);
          expect(sum, closeTo(1.0, 1e-9));
        }
      }
    });

    test('all riskCpt rows sum to 1.0', () {
      for (final menuEntry in PortionRiskBn.riskCpt.entries) {
        for (final growthEntry in menuEntry.value.entries) {
          final probs = growthEntry.value;
          expect(probs.length, 3);
          final sum = probs.reduce((a, b) => a + b);
          expect(sum, closeTo(1.0, 1e-9));
        }
      }
    });
  });

  group('PortionRiskBn inference', () {
    test('posterior probabilities sum to 1.0 for all combinations', () {
      for (final age in [30.0, 150.0, 210.0, 260.0]) {
        for (final menu in MenuType.values) {
          for (final temp in TemperatureLevel.values) {
            final res = PortionRiskBn.evaluate(
              foodAgeMinutes: age,
              menuType: menu,
              temperatureLevel: temp,
            );
            final sum = res.lowRiskProbability +
                res.mediumRiskProbability +
                res.highRiskProbability;
            expect(sum, closeTo(1.0, 1e-9));
          }
        }
      }
    });

    test('flags unsafe strictly when foodAgeMinutes > 240', () {
      final atLimit = PortionRiskBn.evaluate(
        foodAgeMinutes: 240.0,
        menuType: MenuType.normal,
        temperatureLevel: TemperatureLevel.hot,
      );
      expect(atLimit.ageBucket, FoodAgeBucket.threeToFourHours);
      expect(atLimit.isUnsafe, isFalse);

      final overLimit = PortionRiskBn.evaluate(
        foodAgeMinutes: 241.0,
        menuType: MenuType.normal,
        temperatureLevel: TemperatureLevel.hot,
      );
      expect(overLimit.ageBucket, FoodAgeBucket.over4Hours);
      expect(overLimit.isUnsafe, isTrue);
      expect(overLimit.riskLabel, 'Unsafe');
    });

    test('risk increases monotonically with food age, ambient temp, and egg/coconut menu', () {
      final youngHotNormal = PortionRiskBn.evaluate(
        foodAgeMinutes: 60.0,
        menuType: MenuType.normal,
        temperatureLevel: TemperatureLevel.hot,
      );
      final midAmbientNormal = PortionRiskBn.evaluate(
        foodAgeMinutes: 150.0,
        menuType: MenuType.normal,
        temperatureLevel: TemperatureLevel.ambient,
      );
      final midAmbientEgg = PortionRiskBn.evaluate(
        foodAgeMinutes: 150.0,
        menuType: MenuType.eggOrCoconutMilk,
        temperatureLevel: TemperatureLevel.ambient,
      );
      final oldAmbientEgg = PortionRiskBn.evaluate(
        foodAgeMinutes: 250.0,
        menuType: MenuType.eggOrCoconutMilk,
        temperatureLevel: TemperatureLevel.ambient,
      );

      expect(youngHotNormal.isHighRisk, isFalse);
      expect(youngHotNormal.highRiskProbability, lessThan(0.1));
      expect(midAmbientNormal.highRiskProbability,
          greaterThan(youngHotNormal.highRiskProbability));
      expect(midAmbientEgg.highRiskProbability,
          greaterThan(midAmbientNormal.highRiskProbability));
      expect(midAmbientEgg.isHighRisk, isTrue);
      expect(oldAmbientEgg.highRiskProbability,
          greaterThan(midAmbientEgg.highRiskProbability));
      expect(oldAmbientEgg.isUnsafe, isTrue);
    });

    test('riskLabel uses argmax over (low, medium, high) for threeToFourHours warm normal', () {
      final res = PortionRiskBn.evaluate(
        foodAgeMinutes: 200.0,
        menuType: MenuType.normal,
        temperatureLevel: TemperatureLevel.warm,
      );
      expect(res.isUnsafe, isFalse);
      expect(res.isHighRisk, isFalse); // 0.3545 < 0.5
      expect(res.highRiskProbability, greaterThan(res.lowRiskProbability));
      expect(res.highRiskProbability, greaterThan(res.mediumRiskProbability));
      expect(res.riskLabel, 'High');
    });

    test('clamps negative foodAgeMinutes to 0 and handles bucket boundaries 120/180', () {
      final negative = PortionRiskBn.evaluate(
        foodAgeMinutes: -15.0,
        menuType: MenuType.normal,
        temperatureLevel: TemperatureLevel.hot,
      );
      expect(negative.foodAgeMinutes, 0.0);
      expect(negative.ageBucket, FoodAgeBucket.under2Hours);

      expect(
        PortionRiskBn.bucketForAge(120.0),
        FoodAgeBucket.twoToThreeHours,
      );
      expect(
        PortionRiskBn.bucketForAge(180.0),
        FoodAgeBucket.threeToFourHours,
      );
    });
  });
}
