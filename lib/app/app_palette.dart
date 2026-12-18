import 'package:flutter/material.dart';

/// Token warna dari docs/DESIGN.md §2 (disetujui 18 Dec 2026).
///
/// Latar tint untuk pil status tidak ada di DESIGN §2. Nilainya dipilih di sini
/// dan teks di atasnya tetap `text`, jadi kontrasnya tetap aman.
class AppPalette {
  const AppPalette._();

  static const surface = Color(0xFFF8FAFC);
  static const card = Color(0xFFFFFFFF);
  static const primary = Color(0xFF166534);
  static const text = Color(0xFF0F172A);
  static const textMuted = Color(0xFF64748B);
  static const border = Color(0xFFE2E8F0);
  static const safe = Color(0xFF15803D);
  static const warn = Color(0xFFD97706);
  static const danger = Color(0xFFDC2626);
  static const highlight = Color(0xFFECFDF5);

  static const safeTint = Color(0xFFDCFCE7);
  static const warnTint = Color(0xFFFEF3C7);
  static const dangerTint = Color(0xFFFEE2E2);

  /// Palet kendaraan (urutan tetap, DESIGN §2): dipakai untuk label K1..Kn.
  /// K2 dan K4 sudah disesuaikan agar lolos kontras 4.5:1 dengan teks putih.
  static const vehicles = [
    Color(0xFF2563EB),
    Color(0xFFC2410C),
    Color(0xFF7C3AED),
    Color(0xFF0F766E),
    Color(0xFFDB2777),
  ];

  static Color vehicleColor(int index) => vehicles[index % vehicles.length];
}

/// Gaya angka dengan tabular figures, supaya kolom jam dan porsi rata.
TextStyle figureStyle(TextStyle base) =>
    base.copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
