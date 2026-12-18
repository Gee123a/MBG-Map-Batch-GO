import 'package:flutter/material.dart';

import 'map_config.dart';
import 'map_route.dart';

/// Compact bottom-left legend card for [MbgMapView] per DESIGN.md §2–§6.
class MapLegendCard extends StatelessWidget {
  const MapLegendCard({
    super.key,
    required this.routes,
    this.isSynthetic = false,
  });

  final List<MapVehicleRoute> routes;
  final bool isSynthetic;

  @override
  Widget build(BuildContext context) {
    final activeRoutes = <(int index, MapVehicleRoute route)>[
      for (var i = 0; i < routes.length; i++)
        if (routes[i].stops.isNotEmpty) (i, routes[i]),
    ];
    final hasOsrmRoad = activeRoutes.isNotEmpty &&
        activeRoutes.every(
          (e) => e.$2.pathPoints != null && e.$2.pathPoints!.length >= 2,
        );

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 210),
      child: Container(
        key: const ValueKey('map_legend_card'),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: MapConfig.cardColor,
          borderRadius: BorderRadius.circular(MapConfig.cardRadius),
          border: Border.all(color: MapConfig.borderColor, width: 1),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _LegendRow(
              leading: Container(
                width: 14,
                height: 14,
                decoration: const BoxDecoration(
                  color: MapConfig.depotMarkerColor,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.restaurant,
                  color: Colors.white,
                  size: 9,
                ),
              ),
              label: 'Depot SPPG',
            ),
            const SizedBox(height: 4),
            _LegendRow(
              leading: Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: MapConfig.colorForRoute(0),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Text(
                  '1',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              label: 'Sekolah (urut)',
            ),
            if (activeRoutes.isNotEmpty) ...[
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  for (final entry in activeRoutes)
                    _VehicleLegendChip(
                      label: entry.$2.vehicleLabel,
                      color:
                          entry.$2.color ?? MapConfig.colorForRoute(entry.$1),
                    ),
                ],
              ),
            ],
            if (isSynthetic) ...[
              const SizedBox(height: 6),
              const Text(
                MapConfig.syntheticDataLabel,
                style: TextStyle(
                  color: MapConfig.textColor,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            const SizedBox(height: 6),
            Text(
              hasOsrmRoad
                  ? MapConfig.osrmRoadDisclaimer
                  : MapConfig.straightLineDisclaimer,
              style: const TextStyle(
                color: MapConfig.textMutedColor,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LegendRow extends StatelessWidget {
  const _LegendRow({
    required this.leading,
    required this.label,
  });

  final Widget leading;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        leading,
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            label,
            style: const TextStyle(
              color: MapConfig.textColor,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
}

class _VehicleLegendChip extends StatelessWidget {
  const _VehicleLegendChip({
    required this.label,
    required this.color,
  });

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 3,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            color: MapConfig.textColor,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
