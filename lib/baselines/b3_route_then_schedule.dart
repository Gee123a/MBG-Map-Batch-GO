import 'package:mbg_map_batch_go/data/data.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';

import 'b1_greedy.dart';
import 'b2_sa_distance.dart';
import 'baseline_result.dart';

/// Baseline B3: rute dulu, jadwal kemudian, dua tahap terpisah.
///
/// Tahap 1 (rute): SA hanya memakai biaya jarak, tanpa jadwal dan tanpa risiko
/// porsi. Jadwal tidak ikut dioptimasi.
/// Tahap 2 (jadwal): setelah rute tetap, jadwal masak mundur dan biaya akhir
/// dihitung dengan [B1GreedyBaseline.evaluateRoutes].
///
/// Catatan: tahap 1 saat ini sama persis dengan B2 (memanggil
/// [B2SaDistanceBaseline.solve]). Hasil rute B2 dan B3 karena itu identik,
/// hanya nama metodenya yang berbeda. Perbedaan yang dimaksud di rencana tim
/// belum didefinisikan.
class B3RouteThenScheduleBaseline {
  const B3RouteThenScheduleBaseline._();

  static const String methodLabel = 'B3 Rute lalu Jadwal';

  static OptimizationResult solve({
    required MbgDataset dataset,
    required ScenarioConfig config,
    AnnealingConfig annealingConfig = const AnnealingConfig(),
    CookingTimes times = const CookingTimes(),
  }) {
    // Tahap 1: rute saja.
    final routing = B2SaDistanceBaseline.solve(
      dataset: dataset,
      config: config,
      annealingConfig: annealingConfig,
      times: times,
    );

    // Tahap 2: jadwal dihitung dari rute tetap.
    final scheduled = B1GreedyBaseline.evaluateRoutes(
      methodName: methodLabel,
      routes: routing.routes,
      dataset: dataset,
      config: config,
      times: times,
    );
    return scheduled;
  }
}
