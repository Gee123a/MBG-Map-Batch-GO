import 'package:mbg_map_batch_go/data/data.dart';

/// Sumber sekolah yang dipilih di layar Input.
enum DatasetChoice {
  real6,
  userCustom,
  synthetic10,
  synthetic15,
  synthetic20;

  String get label => switch (this) {
    DatasetChoice.real6 => 'Nyata (6 sekolah SPPG Jemur Wonosari)',
    DatasetChoice.userCustom => 'Data pengguna (dapur & sekolah)',
    DatasetChoice.synthetic10 => 'Sintetis (10 sekolah)',
    DatasetChoice.synthetic15 => 'Sintetis (15 sekolah)',
    DatasetChoice.synthetic20 => 'Sintetis (20 sekolah)',
  };

  /// Jumlah sekolah untuk data sintetis, null untuk data nyata & pengguna.
  int? get syntheticCount => switch (this) {
    DatasetChoice.real6 => null,
    DatasetChoice.userCustom => null,
    DatasetChoice.synthetic10 => 10,
    DatasetChoice.synthetic15 => 15,
    DatasetChoice.synthetic20 => 20,
  };
}

/// Metode yang bisa dijalankan dan dibandingkan.
enum MethodChoice {
  integrated,
  b1Greedy,
  b2SaDistance,
  b3RouteThenSchedule;

  String get label => switch (this) {
    MethodChoice.integrated => 'Metode utama (terpadu)',
    MethodChoice.b1Greedy => 'B1 Greedy',
    MethodChoice.b2SaDistance => 'B2 SA Rute Saja',
    MethodChoice.b3RouteThenSchedule => 'B3 Rute lalu Jadwal',
  };
}

/// Hasil lengkap dari layar Input, siap dipakai layar lain.
class InputSelection {
  const InputSelection({
    required this.dataset,
    required this.config,
    required this.method,
  });

  final DatasetChoice dataset;
  final ScenarioConfig config;
  final MethodChoice method;
}

/// Aturan validasi isian angka di layar Input. Mengembalikan pesan error,
/// atau null jika valid.
/// Batas atas jumlah kendaraan. Sama dengan jumlah sekolah sintetis terbesar,
/// supaya B1 dan B2 tidak membuat ribuan rute kosong.
const int kMaxVehicles = 20;

class InputValidation {
  const InputValidation._();

  static String? vehicleCount(int? value) {
    if (value == null || value < 1) return 'Minimal 1 kendaraan';
    if (value > kMaxVehicles) return 'Maksimal $kMaxVehicles kendaraan';
    return null;
  }

  static String? vehicleCapacity(int? value) {
    if (value == null || value < 1) return 'Kapasitas harus lebih dari 0';
    return null;
  }
}
