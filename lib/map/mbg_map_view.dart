import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:http/http.dart' as http;
import 'package:http/retry.dart';
import 'package:latlong2/latlong.dart';
import 'package:mbg_map_batch_go/data/school.dart';

import 'map_config.dart';
import 'map_legend.dart';
import 'map_route.dart';

/// Reusable OpenStreetMap widget for the MBG Peta screen.
///
/// Renders OSM tiles with required attribution, an optional SPPG [depot]
/// marker, [schools] markers, and colored [routes] polylines with numbered
/// stop-sequence badges.
class MbgMapView extends StatelessWidget {
  const MbgMapView({
    super.key,
    this.depot,
    this.schools = const [],
    this.routes = const [],
    this.initialCenter,
    this.initialZoom = MapConfig.defaultZoom,
    this.mapController,
    this.tileProvider,
    this.onSchoolTap,
    this.showLegend = true,
    this.isSynthetic = false,
    this.extraLayers = const [],
  });

  /// SPPG kitchen depot location. When provided, rendered with a distinct
  /// depot marker and used as the origin of each vehicle route polyline.
  final School? depot;

  /// Schools to display on the map.
  final List<School> schools;

  /// Ordered vehicle routes to render as colored polylines and numbered badges.
  final List<MapVehicleRoute> routes;

  /// Initial map center. Defaults to [depot] coordinates if provided,
  /// otherwise [MapConfig.defaultCenter].
  final LatLng? initialCenter;

  final double initialZoom;
  final MapController? mapController;

  /// Optional [TileProvider] override (useful in widget tests).
  final TileProvider? tileProvider;

  /// Optional callback invoked when a school marker is tapped.
  final ValueChanged<School>? onSchoolTap;

  /// Whether to show the bottom-left legend card (DESIGN.md §4).
  final bool showLegend;

  /// Whether the displayed scenario uses synthetic school data (DESIGN.md §5).
  final bool isSynthetic;

  // Workspace mengganti widget peta begitu hitungan selesai. Kalau unduhan peta
  // lama dibatalkan, peta baru ikut menerima gambar transparan dari cache
  // memori dan tampil abu-abu tanpa error. Jadi client dipakai bersama dan
  // unduhan dibiarkan selesai.
  static final http.Client _tileClient = RetryClient(http.Client());

  /// Optional extra map layers rendered above the route/marker layers.
  final List<Widget> extraLayers;

  bool get _hasSyntheticData =>
      isSynthetic ||
      schools.any((s) => s.isSynthetic) ||
      routes.any((r) => r.stops.any((s) => s.isSynthetic));

  LatLng get _effectiveCenter {
    if (initialCenter != null) return initialCenter!;
    if (depot != null) return LatLng(depot!.lat, depot!.lng);
    return MapConfig.defaultCenter;
  }

  List<Polyline> _buildPolylines() {
    final polylines = <Polyline>[];
    for (var i = 0; i < routes.length; i++) {
      final route = routes[i];
      if (route.stops.isEmpty) continue;

      final validStops = depot == null
          ? route.stops
          : route.stops.where((s) => s.id != depot!.id).toList();
      if (validStops.isEmpty) continue;

      final customPath = route.pathPoints;
      final points = (customPath != null && customPath.length >= 2)
          ? customPath
          : <LatLng>[
              if (depot != null) LatLng(depot!.lat, depot!.lng),
              ...validStops.map((s) => LatLng(s.lat, s.lng)),
            ];
      if (points.length < 2) continue;

      polylines.add(
        Polyline(
          points: points,
          color: route.color ?? MapConfig.colorForRoute(i),
          strokeWidth: 4.0,
        ),
      );
    }
    return polylines;
  }

  List<Marker> _buildMarkers() {
    final markers = <Marker>[];

    if (depot != null) {
      markers.add(
        Marker(
          key: const ValueKey('marker_depot'),
          point: LatLng(depot!.lat, depot!.lng),
          width: 40,
          height: 40,
          child: Tooltip(
            message: depot!.name,
            child: const _DepotBadge(),
          ),
        ),
      );
    }

    // Index route stop order & color by school ID so each school renders once.
    final stopBySchoolId = <String, _RouteStopMeta>{};
    final orderedSchools = <String, School>{};

    for (final school in schools) {
      if (depot != null && school.id == depot!.id) continue;
      orderedSchools[school.id] = school;
    }

    for (var rIdx = 0; rIdx < routes.length; rIdx++) {
      final route = routes[rIdx];
      final color = route.color ?? MapConfig.colorForRoute(rIdx);
      var seq = 0;
      for (final stop in route.stops) {
        if (depot != null && stop.id == depot!.id) continue;
        seq++;
        assert(
          !stopBySchoolId.containsKey(stop.id),
          'School ${stop.id} appears in multiple routes.',
        );
        orderedSchools.putIfAbsent(stop.id, () => stop);
        stopBySchoolId[stop.id] = _RouteStopMeta(
          sequenceNumber: seq,
          color: color,
          vehicleLabel: route.vehicleLabel,
        );
      }
    }

    for (final school in orderedSchools.values) {
      final stopMeta = stopBySchoolId[school.id];
      final tooltipMsg = stopMeta != null
          ? '${school.name} (${stopMeta.vehicleLabel} #${stopMeta.sequenceNumber})'
          : school.name;

      markers.add(
        Marker(
          key: ValueKey('marker_school_${school.id}'),
          point: LatLng(school.lat, school.lng),
          width: 48,
          height: 48,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onSchoolTap != null ? () => onSchoolTap!(school) : null,
            child: Tooltip(
              message: tooltipMsg,
              child: Center(
                child: SizedBox(
                  width: 34,
                  height: 34,
                  child: stopMeta != null
                      ? _SequenceBadge(
                          number: stopMeta.sequenceNumber,
                          color: stopMeta.color,
                        )
                      : const _UnassignedSchoolBadge(),
                ),
              ),
            ),
          ),
        ),
      );
    }

    return markers;
  }

  @override
  Widget build(BuildContext context) {
    final polylines = _buildPolylines();
    final markers = _buildMarkers();

    return FlutterMap(
      mapController: mapController,
      options: MapOptions(
        initialCenter: _effectiveCenter,
        initialZoom: initialZoom,
        minZoom: MapConfig.minZoom,
        maxZoom: MapConfig.maxZoom,
      ),
      children: [
        TileLayer(
          urlTemplate: MapConfig.osmTileUrlTemplate,
          userAgentPackageName: MapConfig.userAgentPackageName,
          tileProvider: tileProvider ??
              NetworkTileProvider(
                httpClient: _tileClient,
                abortObsoleteRequests: false,
              ),
        ),
        if (polylines.isNotEmpty) PolylineLayer(polylines: polylines),
        if (markers.isNotEmpty) MarkerLayer(markers: markers),
        ...extraLayers,
        SimpleAttributionLayer(
          builder: (context) => const Text(MapConfig.osmAttributionText),
        ),
        if (showLegend)
          SafeArea(
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: MapLegendCard(
                  routes: routes,
                  isSynthetic: _hasSyntheticData,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _RouteStopMeta {
  const _RouteStopMeta({
    required this.sequenceNumber,
    required this.color,
    required this.vehicleLabel,
  });

  final int sequenceNumber;
  final Color color;
  final String vehicleLabel;
}

class _DepotBadge extends StatelessWidget {
  const _DepotBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: MapConfig.depotMarkerColor,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2.5),
      ),
      child: const Icon(
        Icons.restaurant,
        color: Colors.white,
        size: 20,
      ),
    );
  }
}

class _SequenceBadge extends StatelessWidget {
  const _SequenceBadge({
    required this.number,
    required this.color,
  });

  final int number;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
      ),
      alignment: Alignment.center,
      child: Text(
        '$number',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _UnassignedSchoolBadge extends StatelessWidget {
  const _UnassignedSchoolBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: MapConfig.unassignedSchoolColor,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: const Icon(
        Icons.school,
        color: Colors.white,
        size: 16,
      ),
    );
  }
}
