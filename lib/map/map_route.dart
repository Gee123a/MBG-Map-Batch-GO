import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:mbg_map_batch_go/data/school.dart';

/// Represents a single vehicle's ordered delivery route for map rendering.
class MapVehicleRoute {
  const MapVehicleRoute({
    required this.vehicleLabel,
    required this.stops,
    this.color,
    this.pathPoints,
  });

  /// Display label for the vehicle (e.g. `'K1'`, `'Kendaraan 1'`).
  final String vehicleLabel;

  /// Ordered list of schools visited by this vehicle (excluding the depot).
  final List<School> stops;

  /// Optional custom color for this route's polyline and stop badges.
  /// When `null`, [MbgMapView] assigns a color from [MapConfig.routePalette].
  final Color? color;

  /// Optional road-following polyline coordinates (e.g. from OSRM).
  /// When `null`, [MbgMapView] falls back to straight lines between stops.
  final List<LatLng>? pathPoints;

  MapVehicleRoute copyWith({
    String? vehicleLabel,
    List<School>? stops,
    Color? color,
    List<LatLng>? pathPoints,
  }) {
    return MapVehicleRoute(
      vehicleLabel: vehicleLabel ?? this.vehicleLabel,
      stops: stops ?? this.stops,
      color: color ?? this.color,
      pathPoints: pathPoints ?? this.pathPoints,
    );
  }
}
