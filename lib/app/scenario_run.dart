import 'package:mbg_map_batch_go/baselines/baselines.dart';
import 'package:mbg_map_batch_go/data/data.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';

import 'input_selection.dart';

/// Seed tetap untuk data sintetis supaya hasil bisa diulang.
const int kSyntheticSeed = 42;

/// Nama hasil metode utama terpadu di tabel banding.
const String kIntegratedMethodLabel = 'Metode Utama Terpadu';

/// Hasil satu skenario: dataset, pilihan Input, metode utama, dan B1/B2/B3.
class ScenarioRun {
  const ScenarioRun({
    required this.dataset,
    required this.selection,
    required this.integrated,
    required this.comparisons,
  });

  final MbgDataset dataset;
  final InputSelection selection;

  /// Hasil metode utama terpadu (k-means + SA + biaya eksak).
  final OptimizationResult integrated;

  /// Hasil B1, B2, dan B3, dalam urutan itu.
  final List<OptimizationResult> comparisons;

  /// Hasil untuk metode yang dipilih di layar Input.
  OptimizationResult get selectedResult => switch (selection.method) {
        MethodChoice.integrated => integrated,
        MethodChoice.b1Greedy => comparisons[0],
        MethodChoice.b2SaDistance => comparisons[1],
        MethodChoice.b3RouteThenSchedule => comparisons[2],
      };

  /// True jika data yang dipakai hasil generator, bukan data nyata.
  bool get isSynthetic => selection.dataset.syntheticCount != null;

  /// Total porsi semua sekolah dalam dataset.
  int get totalPortions =>
      dataset.schools.fold(0, (sum, s) => sum + s.portionCount);

  /// Total kapasitas seluruh kendaraan (jumlah kendaraan x kapasitas).
  int get totalCapacity =>
      selection.config.vehicleCount * selection.config.vehicleCapacity;

  /// True jika total kapasitas tidak cukup untuk semua porsi.
  bool get isOverCapacity => totalCapacity < totalPortions;
}

/// Menjalankan metode utama dan B1/B2/B3 untuk satu pilihan Input.
class ScenarioRunner {
  const ScenarioRunner._();

  static Future<ScenarioRun> run(
    InputSelection selection, {
    AnnealingConfig annealingConfig = const AnnealingConfig(),
    CookingTimes times = const CookingTimes(),
  }) async {
    final dataset = await _loadDataset(selection.dataset);
    final integrated = _runIntegrated(
      dataset: dataset,
      config: selection.config,
      annealingConfig: annealingConfig,
      times: times,
    );
    final comparisons = <OptimizationResult>[
      B1GreedyBaseline.solve(
        dataset: dataset,
        config: selection.config,
        times: times,
      ),
      B2SaDistanceBaseline.solve(
        dataset: dataset,
        config: selection.config,
        annealingConfig: annealingConfig,
        times: times,
      ),
      B3RouteThenScheduleBaseline.solve(
        dataset: dataset,
        config: selection.config,
        annealingConfig: annealingConfig,
        times: times,
      ),
    ];
    return ScenarioRun(
      dataset: dataset,
      selection: selection,
      integrated: integrated,
      comparisons: comparisons,
    );
  }

  /// Metode utama: titik awal k-means, lalu SA dengan biaya eksak penuh
  /// (jadwal masak mundur, matriks waktu, risiko porsi, dan muatan).
  static OptimizationResult _runIntegrated({
    required MbgDataset dataset,
    required ScenarioConfig config,
    required AnnealingConfig annealingConfig,
    required CookingTimes times,
  }) {
    final schools = dataset.schools;
    final initialRoutes = _kmeansInitialRoutes(
      schools: schools,
      config: config,
      seed: annealingConfig.seed,
    );
    final sa = SimulatedAnnealing(annealingConfig).run(
      initialRoutes: initialRoutes,
      cost: buildRoutesCost(dataset: dataset, config: config, times: times),
    );
    return evaluateRouteIndices(
      routes: sa.routes,
      dataset: dataset,
      config: config,
      times: times,
      methodName: kIntegratedMethodLabel,
    );
  }

  static List<List<int>> _kmeansInitialRoutes({
    required List<School> schools,
    required ScenarioConfig config,
    required int seed,
  }) {
    if (schools.isEmpty) {
      return List.generate(config.vehicleCount, (_) => <int>[]);
    }
    final indexById = <String, int>{
      for (var i = 0; i < schools.length; i++) schools[i].id: i,
    };
    final clusters = KMeansClusterer.cluster(
      schools: schools,
      k: config.vehicleCount,
      seed: seed,
    );
    return List<List<int>>.generate(
      config.vehicleCount,
      (v) => v < clusters.length
          ? clusters[v].map((s) => indexById[s.id]!).toList()
          : <int>[],
    );
  }

  static Future<MbgDataset> _loadDataset(DatasetChoice choice) async {
    final count = choice.syntheticCount;
    if (count == null) {
      return MbgDataLoader.loadDataset();
    }
    final base = await MbgDataLoader.loadDataset();
    final schools = SyntheticSchoolGenerator.generate(
      count: count,
      depotLat: base.depot.lat,
      depotLng: base.depot.lng,
      seed: kSyntheticSeed,
    );
    return MbgDataset(
      depot: base.depot,
      schools: schools,
      matrix: TravelMatrix.fromHaversine(depot: base.depot, schools: schools),
    );
  }
}

/// Format menit dari tengah malam sebagai HH:mm. Nilai negatif (jadwal
/// mundur melewati tengah malam) ditandai "H-1" di depannya.
String formatMinuteOfDay(double? minutes) {
  if (minutes == null) return '-';
  final total = minutes.round();
  final dayOffset = total < 0 ? -1 : 0;
  final wrapped = ((total % 1440) + 1440) % 1440;
  final hh = (wrapped ~/ 60).toString().padLeft(2, '0');
  final mm = (wrapped % 60).toString().padLeft(2, '0');
  return dayOffset < 0 ? 'H-1 $hh:$mm' : '$hh:$mm';
}
