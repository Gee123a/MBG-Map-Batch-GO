import 'package:flutter/material.dart';
import 'package:mbg_map_batch_go/baselines/baselines.dart';
import 'package:mbg_map_batch_go/data/data.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';

import '../scenario_run.dart';

/// Layar Hasil: tabel banding B1, B2, B3, dan jadwal masak mundur untuk
/// metode yang dipilih.
class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, this.run});

  /// Hasil skenario dari layar Input. Null jika belum ada yang dijalankan.
  final Future<ScenarioRun>? run;

  @override
  Widget build(BuildContext context) {
    final future = run;
    if (future == null) {
      return const Center(
        key: ValueKey('screen-result'),
        child: Text('Jalankan skenario dari layar Input.'),
      );
    }

    return FutureBuilder<ScenarioRun>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            key: const ValueKey('screen-result'),
            child: Text('Gagal menjalankan skenario: ${snapshot.error}'),
          );
        }
        final data = snapshot.data;
        if (data == null) {
          return const Center(
            key: ValueKey('screen-result'),
            child: CircularProgressIndicator(),
          );
        }
        return _ResultContent(data: data);
      },
    );
  }
}

/// Jumlah kendaraan yang punya minimal satu sekolah. Kendaraan kosong tidak
/// punya rute dan tidak dihitung.
int vehiclesUsed(OptimizationResult result) =>
    result.routes.where((route) => route.isNotEmpty).length;

class _ResultContent extends StatelessWidget {
  const _ResultContent({required this.data});

  final ScenarioRun data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selected = data.selectedResult;
    final sourceLabel =
        data.isSynthetic ? 'data sintetis' : 'data nyata';

    return ListView(
      key: const ValueKey('screen-result'),
      padding: const EdgeInsets.all(12),
      children: [
        Text(
          '${data.dataset.schools.length} sekolah ($sourceLabel)',
          style: theme.textTheme.titleSmall,
        ),
        const SizedBox(height: 4),
        Text(
          'Total porsi ${data.totalPortions}, '
          'kapasitas total ${data.totalCapacity}',
          style: theme.textTheme.bodySmall,
        ),
        if (data.isOverCapacity) ...[
          const SizedBox(height: 4),
          Text(
            'Kapasitas total lebih kecil dari total porsi. '
            'Semua metode akan kelebihan muatan.',
            key: const ValueKey('capacity-warning'),
            style: TextStyle(color: theme.colorScheme.error),
          ),
        ],
        const SizedBox(height: 12),
        Text('Tabel banding', style: theme.textTheme.titleMedium),
        const SizedBox(height: 4),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columns: const [
              DataColumn(label: Text('Metode')),
              DataColumn(label: Text('Kendaraan'), numeric: true),
              DataColumn(label: Text('Biaya'), numeric: true),
              DataColumn(label: Text('Tidak aman'), numeric: true),
              DataColumn(label: Text('Risiko tinggi'), numeric: true),
              DataColumn(label: Text('Kelebihan'), numeric: true),
              DataColumn(label: Text('Jarak km'), numeric: true),
              DataColumn(label: Text('Aman %'), numeric: true),
            ],
            rows: [
              for (final (row, r) in [data.integrated, ...data.comparisons].indexed)
                DataRow(
                  selected: identical(r, selected),
                  cells: [
                    DataCell(Text(r.methodName)),
                    DataCell(
                      Text(
                        '${vehiclesUsed(r)}/${data.selection.config.vehicleCount}',
                        key: ValueKey('vehicles-used-$row'),
                      ),
                    ),
                    DataCell(Text(r.costBreakdown.totalCost.toStringAsFixed(1))),
                    DataCell(Text('${r.costBreakdown.unsafePortions}')),
                    DataCell(Text('${r.costBreakdown.highRiskPortions}')),
                    DataCell(Text('${r.costBreakdown.overloadPortions}')),
                    DataCell(
                      Text(r.costBreakdown.totalDistanceKm.toStringAsFixed(1)),
                    ),
                    DataCell(
                      Text(r.costBreakdown.safePortionPercent.toStringAsFixed(1)),
                    ),
                  ],
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Jadwal masak mundur: ${selected.methodName}',
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 4),
        for (var v = 0; v < selected.routes.length; v++)
          _VehicleSchedule(
            label: 'K${v + 1}',
            schools: selected.routes[v],
            schedule: selected.schedules[v],
          ),
      ],
    );
  }
}

class _VehicleSchedule extends StatelessWidget {
  const _VehicleSchedule({
    required this.label,
    required this.schools,
    required this.schedule,
  });

  final String label;
  final List<School> schools;
  final RouteSchedule schedule;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (schools.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text('$label: tidak ada sekolah'),
      );
    }

    final nameById = {for (final s in schools) s.id: s.name};
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label · mulai masak ${formatMinuteOfDay(schedule.cookStartMin)}'
            ' · selesai masak ${formatMinuteOfDay(schedule.cookFinishMin)}'
            ' · berangkat ${formatMinuteOfDay(schedule.departureMin)}',
            style: theme.textTheme.bodySmall,
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columnSpacing: 20,
              columns: const [
                DataColumn(label: Text('Sekolah')),
                DataColumn(label: Text('Tiba')),
                DataColumn(label: Text('Sajian')),
                DataColumn(label: Text('Umur (menit)'), numeric: true),
                DataColumn(label: Text('Status')),
              ],
              rows: [
                for (final s in schedule.stops)
                  DataRow(
                    cells: [
                      DataCell(Text(nameById[s.id] ?? s.id)),
                      DataCell(Text(formatMinuteOfDay(s.arrivalMin))),
                      DataCell(Text(formatMinuteOfDay(s.serveTimeMin))),
                      DataCell(Text(s.foodAgeMin.round().toString())),
                      DataCell(Text(scheduleStatusLabel(s))),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

}

/// Label status satu pemberhentian. Bisa dua sekaligus: tidak aman dan terlambat.
String scheduleStatusLabel(ScheduledStop s) {
  final parts = [
    if (s.isUnsafe) 'Tidak aman',
    if (s.isLate) 'terlambat',
  ];
  if (parts.isEmpty) return 'Aman';
  final text = parts.join(', ');
  return text[0].toUpperCase() + text.substring(1);
}
