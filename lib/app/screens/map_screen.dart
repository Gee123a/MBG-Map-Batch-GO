import 'package:flutter/material.dart';

import '../input_selection.dart';

/// Layar Peta: peta dapur dan sekolah dengan rute per kendaraan.
/// Peta belum dihubungkan (step 30); saat ini hanya menampilkan pilihan dari Input.
class MapScreen extends StatelessWidget {
  const MapScreen({super.key, this.selection});

  final InputSelection? selection;

  @override
  Widget build(BuildContext context) {
    final s = selection;
    return Center(
      child: Text(
        s == null
            ? 'Layar Peta'
            : 'Layar Peta\n${s.dataset.label}\n${s.method.label}',
        key: const ValueKey('screen-map'),
        textAlign: TextAlign.center,
      ),
    );
  }
}
