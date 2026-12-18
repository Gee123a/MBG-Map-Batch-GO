import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

/// Configuration constants and DESIGN.md tokens for the MBG OpenStreetMap view.
class MapConfig {
  MapConfig._();

  /// OpenStreetMap standard tile server URL template.
  static const String osmTileUrlTemplate =
      'https://tile.openstreetmap.org/{z}/{x}/{y}.png';

  /// Application package ID sent in the User-Agent header for OSM tile requests.
  // TODO: confirm final applicationId / userAgentPackageName with coordinator.
  static const String userAgentPackageName = 'com.team6.mbg_map_batch_go';

  /// Required OpenStreetMap attribution text.
  static const String osmAttributionText = '© OpenStreetMap contributors';

  /// Straight-line disclaimer required by DESIGN.md §6 until road routing is added.
  static const String straightLineDisclaimer =
      'Garis lurus antar titik, bukan rute jalan';

  /// Honest label shown when Live OSRM road geometry is displayed.
  static const String osrmRoadDisclaimer =
      'Garis jalan via OSRM (jarak pakai matriks)';

  /// Synthetic data label required by DESIGN.md §5.
  static const String syntheticDataLabel = 'Data sintetis';

  /// Default map center (SPPG Jemur Wonosari, Surabaya) used until depot/school
  /// coordinates are loaded from data.
  static const LatLng defaultCenter = LatLng(-7.3335, 112.7355);

  static const double defaultZoom = 14.0;
  static const double minZoom = 5.0;
  static const double maxZoom = 18.0;

  /// DESIGN.md §2 tokens used by map markers and legend card.
  static const Color primaryColor = Color(0xFF166534);
  static const Color cardColor = Color(0xFFFFFFFF);
  static const Color textColor = Color(0xFF0F172A);
  static const Color textMutedColor = Color(0xFF64748B);
  static const Color borderColor = Color(0xFFE2E8F0);
  static const double cardRadius = 12.0;

  /// Fixed vehicle palette per DESIGN.md §2:
  /// Blue, Orange (AA), Purple, Teal (AA), Magenta.
  static const List<Color> routePalette = [
    Color(0xFF2563EB), // Biru
    Color(0xFFC2410C), // Oranye
    Color(0xFF7C3AED), // Ungu
    Color(0xFF0F766E), // Teal
    Color(0xFFDB2777), // Magenta
  ];

  /// Color used for the SPPG depot marker (distinct from vehicle palette).
  static const Color depotMarkerColor = primaryColor;

  /// Color used for school markers that are not yet assigned to a route.
  static const Color unassignedSchoolColor = textMutedColor;

  /// Returns a deterministic color for [routeIndex] from [routePalette].
  static Color colorForRoute(int routeIndex) {
    return routePalette[routeIndex % routePalette.length];
  }
}
