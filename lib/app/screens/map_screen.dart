import 'package:flutter/material.dart';
import 'package:mbg_map_batch_go/map/map.dart';

import '../app_palette.dart';
import '../scenario_run.dart';

/// Layar Peta: rute per kendaraan untuk metode yang dipilih, di atas OSM.
///
/// Garis jalan diambil dari OSRM (lewat `lib/map/`) hanya untuk tampilan.
/// Jarak dan waktu di tabel memakai matriks, dan tetap jadi dasar optimasi.
/// Bila OSRM gagal, garis otomatis kembali lurus antar titik.
class MapScreen extends StatefulWidget {
  const MapScreen({super.key, this.run});

  /// Hasil skenario dari layar Input. Null jika belum ada yang dijalankan.
  final Future<ScenarioRun>? run;

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final _osrm = OsrmRouteService();

  /// Skenario yang rutenya sudah diminta ke OSRM. Dipakai agar tidak meminta
  /// ulang setiap kali layar dibangun ulang.
  ScenarioRun? _resolvedFor;
  Future<List<MapVehicleRoute>>? _resolved;

  Future<List<MapVehicleRoute>> _resolveFor(ScenarioRun data) {
    if (!identical(_resolvedFor, data)) {
      _resolvedFor = data;
      final result = data.selectedResult;
      final routes = [
        for (var v = 0; v < result.routes.length; v++)
          MapVehicleRoute(vehicleLabel: 'K${v + 1}', stops: result.routes[v]),
      ];
      _resolved = _osrm.resolveRoutes(depot: data.dataset.depot, routes: routes);
    }
    return _resolved!;
  }

  @override
  Widget build(BuildContext context) {
    final future = widget.run;
    if (future == null) {
      return const Center(
        key: ValueKey('screen-map'),
        child: Text('Jalankan skenario dari layar Input.'),
      );
    }

    return FutureBuilder<ScenarioRun>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(
            key: ValueKey('screen-map'),
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'Skenario gagal dijalankan. Periksa isian di layar Input, lalu coba lagi.',
                textAlign: TextAlign.center,
              ),
            ),
          );
        }
        final data = snapshot.data;
        if (data == null) {
          return const Center(
            key: ValueKey('screen-map'),
            child: CircularProgressIndicator(),
          );
        }

        return FutureBuilder<List<MapVehicleRoute>>(
          future: _resolveFor(data),
          builder: (context, routeSnapshot) {
            // Selama OSRM diminta, tampilkan garis lurus lebih dulu.
            final routes = routeSnapshot.data ?? _straightRoutes(data);
            return Column(
              key: const ValueKey('screen-map'),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${data.selectedResult.methodName}'
                        '${data.isSynthetic ? ' · Data sintetis' : ''}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppPalette.text,
                        ),
                      ),
                      const Text(
                        'Garis jalan dari OSRM hanya tampilan. '
                        'Jarak dan waktu optimasi tetap dari matriks.',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppPalette.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: MbgMapView(
                    depot: data.dataset.depot,
                    schools: data.dataset.schools,
                    routes: routes,
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  static List<MapVehicleRoute> _straightRoutes(ScenarioRun data) {
    final result = data.selectedResult;
    return [
      for (var v = 0; v < result.routes.length; v++)
        MapVehicleRoute(vehicleLabel: 'K${v + 1}', stops: result.routes[v]),
    ];
  }
}
