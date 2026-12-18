import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import 'map_config.dart';

/// Reusable OpenStreetMap widget for the MBG Peta screen.
///
/// Renders OSM tiles with required attribution and accepts additional
/// [extraLayers] (such as school markers and colored vehicle polylines)
/// once route and coordinate data are available.
class MbgMapView extends StatelessWidget {
  const MbgMapView({
    super.key,
    this.initialCenter = MapConfig.defaultCenter,
    this.initialZoom = MapConfig.defaultZoom,
    this.mapController,
    this.extraLayers = const [],
  });

  final LatLng initialCenter;
  final double initialZoom;
  final MapController? mapController;
  final List<Widget> extraLayers;

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      mapController: mapController,
      options: MapOptions(
        initialCenter: initialCenter,
        initialZoom: initialZoom,
        minZoom: MapConfig.minZoom,
        maxZoom: MapConfig.maxZoom,
      ),
      children: [
        TileLayer(
          urlTemplate: MapConfig.osmTileUrlTemplate,
          userAgentPackageName: MapConfig.userAgentPackageName,
        ),
        ...extraLayers,
        RichAttributionWidget(
          attributions: [
            TextSourceAttribution(
              MapConfig.osmAttributionText,
            ),
          ],
        ),
      ],
    );
  }
}
