import 'dart:math' as math;

/// Biaya satu solusi: daftar rute, tiap rute berisi indeks pemberhentian
/// dalam urutan kunjungan. Dipasang dari luar (mis. `MbgCostFunction`).
typedef RoutesCost = double Function(List<List<int>> routes);

/// Parameter Simulated Annealing: suhu 500.0 turun ke 0.05 dalam 20000 iterasi.
///
/// Proposal memulai dari suhu 50.0 dan menyebut parameter ini akan di-tuning.
/// Hasil tuning memilih 500.0.
class AnnealingConfig {
  const AnnealingConfig({
    this.startTemperature = 500.0,
    this.endTemperature = 0.05,
    this.iterations = 20000,
    this.seed = 42,
    this.swapProbability = 0.5,
  });

  final double startTemperature;
  final double endTemperature;
  final int iterations;

  /// Seed tetap supaya hasil bisa diulang.
  final int seed;

  /// Peluang (0..1) memakai gerakan tukar dua pemberhentian. Sisanya memakai
  /// gerakan pindah satu pemberhentian.
  final double swapProbability;
}

class AnnealingResult {
  const AnnealingResult({
    required this.routes,
    required this.cost,
    required this.acceptedMoves,
    required this.iterations,
  });

  /// Rute terbaik yang ditemukan selama pencarian.
  final List<List<int>> routes;
  final double cost;
  final int acceptedMoves;
  final int iterations;
}

/// Simulated Annealing untuk penempatan pemberhentian ke rute.
///
/// Gerakan tetangga, dipilih acak tiap iterasi:
/// - pindah: satu pemberhentian ke posisi acak di rute mana pun;
/// - tukar: dua pemberhentian bertukar tempat, di rute yang sama atau berbeda.
///
/// Tukar diperlukan saat muatan hampir penuh: memindahkan satu sekolah saja
/// membuat kendaraan tujuan kelebihan muatan. Jumlah rute tetap sama.
class SimulatedAnnealing {
  SimulatedAnnealing([this.config = const AnnealingConfig()]);

  final AnnealingConfig config;

  /// Suhu pada iterasi [i] (0-based), turun geometris dari start ke end.
  double temperatureAt(int i) {
    final n = config.iterations;
    if (n <= 1) return config.endTemperature;
    final ratio = config.endTemperature / config.startTemperature;
    return config.startTemperature * math.pow(ratio, i / (n - 1));
  }

  AnnealingResult run({
    required List<List<int>> initialRoutes,
    required RoutesCost cost,
  }) {
    _validate();
    final rng = math.Random(config.seed);
    var current = _copy(initialRoutes);
    var currentCost = cost(current);
    var best = _copy(current);
    var bestCost = currentCost;
    var accepted = 0;

    for (var i = 0; i < config.iterations; i++) {
      final candidate = _neighbour(current, rng);
      if (candidate == null) break;
      if (identical(candidate, current)) continue;

      final candidateCost = cost(candidate);
      final delta = candidateCost - currentCost;
      final t = temperatureAt(i);
      if (delta <= 0 || rng.nextDouble() < math.exp(-delta / t)) {
        current = candidate;
        currentCost = candidateCost;
        accepted++;
        if (currentCost < bestCost) {
          bestCost = currentCost;
          best = _copy(current);
        }
      }
    }

    return AnnealingResult(
      routes: best,
      cost: bestCost,
      acceptedMoves: accepted,
      iterations: config.iterations,
    );
  }

  void _validate() {
    final c = config;
    if (c.iterations < 1) {
      throw ArgumentError.value(c.iterations, 'iterations', 'harus >= 1');
    }
    if (c.startTemperature <= 0 || c.endTemperature <= 0) {
      throw ArgumentError('suhu harus lebih besar dari 0');
    }
    if (c.endTemperature > c.startTemperature) {
      throw ArgumentError('suhu akhir tidak boleh lebih besar dari suhu awal');
    }
    if (!(c.swapProbability >= 0 && c.swapProbability <= 1)) {
      throw ArgumentError.value(
        c.swapProbability,
        'swapProbability',
        'harus di antara 0 dan 1',
      );
    }
  }

  /// Salinan baru setelah satu gerakan. Mengembalikan [routes] yang sama
  /// (identitas sama) jika gerakan tidak mengubah apa pun, dan null jika tidak
  /// ada pemberhentian sama sekali.
  List<List<int>>? _neighbour(List<List<int>> routes, math.Random rng) {
    final p = config.swapProbability;
    return p > 0 && rng.nextDouble() < p
        ? _swap(routes, rng)
        : _relocate(routes, rng);
  }

  /// Menukar dua pemberhentian yang dipilih merata dari semua rute.
  List<List<int>>? _swap(List<List<int>> routes, math.Random rng) {
    final places = [
      for (var r = 0; r < routes.length; r++)
        for (var i = 0; i < routes[r].length; i++) (route: r, pos: i),
    ];
    if (places.isEmpty) return null;

    final a = places[rng.nextInt(places.length)];
    final b = places[rng.nextInt(places.length)];
    if (a == b) return routes;

    final next = _copy(routes);
    next[a.route][a.pos] = routes[b.route][b.pos];
    next[b.route][b.pos] = routes[a.route][a.pos];
    return next;
  }

  /// Memindahkan satu pemberhentian ke posisi acak.
  List<List<int>>? _relocate(List<List<int>> routes, math.Random rng) {
    final nonEmpty = [
      for (var r = 0; r < routes.length; r++)
        if (routes[r].isNotEmpty) r,
    ];
    if (nonEmpty.isEmpty) return null;

    final fromRoute = nonEmpty[rng.nextInt(nonEmpty.length)];
    final fromPos = rng.nextInt(routes[fromRoute].length);
    final toRoute = rng.nextInt(routes.length);
    // Posisi tujuan dihitung setelah pemberhentian dilepas dari rute asal.
    final sameRouteLen =
        fromRoute == toRoute ? routes[toRoute].length - 1 : routes[toRoute].length;
    final toPos = rng.nextInt(sameRouteLen + 1);

    if (fromRoute == toRoute && fromPos == toPos) return routes;

    final next = _copy(routes);
    final stop = next[fromRoute].removeAt(fromPos);
    next[toRoute].insert(toPos, stop);
    return next;
  }

  static List<List<int>> _copy(List<List<int>> routes) =>
      [for (final r in routes) List<int>.of(r)];
}
