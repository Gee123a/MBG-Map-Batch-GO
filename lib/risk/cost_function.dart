import 'dart:math' as math;

import 'package:mbg_map_batch_go/data/scenario_config.dart';
import 'package:mbg_map_batch_go/data/school.dart';

import 'portion_risk_bn.dart';

/// Per-stop timing input for [MbgCostFunction].
class StopEvaluationInput {
  const StopEvaluationInput({
    required this.school,
    required this.arrivalTimeMin,
    required this.foodAgeMinutes,
  });

  final School school;

  /// Arrival time at [school] in minutes from midnight.
  final double arrivalTimeMin;

  /// Elapsed minutes from cooking finish to serving/consumption.
  final double foodAgeMinutes;
}

/// Per-vehicle route input for [MbgCostFunction].
class VehicleRouteCostInput {
  const VehicleRouteCostInput({
    required this.stops,
    required this.distanceKm,
    this.vehicleLabel = '',
  });

  final String vehicleLabel;
  final List<StopEvaluationInput> stops;
  final double distanceKm;

  int get totalPortions =>
      stops.fold(0, (sum, stop) => sum + stop.school.portionCount);
}

/// Detailed breakdown of the exact MBG objective cost.
///
/// Note: [unsafePortions] and [highRiskPortions] are additive (a stop that is
/// both unsafe and high risk is counted in both), while [safePortions] only
/// counts stops that are neither unsafe nor high risk. Consequently,
/// `unsafePortions + highRiskPortions + safePortions` may exceed
/// [totalPortions].
class CostBreakdown {
  const CostBreakdown({
    required this.totalCost,
    required this.unsafePortions,
    required this.highRiskPortions,
    required this.overloadPortions,
    required this.unsafeStopCount,
    required this.highRiskStopCount,
    required this.overloadVehicleCount,
    required this.totalDistanceKm,
    required this.unsafePenalty,
    required this.highRiskPenalty,
    required this.overloadPenalty,
    required this.safePortions,
    required this.totalPortions,
  });

  final double totalCost;
  final int unsafePortions;
  final int highRiskPortions;
  final int overloadPortions;
  final int unsafeStopCount;
  final int highRiskStopCount;
  final int overloadVehicleCount;
  final double totalDistanceKm;
  final double unsafePenalty;
  final double highRiskPenalty;
  final double overloadPenalty;
  final int safePortions;
  final int totalPortions;

  double get safePortionPercent =>
      totalPortions == 0 ? 100.0 : (safePortions / totalPortions) * 100.0;
}

/// Exact objective cost function shared by SA and baseline comparisons.
///
/// Formula (portion-ratio based per proposal):
/// `100000 * (unsafePortions / totalPortions)`
/// `+ 20000 * (highRiskPortions / totalPortions)`
/// `+ 5000 * (overloadPortions / totalPortions)`
/// `+ totalDistanceKm`
///
/// Team assumptions documented here:
/// - A stop is **unsafe** if `foodAgeMinutes > 240` OR `arrivalTimeMin > serveTimeMin - 10`.
/// - A stop is **high risk** if `PortionRiskBn.evaluate(...).isHighRisk` (`P(HighRisk) >= 0.5`).
/// - Vehicle **overload portions** are `max(0, route.totalPortions - vehicleCapacity)`.
class MbgCostFunction {
  const MbgCostFunction._();

  static const double unsafeWeight = 100000.0;
  static const double highRiskWeight = 20000.0;
  static const double overloadWeight = 5000.0;

  /// Required minimum arrival lead time before `school.serveTimeMin`.
  static const double arrivalLeadTimeMin = 10.0;

  /// Returns `true` when the vehicle arrives less than [arrivalLeadTimeMin]
  /// before [serveTimeMin] (or after [serveTimeMin]).
  static bool isArrivalLate({
    required double arrivalTimeMin,
    required int serveTimeMin,
  }) {
    return arrivalTimeMin > serveTimeMin - arrivalLeadTimeMin;
  }

  /// Evaluates [routes] under the given [vehicleCapacity], [menuType], and
  /// [temperatureLevel].
  static CostBreakdown evaluate({
    required List<VehicleRouteCostInput> routes,
    required int vehicleCapacity,
    required MenuType menuType,
    required TemperatureLevel temperatureLevel,
  }) {
    var unsafePortions = 0;
    var highRiskPortions = 0;
    var overloadPortions = 0;
    var unsafeStopCount = 0;
    var highRiskStopCount = 0;
    var overloadVehicleCount = 0;
    var totalDistanceKm = 0.0;
    var safePortions = 0;
    var totalPortions = 0;

    for (final route in routes) {
      totalDistanceKm += route.distanceKm;
      final excess = math.max(0, route.totalPortions - vehicleCapacity);
      if (excess > 0) {
        overloadVehicleCount++;
        overloadPortions += excess;
      }

      for (final stop in route.stops) {
        final portions = stop.school.portionCount;
        totalPortions += portions;

        final assessment = PortionRiskBn.evaluate(
          foodAgeMinutes: stop.foodAgeMinutes,
          menuType: menuType,
          temperatureLevel: temperatureLevel,
        );

        final late = isArrivalLate(
          arrivalTimeMin: stop.arrivalTimeMin,
          serveTimeMin: stop.school.serveTimeMin,
        );
        final unsafe = assessment.isUnsafe || late;
        final highRisk = assessment.isHighRisk;

        if (unsafe) {
          unsafeStopCount++;
          unsafePortions += portions;
        }
        if (highRisk) {
          highRiskStopCount++;
          highRiskPortions += portions;
        }
        if (!unsafe && !highRisk) {
          safePortions += portions;
        }
      }
    }

    final unsafePenalty = totalPortions == 0
        ? 0.0
        : unsafeWeight * (unsafePortions / totalPortions);
    final highRiskPenalty = totalPortions == 0
        ? 0.0
        : highRiskWeight * (highRiskPortions / totalPortions);
    final overloadPenalty = totalPortions == 0
        ? 0.0
        : overloadWeight * (overloadPortions / totalPortions);
    final totalCost =
        unsafePenalty + highRiskPenalty + overloadPenalty + totalDistanceKm;

    return CostBreakdown(
      totalCost: totalCost,
      unsafePortions: unsafePortions,
      highRiskPortions: highRiskPortions,
      overloadPortions: overloadPortions,
      unsafeStopCount: unsafeStopCount,
      highRiskStopCount: highRiskStopCount,
      overloadVehicleCount: overloadVehicleCount,
      totalDistanceKm: totalDistanceKm,
      unsafePenalty: unsafePenalty,
      highRiskPenalty: highRiskPenalty,
      overloadPenalty: overloadPenalty,
      safePortions: safePortions,
      totalPortions: totalPortions,
    );
  }
}
