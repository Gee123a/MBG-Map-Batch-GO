import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mbg_map_batch_go/map/map.dart';

import '../app_palette.dart';
import '../scenario_run.dart';

/// Layar Peta: rute per kendaraan untuk metode yang dipilih, di atas OSM.
///
/// Garis jalan diambil dari OSRM (lewat `lib/map/`) hanya untuk tampilan.
/// Jarak dan waktu di tabel memakai matriks, dan tetap jadi dasar optimasi.
/// Bila OSRM gagal atau belum selesai, garis lurus antar titik ditampilkan.
class MapScreen extends StatefulWidget {
  const MapScreen({super.key, this.run, this.osrm});

  /// Hasil skenario dari layar Input. Null jika belum ada yang dijalankan.
  final Future<ScenarioRun>? run;

  /// Layanan rute jalan. Jika null, layar membuat sendiri dan menutup
  /// klien HTTP-nya saat di-dispose.
  final OsrmRouteService? osrm;

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  http.Client? _ownClient;
  late final OsrmRouteService _osrm;

  /// Skenario yang rutenya sudah diminta ke OSRM. Dipakai agar tidak meminta
  /// ulang setiap kali layar dibangun ulang.
  ScenarioRun? _resolvedFor;
  Future<List<MapVehicleRoute>>? _resolved;

  @override
  void initState() {
    super.initState();
    if (widget.osrm == null) {
      _ownClient = http.Client();
      _osrm = OsrmRouteService(client: _ownClient);
    } else {
      _osrm = widget.osrm!;
    }
  }

  @override
  void dispose() {
    _ownClient?.close();
    super.dispose();
  }

  Future<List<MapVehicleRoute>> _resolveFor(ScenarioRun data) {
    if (!identical(_resolvedFor, data)) {
      _resolvedFor = data;
      _resolved = _osrm.resolveRoutes(
        depot: data.dataset.depot,
        routes: _straightRoutes(data),
      );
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
            final loading =
                routeSnapshot.connectionState != ConnectionState.done;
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
                      Text(
                        _caption(
                          loading: loading,
                          failed: routeSnapshot.hasError,
                          routes: routes,
                        ),
                        key: const ValueKey('map-caption'),
                        style: const TextStyle(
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

  /// Keterangan yang mengikuti kondisi garis yang sedang tampil, bukan
  /// keterangan tetap. Jarak dan waktu selalu dari matriks.
  static String _caption({
    required bool loading,
    required bool failed,
    required List<MapVehicleRoute> routes,
  }) {
    const matrixNote = 'Jarak dan waktu optimasi tetap dari matriks.';
    if (loading) {
      return 'Memuat garis jalan… sementara garis lurus antar titik. $matrixNote';
    }
    final drawn = routes.where((r) => r.stops.isNotEmpty).toList();
    final onRoad = drawn.where((r) => r.pathPoints != null).length;
    if (failed || onRoad == 0) {
      return 'Garis lurus antar titik, bukan rute jalan. $matrixNote';
    }
    if (onRoad == drawn.length) {
      return 'Garis jalan dari OSRM hanya tampilan. $matrixNote';
    }
    return 'Sebagian garis jalan dari OSRM, sisanya garis lurus. '
        'Hanya tampilan. $matrixNote';
  }

  static List<MapVehicleRoute> _straightRoutes(ScenarioRun data) {
    final result = data.selectedResult;
    return [
      for (var v = 0; v < result.routes.length; v++)
        MapVehicleRoute(vehicleLabel: 'K${v + 1}', stops: result.routes[v]),
    ];
  }
}
