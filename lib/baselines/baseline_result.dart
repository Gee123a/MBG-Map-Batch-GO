import 'package:mbg_map_batch_go/data/school.dart';
import 'package:mbg_map_batch_go/risk/cost_function.dart';
import 'package:mbg_map_batch_go/scheduling/cooking_schedule.dart';

/// Unified output shape for the integrated AI method and baselines (B1, B2, B3).
class OptimizationResult {
  const OptimizationResult({
    required this.methodName,
    required this.routes,
    required this.schedules,
    required this.costBreakdown,
  });

  final String methodName;

  /// Per-vehicle ordered list of schools (excluding the depot).
  final List<List<School>> routes;

  /// Backward cooking and delivery schedule per vehicle (aligned with [routes]).
  final List<RouteSchedule> schedules;

  /// Exact proposal objective cost breakdown.
  final CostBreakdown costBreakdown;
}
