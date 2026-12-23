import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';

/// Biaya uji: jumlah pasangan bertetangga yang tidak berurutan naik.
/// Nol berarti semua pemberhentian sudah berurutan dalam satu rute.
double sortednessCost(List<List<int>> routes) {
  var cost = 0.0;
  for (final route in routes) {
    for (var i = 1; i < route.length; i++) {
      if (route[i] < route[i - 1]) cost += 1;
    }
  }
  return cost;
}

void main() {
  test('default config is the tuned one: 500.0 -> 0.05 over 20000 iterations', () {
    const config = AnnealingConfig();
    expect(config.startTemperature, 500.0);
    expect(config.endTemperature, 0.05);
    expect(config.iterations, 20000);

    final sa = SimulatedAnnealing();
    expect(sa.temperatureAt(0), closeTo(500.0, 1e-9));
    expect(sa.temperatureAt(config.iterations - 1), closeTo(0.05, 1e-9));
    expect(sa.temperatureAt(1), lessThan(sa.temperatureAt(0)));
  });

  test('keeps every stop exactly once', () {
    final sa = SimulatedAnnealing(const AnnealingConfig(iterations: 2000));
    final result = sa.run(
      initialRoutes: [
        [0, 1, 2, 3],
        [4, 5],
        [6, 7],
      ],
      cost: sortednessCost,
    );

    final flat = result.routes.expand((r) => r).toList()..sort();
    expect(flat, [0, 1, 2, 3, 4, 5, 6, 7]);
    expect(result.routes.length, 3);
  });

  test('finds the sorted single-route order from a reversed start', () {
    final sa = SimulatedAnnealing(const AnnealingConfig(iterations: 20000));
    final result = sa.run(
      initialRoutes: [
        [5, 4, 3, 2, 1, 0],
      ],
      cost: sortednessCost,
    );

    expect(result.cost, 0.0);
    expect(result.routes.single, [0, 1, 2, 3, 4, 5]);
  });

  test('same seed gives the same result', () {
    const config = AnnealingConfig(iterations: 3000, seed: 7);
    final a = SimulatedAnnealing(config).run(
      initialRoutes: [
        [3, 1, 0, 2],
        [4],
      ],
      cost: sortednessCost,
    );
    final b = SimulatedAnnealing(config).run(
      initialRoutes: [
        [3, 1, 0, 2],
        [4],
      ],
      cost: sortednessCost,
    );

    expect(a.routes, b.routes);
    expect(a.cost, b.cost);
    expect(a.acceptedMoves, b.acceptedMoves);
  });

  test('single stop: every move is a no-op, so none is counted as accepted', () {
    final result = SimulatedAnnealing(const AnnealingConfig(iterations: 100)).run(
      initialRoutes: [
        [0],
      ],
      cost: sortednessCost,
    );
    expect(result.acceptedMoves, 0);
    expect(result.routes, [
      [0],
    ]);
  });

  test('no stops at all returns the initial routes unchanged', () {
    final result = SimulatedAnnealing(const AnnealingConfig(iterations: 100)).run(
      initialRoutes: [[], []],
      cost: sortednessCost,
    );
    expect(result.routes, [[], []]);
    expect(result.acceptedMoves, 0);
  });

  test('swap fixes full vehicles that a single relocation cannot', () {
    // Muatan 60+40 dan 50+50 per kendaraan 100 hanya tercapai dengan menukar.
    const load = [60, 50, 50, 40];
    double overloadCost(List<List<int>> routes) => routes.fold(0.0, (sum, r) {
      final total = r.fold(0, (s, stop) => s + load[stop]);
      return sum + (total > 100 ? 1000.0 * (total - 100) : 0.0);
    });
    AnnealingResult solve(double swapProbability) => SimulatedAnnealing(
      AnnealingConfig(
        // Suhu rendah: solusi lebih buruk praktis selalu ditolak.
        startTemperature: 1,
        iterations: 2000,
        swapProbability: swapProbability,
      ),
    ).run(
      initialRoutes: [
        [0, 1],
        [2, 3],
      ],
      cost: overloadCost,
    );

    expect(solve(0).cost, greaterThan(0));
    expect(solve(0.5).cost, 0);
  });

  test('swap keeps every stop and the size of each route', () {
    final result =
        SimulatedAnnealing(
          const AnnealingConfig(iterations: 500, swapProbability: 1),
        ).run(
          initialRoutes: [
            [5, 4, 3],
            [2],
            [],
            [1, 0],
          ],
          cost: sortednessCost,
        );

    expect(result.cost, 0);
    expect(result.routes.map((r) => r.length), [3, 1, 0, 2]);
    expect(result.routes.expand((r) => r).toList()..sort(), [0, 1, 2, 3, 4, 5]);
  });

  test('invalid config is rejected', () {
    for (final p in [-0.1, 1.1, double.nan]) {
      expect(
        () => SimulatedAnnealing(
          AnnealingConfig(swapProbability: p),
        ).run(initialRoutes: [[0, 1]], cost: sortednessCost),
        throwsArgumentError,
      );
    }

    final sa = SimulatedAnnealing(const AnnealingConfig(iterations: 0));
    expect(
      () => sa.run(initialRoutes: [[0, 1]], cost: sortednessCost),
      throwsArgumentError,
    );

    final inverted = SimulatedAnnealing(
      const AnnealingConfig(startTemperature: 0.05, endTemperature: 50.0),
    );
    expect(
      () => inverted.run(initialRoutes: [[0, 1]], cost: sortednessCost),
      throwsArgumentError,
    );

    final zero = SimulatedAnnealing(
      const AnnealingConfig(startTemperature: 0.0, endTemperature: 0.0),
    );
    expect(
      () => zero.run(initialRoutes: [[0, 1]], cost: sortednessCost),
      throwsArgumentError,
    );
  });

  test('never returns a route worse than the initial one', () {
    final initial = [
      [2, 0, 1],
    ];
    final initialCost = sortednessCost(initial);
    final result = SimulatedAnnealing(const AnnealingConfig(iterations: 500)).run(
      initialRoutes: initial,
      cost: sortednessCost,
    );
    expect(result.cost, lessThanOrEqualTo(initialCost));
  });
}
