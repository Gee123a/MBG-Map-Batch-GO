import 'package:mbg_map_batch_go/baselines/baselines.dart';
import 'package:mbg_map_batch_go/data/data.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';

import 'input_selection.dart';

/// Seed tetap untuk data sintetis supaya hasil bisa diulang.
const int kSyntheticSeed = 42;

/// Hasil satu skenario: dataset yang dipakai, pilihan Input, dan hasil ketiga
/// baseline dengan biaya yang sama.
class ScenarioRun {
  const ScenarioRun({
    required this.dataset,
    required this.selection,
    required this.comparisons,
  });

  final MbgDataset dataset;
  final InputSelection selection;

  /// Hasil B1, B2, dan B3, dalam urutan itu.
  final List<OptimizationResult> comparisons;

  /// Hasil untuk metode yang dipilih. Null jika metode belum tersedia.
  OptimizationResult? get selectedResult {
    final method = selection.method;
    final index = switch (method) {
      MethodChoice.b1Greedy => 0,
      MethodChoice.b2SaDistance => 1,
      MethodChoice.b3RouteThenSchedule => 2,
      MethodChoice.integrated => -1,
    };
    return index < 0 ? null : comparisons[index];
  }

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

/// Menjalankan B1, B2, dan B3 untuk satu pilihan Input.
class ScenarioRunner {
  const ScenarioRunner._();

  static Future<ScenarioRun> run(
    InputSelection selection, {
    AnnealingConfig annealingConfig = const AnnealingConfig(),
    CookingTimes times = const CookingTimes(),
  }) async {
    final dataset = await _loadDataset(selection.dataset);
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
      comparisons: comparisons,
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
