import 'package:flutter/material.dart';
import 'package:mbg_map_batch_go/map/map.dart';

import '../scenario_run.dart';

/// Layar Peta: rute per kendaraan untuk metode yang dipilih, di atas OSM.
class MapScreen extends StatelessWidget {
  const MapScreen({super.key, this.run});

  /// Hasil skenario dari layar Input. Null jika belum ada yang dijalankan.
  final Future<ScenarioRun>? run;

  @override
  Widget build(BuildContext context) {
    final future = run;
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
          return Center(
            key: const ValueKey('screen-map'),
            child: Text('Gagal menjalankan skenario: ${snapshot.error}'),
          );
        }
        final data = snapshot.data;
        if (data == null) {
          return const Center(
            key: ValueKey('screen-map'),
            child: CircularProgressIndicator(),
          );
        }

        final result = data.selectedResult;
        if (result == null) {
          return const Center(
            key: ValueKey('screen-map'),
            child: Text('Metode ini belum tersedia, pilih B1, B2, atau B3.'),
          );
        }

        final routes = [
          for (var v = 0; v < result.routes.length; v++)
            MapVehicleRoute(
              vehicleLabel: 'K${v + 1}',
              stops: result.routes[v],
            ),
        ];

        return Column(
          key: const ValueKey('screen-map'),
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                '${result.methodName}'
                '${data.isSynthetic ? ' · data sintetis' : ''}',
                style: Theme.of(context).textTheme.titleSmall,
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
  }
}
