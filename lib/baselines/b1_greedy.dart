import 'dart:math' as math;

import 'package:mbg_map_batch_go/data/data.dart';
import 'package:mbg_map_batch_go/risk/cost_function.dart';
import 'package:mbg_map_batch_go/scheduling/cooking_schedule.dart';

import 'baseline_result.dart';

/// How the single kitchen cooks for all routes in
/// [B1GreedyBaseline.evaluateRoutes]. Departures are the same in every plan;
/// food that is ready early waits in the kitchen.
enum CookingPlan {
  /// Routes are cooked one after another, each as late as its own deadline
  /// allows ([applyKitchenQueue]).
  perRoute,

  /// No schedule per route: everything is cooked before the most urgent route
  /// is loaded, one route after another in route order.
  allBeforeFirstRoute,

  /// Proposal wording ("semua masakan matang bersamaan") taken literally: all
  /// food is ready at the same moment, without the kitchen speed limit.
  /// Only used as an extra test in the evaluation.
  allAtOnce,
}

/// Baseline B1: Greedy nearest-neighbour routing without joint optimization.
///
/// Builds up to `config.vehicleCount` routes starting from the depot, always
/// picking the closest unvisited school that fits `config.vehicleCapacity`.
/// Any leftover schools when only the last vehicle remains are appended to it
/// so all schools are served and capacity overload is reflected in the cost.
///
/// Per proposal (Tabel 3), B1 mirrors current practice without a cooking
/// schedule per route: all food is ready before the most urgent route is
/// loaded. The team decided that B1 shares the kitchen speed limit with the
/// other methods, see [CookingPlan.allBeforeFirstRoute].
class B1GreedyBaseline {
  const B1GreedyBaseline._();

  static const String methodLabel = 'B1 Greedy';

  static OptimizationResult solve({
    required MbgDataset dataset,
    required ScenarioConfig config,
    CookingTimes times = const CookingTimes(),
  }) {
    if (config.vehicleCount <= 0) {
      throw ArgumentError.value(
        config.vehicleCount,
        'vehicleCount',
        'Must be positive',
      );
    }

    final remaining = List<School>.from(dataset.schools);
    final routes = List.generate(config.vehicleCount, (_) => <School>[]);

    for (var v = 0; v < config.vehicleCount && remaining.isNotEmpty; v++) {
      var currentId = dataset.depot.id;
      var usedCapacity = 0;
      final isLastVehicle = v == config.vehicleCount - 1;

      while (remaining.isNotEmpty) {
        final candidates = isLastVehicle
            ? remaining
            : remaining
                  .where((s) => usedCapacity + s.portionCount <= config.vehicleCapacity)
                  .toList();

        if (candidates.isEmpty) {
          // If this vehicle is empty and even a single school exceeds capacity,
          // let a later vehicle (or last vehicle) handle it; otherwise move on.
          break;
        }

        final next = _pickNearest(
          fromId: currentId,
          candidates: candidates,
          matrix: dataset.matrix,
          isTrafficJam: config.isTrafficJam,
        );
        routes[v].add(next);
        remaining.remove(next);
        usedCapacity += next.portionCount;
        currentId = next.id;
      }
    }

    return evaluateRoutes(
      methodName: methodLabel,
      routes: routes,
      dataset: dataset,
      config: config,
      times: times,
      cookingPlan: CookingPlan.allBeforeFirstRoute,
    );
  }

  /// Evaluates a list of [routes] using backward cooking schedules and
  /// [MbgCostFunction]. Distance is summed along `depot -> stop1 -> ... -> stopN`.
  ///
  /// [cookingPlan] sets how the kitchen cooks for these routes.
  static OptimizationResult evaluateRoutes({
    required String methodName,
    required List<List<School>> routes,
    required MbgDataset dataset,
    required ScenarioConfig config,
    CookingTimes times = const CookingTimes(),
    CookingPlan cookingPlan = CookingPlan.perRoute,
  }) {
    var schedules = <RouteSchedule>[];
    final distancesKm = <double>[];

    for (var v = 0; v < routes.length; v++) {
      final route = routes[v];
      if (route.isEmpty) {
        schedules.add(
          const RouteSchedule(
            cookStartMin: null,
            cookFinishMin: null,
            departureMin: null,
            stops: [],
          ),
        );
        distancesKm.add(0.0);
        continue;
      }

      final legMinutes = <double>[];
      final scheduleStops = <ScheduleStop>[];
      var distanceKm = 0.0;
      var prevId = dataset.depot.id;

      for (final school in route) {
        legMinutes.add(
          dataset.matrix.durationMin(
            prevId,
            school.id,
            isTrafficJam: config.isTrafficJam,
          ),
        );
        distanceKm += dataset.matrix.distanceKm(prevId, school.id);
        scheduleStops.add(
          ScheduleStop(
            id: school.id,
            serveTimeMin: school.serveTimeMin.toDouble(),
          ),
        );
        prevId = school.id;
      }

      schedules.add(
        buildBackwardSchedule(
          stops: scheduleStops,
          legMinutes: legMinutes,
          times: times,
        ),
      );
      distancesKm.add(distanceKm);
    }

    final portions = [
      for (final route in routes)
        route.fold<int>(0, (sum, school) => sum + school.portionCount),
    ];
    schedules = switch (cookingPlan) {
      CookingPlan.allAtOnce => _shareCookFinish(schedules, portions, times),
      CookingPlan.allBeforeFirstRoute => applyKitchenQueue(
          schedules: _shareCookFinish(schedules, portions, times),
          portions: portions,
          times: times,
        ),
      CookingPlan.perRoute => applyKitchenQueue(
          schedules: schedules,
          portions: portions,
          times: times,
        ),
    };

    final costInputs = [
      for (var v = 0; v < routes.length; v++)
        VehicleRouteCostInput(
          vehicleLabel: 'K${v + 1}',
          stops: [
            for (var i = 0; i < routes[v].length; i++)
              StopEvaluationInput(
                school: routes[v][i],
                arrivalTimeMin: schedules[v].stops[i].arrivalMin,
                foodAgeMinutes: schedules[v].stops[i].foodAgeMin,
              ),
          ],
          distanceKm: distancesKm[v],
        ),
    ];

    final breakdown = MbgCostFunction.evaluate(
      routes: costInputs,
      vehicleCapacity: config.vehicleCapacity,
      menuType: config.menuType,
      temperatureLevel: config.temperatureLevel,
    );

    return OptimizationResult(
      methodName: methodName,
      routes: routes,
      schedules: schedules,
      costBreakdown: breakdown,
    );
  }

  /// Gives every route the cooking finish of the most urgent route.
  static List<RouteSchedule> _shareCookFinish(
    List<RouteSchedule> schedules,
    List<int> portions,
    CookingTimes times,
  ) {
    final finishes = schedules.map((s) => s.cookFinishMin).whereType<double>();
    if (finishes.isEmpty) return schedules;
    final cookFinish = finishes.reduce(math.min);
    final cookStart =
        cookFinish - times.cookMinutesFor(portions.fold(0, (a, b) => a + b));

    return [
      for (final s in schedules)
        if (s.stops.isEmpty)
          s
        else
          s.withCookWindow(
            startMin: cookStart,
            finishMin: cookFinish,
            maxFoodAgeMin: times.maxFoodAgeMin,
          ),
    ];
  }

  static School _pickNearest({
    required String fromId,
    required List<School> candidates,
    required TravelMatrix matrix,
    required bool isTrafficJam,
  }) {
    var best = candidates.first;
    var bestDist = matrix.distanceKm(fromId, best.id);
    var bestDur = matrix.durationMin(fromId, best.id, isTrafficJam: isTrafficJam);

    for (var i = 1; i < candidates.length; i++) {
      final candidate = candidates[i];
      final dist = matrix.distanceKm(fromId, candidate.id);
      final dur = matrix.durationMin(
        fromId,
        candidate.id,
        isTrafficJam: isTrafficJam,
      );
      if (dist < bestDist ||
          (dist == bestDist &&
              (dur < bestDur ||
                  (dur == bestDur && candidate.id.compareTo(best.id) < 0)))) {
        best = candidate;
        bestDist = dist;
        bestDur = dur;
      }
    }
    return best;
  }
}
