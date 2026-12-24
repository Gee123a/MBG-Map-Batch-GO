import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'data_loader.dart';
import 'geo_utils.dart';
import 'school.dart';
import 'travel_matrix.dart';

/// Jumlah sekolah terbanyak. Sama dengan skala terbesar yang diuji.
const int kMaxUserSchools = 20;

/// Jarak lurus terjauh dari dapur ke sekolah. Batas longgar untuk menangkap
/// koordinat yang salah ketik, bukan aturan operasional.
const double kMaxSchoolDistanceKm = 50;

/// Batas isian form, sesuai docs/SCHOOL_FORM_SPEC.md.
const int kMaxNameLength = 80;
const int kMaxSchoolPortions = 5000;
const int kEarliestServeTimeMin = 5 * 60;
const int kLatestServeTimeMin = 20 * 60;

/// Aturan validasi isian form dapur dan sekolah. Mengembalikan pesan error,
/// atau null jika valid.
class UserDatasetValidation {
  const UserDatasetValidation._();

  static String? name(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Nama wajib diisi';
    if (text.length > kMaxNameLength) {
      return 'Nama maksimal $kMaxNameLength karakter';
    }
    return null;
  }

  static String? lat(double? value) =>
      _inRange(value, 90) ? null : 'Latitude harus antara -90 dan 90';

  static String? lng(double? value) =>
      _inRange(value, 180) ? null : 'Longitude harus antara -180 dan 180';

  static String? portionCount(int? value) {
    if (value == null || value < 1) return 'Porsi harus lebih dari 0';
    if (value > kMaxSchoolPortions) return 'Porsi maksimal $kMaxSchoolPortions';
    return null;
  }

  static String? serveTimeMin(int? value) =>
      value == null ||
          value < kEarliestServeTimeMin ||
          value > kLatestServeTimeMin
      ? 'Jam makan harus antara 05:00 dan 20:00'
      : null;

  /// Pesan error pertama dari seluruh data, atau null jika siap dihitung.
  static String? dataset(School depot, List<School> schools) {
    final depotError = name(depot.name) ?? lat(depot.lat) ?? lng(depot.lng);
    if (depotError != null) return 'Dapur: $depotError';
    if (depot.id != kDepotId) return 'Dapur: id harus "$kDepotId"';
    if (schools.isEmpty) return 'Tambahkan minimal 1 sekolah';
    if (schools.length > kMaxUserSchools) {
      return 'Maksimal $kMaxUserSchools sekolah';
    }

    final ids = {depot.id};
    for (final s in schools) {
      final error =
          name(s.name) ??
          lat(s.lat) ??
          lng(s.lng) ??
          portionCount(s.portionCount) ??
          serveTimeMin(s.serveTimeMin);
      if (error != null) return '${s.name}: $error';
      if (!ids.add(s.id)) return '${s.name}: id "${s.id}" dipakai dua kali';
      if (s.lat == depot.lat && s.lng == depot.lng) {
        return '${s.name}: koordinatnya sama dengan dapur';
      }
      final km = haversineKm(depot.lat, depot.lng, s.lat, s.lng);
      if (km > kMaxSchoolDistanceKm) {
        return '${s.name}: ${km.round()} km dari dapur, periksa koordinatnya';
      }
    }
    return null;
  }

  static bool _inRange(double? value, double limit) =>
      value != null && value >= -limit && value <= limit;
}

/// Dapur dan daftar sekolah yang diisi pengguna.
class UserDataset {
  UserDataset({required this.depot, required List<School> schools})
    : schools = List.unmodifiable(schools) {
    final error = UserDatasetValidation.dataset(depot, schools);
    if (error != null) throw FormatException(error);
  }

  factory UserDataset.fromJson(Map<String, dynamic> json) => UserDataset(
    depot: School.fromJson(json['depot'] as Map<String, dynamic>),
    schools: [
      for (final s in json['schools'] as List<dynamic>)
        School.fromJson(s as Map<String, dynamic>),
    ],
  );

  final School depot;
  final List<School> schools;

  Map<String, dynamic> toJson() => {
    'depot': depot.toJson(),
    'schools': [for (final s in schools) s.toJson()],
  };

  /// Dataset siap hitung. Waktu tempuhnya perkiraan dari jarak garis lurus,
  /// bukan dari OpenRouteService, dan harus diberi keterangan di layar.
  MbgDataset toMbgDataset() => MbgDataset(
    depot: depot,
    schools: schools,
    matrix: TravelMatrix.fromHaversine(depot: depot, schools: schools),
  );

  /// Id sekolah baru yang belum dipakai di [schools].
  static String nextSchoolId(Iterable<School> schools) {
    final used = {for (final s in schools) s.id};
    var n = 1;
    while (used.contains('user_school_$n')) {
      n++;
    }
    return 'user_school_$n';
  }
}

/// Menyimpan [UserDataset] di perangkat.
class UserDatasetStore {
  const UserDatasetStore._();

  static const String storageKey = 'user_dataset';

  /// Data tersimpan, atau null jika belum ada atau isinya rusak.
  static Future<UserDataset?> load() async {
    final raw = (await SharedPreferences.getInstance()).getString(storageKey);
    if (raw == null) return null;
    try {
      return UserDataset.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } on FormatException {
      return null;
    } on TypeError {
      return null;
    }
  }

  static Future<void> save(UserDataset dataset) async {
    final prefs = await SharedPreferences.getInstance();
    if (!await prefs.setString(storageKey, jsonEncode(dataset.toJson()))) {
      throw StateError('Data sekolah gagal disimpan');
    }
  }

  static Future<void> clear() async {
    await (await SharedPreferences.getInstance()).remove(storageKey);
  }
}
