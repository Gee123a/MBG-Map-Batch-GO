import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

/// Configuration constants for the MBG OpenStreetMap view.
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

  /// Default map center (SPPG Jemur Wonosari, Surabaya) used until depot/school
  /// coordinates are loaded from data.
  static const LatLng defaultCenter = LatLng(-7.3335, 112.7355);

  static const double defaultZoom = 14.0;
  static const double minZoom = 5.0;
  static const double maxZoom = 18.0;

  /// Distinct colors for vehicle routes (polylines and stop sequence badges).
  static const List<Color> routePalette = [
    Color(0xFF1565C0), // Blue
    Color(0xFF2E7D32), // Green
    Color(0xFF6A1B9A), // Purple
    Color(0xFF00838F), // Teal
    Color(0xFFC62828), // Red
    Color(0xFFEF6C00), // Orange
  ];

  /// Color used for the SPPG depot marker.
  static const Color depotMarkerColor = Color(0xFFD84315);

  /// Color used for school markers that are not yet assigned to a route.
  static const Color unassignedSchoolColor = Color(0xFF546E7A);

  /// Returns a deterministic color for [routeIndex] from [routePalette].
  static Color colorForRoute(int routeIndex) {
    return routePalette[routeIndex % routePalette.length];
  }
}
