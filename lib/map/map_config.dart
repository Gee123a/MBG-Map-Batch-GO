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

  /// Default map center (Jemur Wonosari, Surabaya) used until depot/school
  /// coordinates are loaded from data.
  static const LatLng defaultCenter = LatLng(-7.3208, 112.7358);

  static const double defaultZoom = 13.0;
  static const double minZoom = 5.0;
  static const double maxZoom = 18.0;
}
