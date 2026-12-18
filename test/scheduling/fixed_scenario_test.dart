import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';

/// Skenario tetap: 6 pemberhentian, 2 kendaraan.
///
/// Biaya uji = jumlah inversi di dalam tiap rute + selisih ukuran rute dari 3.
/// Nilai minimum 0 hanya tercapai jika tiap rute terurut dan berisi 3 stop.
double inversionCost(List<List<int>> routes) {
  var cost = 0.0;
  for (final route in routes) {
    cost += (route.length - 3).abs();
    for (var i = 0; i < route.length; i++) {
      for (var j = i + 1; j < route.length; j++) {
        if (route[i] > route[j]) cost += 1;
      }
    }
  }
  return cost;
}

const _initialRoutes = [
  [5, 3, 1],
  [0, 4, 2],
];

void main() {
  test('fixed scenario: SA reaches the known optimum with the team config', () {
    final result = SimulatedAnnealing().run(
      initialRoutes: _initialRoutes,
      cost: inversionCost,
    );

    expect(inversionCost(_initialRoutes), greaterThan(0));
    expect(result.cost, 0.0);
    expect(result.routes.map((r) => r.length), [3, 3]);
    for (final route in result.routes) {
      expect(route, [...route]..sort());
    }
    expect(result.routes.expand((r) => r).toList()..sort(), [0, 1, 2, 3, 4, 5]);
    expect(result.iterations, 20000);
  });

  test('fixed scenario: same seed gives the same routes every run', () {
    final first = SimulatedAnnealing().run(
      initialRoutes: _initialRoutes,
      cost: inversionCost,
    );
    final second = SimulatedAnnealing().run(
      initialRoutes: _initialRoutes,
      cost: inversionCost,
    );

    expect(first.routes, second.routes);
    expect(first.acceptedMoves, second.acceptedMoves);
  });

  test('fixed scenario: backward schedule for a sorted 3-stop route', () {
    // Dapur -> S0 (15 menit) -> S1 (10 menit) -> S2 (10 menit).
    // Jam sajian: 600, 620, 640.
    // Batas keberangkatan: S0 600-10-15=575, S1 620-10-25=585, S2 640-10-35=595.
    // Paling lambat = 575. Masak selesai = 575-15 = 560.
    const stops = [
      ScheduleStop(id: 'S0', serveTimeMin: 600),
      ScheduleStop(id: 'S1', serveTimeMin: 620),
      ScheduleStop(id: 'S2', serveTimeMin: 640),
    ];
    final schedule = buildBackwardSchedule(
      stops: stops,
      legMinutes: const [15, 10, 10],
    );

    expect(schedule.departureMin, 575);
    expect(schedule.cookFinishMin, 560);
    expect(schedule.cookStartMin, 500);
    expect(schedule.stops.map((s) => s.arrivalMin), [590, 600, 610]);
    expect(schedule.stops.map((s) => s.foodAgeMin), [40, 60, 80]);
    expect(schedule.stops.any((s) => s.isLate || s.isUnsafe), isFalse);
  });
}
