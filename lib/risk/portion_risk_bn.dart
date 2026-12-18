import 'package:mbg_map_batch_go/data/scenario_config.dart';

/// Discretized food age buckets (minutes from cooking finish to serving).
enum FoodAgeBucket {
  under2Hours,
  twoToThreeHours,
  threeToFourHours,
  over4Hours,
}

/// Latent bacterial growth state in the 2-layer Bayesian Network.
enum BacterialGrowthLevel {
  low,
  moderate,
  high,
}

/// Posterior risk distribution and safety flags for a school's meal batch.
class PortionRiskAssessment {
  const PortionRiskAssessment({
    required this.foodAgeMinutes,
    required this.ageBucket,
    required this.lowRiskProbability,
    required this.mediumRiskProbability,
    required this.highRiskProbability,
    required this.isHighRisk,
    required this.isUnsafe,
  });

  final double foodAgeMinutes;
  final FoodAgeBucket ageBucket;
  final double lowRiskProbability;
  final double mediumRiskProbability;
  final double highRiskProbability;

  /// `true` when [highRiskProbability] >= [PortionRiskBn.highRiskThreshold].
  final bool isHighRisk;

  /// `true` when [foodAgeMinutes] exceeds [PortionRiskBn.maxSafeAgeMinutes] (4 hours).
  final bool isUnsafe;

  String get riskLabel {
    if (isUnsafe) return 'Unsafe';
    if (isHighRisk ||
        (highRiskProbability >= mediumRiskProbability &&
            highRiskProbability >= lowRiskProbability)) {
      return 'High';
    }
    if (mediumRiskProbability >= lowRiskProbability) return 'Medium';
    return 'Low';
  }
}

/// Bayesian Network for meal portion spoilage risk.
///
/// Network structure:
/// `(FoodAgeBucket, TemperatureLevel) -> BacterialGrowthLevel`
/// `(BacterialGrowthLevel, MenuType) -> PortionRisk {low, medium, high}`
///
/// CPT values are team-assumed priors (not empirical lab measurements).
class PortionRiskBn {
  const PortionRiskBn._();

  /// Food age limit in minutes (4 hours = 240 min). Beyond this is unsafe.
  static const double maxSafeAgeMinutes = 240.0;

  /// Posterior probability threshold above which a portion is flagged high risk.
  static const double highRiskThreshold = 0.5;

  /// Team-assumed CPT: `P(BacterialGrowthLevel | FoodAgeBucket, TemperatureLevel)`.
  /// Order of probabilities: `[low, moderate, high]`.
  static const Map<FoodAgeBucket, Map<TemperatureLevel, List<double>>>
      growthCpt = {
    FoodAgeBucket.under2Hours: {
      TemperatureLevel.hot: [0.92, 0.07, 0.01],
      TemperatureLevel.warm: [0.75, 0.20, 0.05],
      TemperatureLevel.ambient: [0.55, 0.35, 0.10],
    },
    FoodAgeBucket.twoToThreeHours: {
      TemperatureLevel.hot: [0.80, 0.16, 0.04],
      TemperatureLevel.warm: [0.45, 0.40, 0.15],
      TemperatureLevel.ambient: [0.20, 0.45, 0.35],
    },
    FoodAgeBucket.threeToFourHours: {
      TemperatureLevel.hot: [0.60, 0.30, 0.10],
      TemperatureLevel.warm: [0.20, 0.45, 0.35],
      TemperatureLevel.ambient: [0.05, 0.25, 0.70],
    },
    FoodAgeBucket.over4Hours: {
      TemperatureLevel.hot: [0.35, 0.35, 0.30],
      TemperatureLevel.warm: [0.05, 0.25, 0.70],
      TemperatureLevel.ambient: [0.01, 0.09, 0.90],
    },
  };

  /// Team-assumed CPT: `P(PortionRisk | BacterialGrowthLevel, MenuType)`.
  /// Order of probabilities: `[lowRisk, mediumRisk, highRisk]`.
  static const Map<MenuType, Map<BacterialGrowthLevel, List<double>>>
      riskCpt = {
    MenuType.normal: {
      BacterialGrowthLevel.low: [0.90, 0.09, 0.01],
      BacterialGrowthLevel.moderate: [0.30, 0.50, 0.20],
      BacterialGrowthLevel.high: [0.05, 0.20, 0.75],
    },
    MenuType.eggOrCoconutMilk: {
      BacterialGrowthLevel.low: [0.75, 0.20, 0.05],
      BacterialGrowthLevel.moderate: [0.10, 0.35, 0.55],
      BacterialGrowthLevel.high: [0.02, 0.08, 0.90],
    },
  };

  /// Discretizes [foodAgeMinutes] into [FoodAgeBucket].
  /// Negative values are clamped to `0` (`under2Hours`).
  static FoodAgeBucket bucketForAge(double foodAgeMinutes) {
    if (foodAgeMinutes < 120.0) return FoodAgeBucket.under2Hours;
    if (foodAgeMinutes < 180.0) return FoodAgeBucket.twoToThreeHours;
    if (foodAgeMinutes <= maxSafeAgeMinutes) {
      return FoodAgeBucket.threeToFourHours;
    }
    return FoodAgeBucket.over4Hours;
  }

  /// Evaluates exact posterior risk probabilities by marginalizing over
  /// [BacterialGrowthLevel].
  static PortionRiskAssessment evaluate({
    required double foodAgeMinutes,
    required MenuType menuType,
    required TemperatureLevel temperatureLevel,
  }) {
    final clampedAge = foodAgeMinutes < 0 ? 0.0 : foodAgeMinutes;
    final ageBucket = bucketForAge(clampedAge);

    final growthProbs = growthCpt[ageBucket]![temperatureLevel]!;
    final menuRiskTable = riskCpt[menuType]!;

    var lowProb = 0.0;
    var mediumProb = 0.0;
    var highProb = 0.0;

    for (var gIdx = 0; gIdx < BacterialGrowthLevel.values.length; gIdx++) {
      final growthState = BacterialGrowthLevel.values[gIdx];
      final pGrowth = growthProbs[gIdx];
      final pRiskGivenGrowth = menuRiskTable[growthState]!;

      lowProb += pGrowth * pRiskGivenGrowth[0];
      mediumProb += pGrowth * pRiskGivenGrowth[1];
      highProb += pGrowth * pRiskGivenGrowth[2];
    }

    return PortionRiskAssessment(
      foodAgeMinutes: clampedAge,
      ageBucket: ageBucket,
      lowRiskProbability: lowProb,
      mediumRiskProbability: mediumProb,
      highRiskProbability: highProb,
      isHighRisk: highProb >= highRiskThreshold,
      isUnsafe: clampedAge > maxSafeAgeMinutes,
    );
  }
}
