import 'package:flutter/material.dart';
import 'package:mbg_map_batch_go/map/map.dart';

import 'screens/map_first_workspace.dart';

/// Kerangka utama aplikasi dengan ruang kerja peta satu layar (Map-First).
///
/// Dipasang di `main.dart` sebagai `home: const AppShell()`.
class AppShell extends StatelessWidget {
  const AppShell({super.key, this.osrm});

  /// Layanan rute jalan (opsional untuk pengujian).
  final OsrmRouteService? osrm;

  @override
  Widget build(BuildContext context) {
    return MapFirstWorkspace(osrm: osrm);
  }
}
