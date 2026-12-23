import 'package:flutter/material.dart';
import 'package:mbg_map_batch_go/baselines/baselines.dart';
import 'package:mbg_map_batch_go/data/data.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';

import '../app_palette.dart';
import '../scenario_run.dart';

/// Layar Hasil, urutan dari atas: ringkasan, tabel banding, lalu satu kartu
/// jadwal per kendaraan untuk metode yang dipilih (DESIGN.md §4 dan §5).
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
          return const Center(
            key: ValueKey('screen-result'),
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
            key: ValueKey('screen-result'),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 12),
                Text('Menghitung rute dan jadwal…'),
              ],
            ),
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

/// Label status satu pemberhentian. Bisa dua sekaligus: tidak aman dan terlambat.
String scheduleStatusLabel(ScheduledStop s) {
  final parts = [if (s.isUnsafe) 'Tidak aman', if (s.isLate) 'terlambat'];
  if (parts.isEmpty) return 'Aman';
  final text = parts.join(', ');
  return text[0].toUpperCase() + text.substring(1);
}

/// Pil status untuk satu pemberhentian. Setiap status ditampilkan sendiri.
List<({String label, Color color, Color tint})> scheduleStatusPills(
  ScheduledStop s,
) {
  if (!s.isUnsafe && !s.isLate) {
    return const [
      (label: 'Aman', color: AppPalette.safe, tint: AppPalette.safeTint),
    ];
  }
  return [
    if (s.isUnsafe)
      (
        label: 'Tidak aman',
        color: AppPalette.danger,
        tint: AppPalette.dangerTint,
      ),
    if (s.isLate)
      (label: 'Terlambat', color: AppPalette.warn, tint: AppPalette.warnTint),
  ];
}

// Lebar kolom tetap, dipakai bersama oleh tabel banding dan kartu jadwal
// supaya angka sejajar antar tabel.
const double _wMethod = 190;
const double _wVehicles = 84;
const double _wCost = 84;
const double _wUnsafe = 96;
const double _wRisk = 96;
const double _wOver = 96;
const double _wKm = 84;
const double _wSafe = 84;

const double _wSchool = 150;
const double _wArrival = 72;
const double _wServe = 72;
const double _wAge = 84;
const double _wStatus = 170;

// Tinggi baris tetap, supaya kolom Metode yang diam dan kolom angka yang
// digulir tetap sejajar.
const double _headerHeight = 40;
const double _rowHeight = 56;

const _cellPadding = EdgeInsets.symmetric(horizontal: 8, vertical: 10);

class _ResultContent extends StatelessWidget {
  const _ResultContent({required this.data});

  final ScenarioRun data;

  @override
  Widget build(BuildContext context) {
    final selected = data.selectedResult;
    return ListView(
      key: const ValueKey('screen-result'),
      padding: const EdgeInsets.all(12),
      children: [
        _SummaryCard(data: data),
        const SizedBox(height: 16),
        const _SectionTitle('Jadwal masak & antar per kendaraan'),
        const SizedBox(height: 2),
        Text(
          'Metode: ${selected.methodName}',
          style: const TextStyle(fontSize: 12, color: AppPalette.textMuted),
        ),
        const SizedBox(height: 6),
        for (var v = 0; v < selected.routes.length; v++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _VehicleCard(
              index: v,
              schools: selected.routes[v],
              schedule: selected.schedules[v],
              capacity: data.selection.config.vehicleCapacity,
            ),
          ),
        const SizedBox(height: 8),
        _Card(
          padding: EdgeInsets.zero,
          child: Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              key: const ValueKey('comparison-expansion'),
              shape: const Border(),
              collapsedShape: const Border(),
              tilePadding: const EdgeInsets.symmetric(horizontal: 12),
              childrenPadding: const EdgeInsets.only(bottom: 12),
              title: const Text(
                'Perbandingan metode (evaluasi B1–B3)',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppPalette.text,
                ),
              ),
              subtitle: const Text(
                'Untuk evaluasi H1–H4. Tabel ini tidak perlu dibaca untuk jadwal harian.',
                style: TextStyle(fontSize: 12, color: AppPalette.textMuted),
              ),
              children: [
                ComparisonTable(data: data, selected: selected),
                const Padding(
                  padding: EdgeInsets.fromLTRB(12, 8, 12, 0),
                  child: Text(
                    'Jarak km dihitung dari matriks perkiraan, bukan jarak jalan sebenarnya.',
                    style: TextStyle(fontSize: 12, color: AppPalette.textMuted),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: AppPalette.text,
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child, this.padding = const EdgeInsets.all(12)});

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: AppPalette.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppPalette.border),
      ),
      child: child,
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.data});

  final ScenarioRun data;

  @override
  Widget build(BuildContext context) {
    final selected = data.selectedResult;
    final sourceLabel = data.isSynthetic ? 'Data sintetis' : 'Data nyata';
    final vehicleCount = data.selection.config.vehicleCount;
    // cookStartMin null untuk rute kosong, jadi disaring dulu.
    final cookStarts = [
      for (var v = 0; v < selected.routes.length; v++)
        if (selected.routes[v].isNotEmpty) selected.schedules[v].cookStartMin,
    ].whereType<double>();
    final firstCook = cookStarts.isEmpty
        ? '-'
        : formatMinuteOfDay(cookStarts.reduce((a, b) => a < b ? a : b));
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${data.dataset.schools.length} sekolah · $sourceLabel',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppPalette.text,
            ),
          ),
          const SizedBox(height: 8),
          // Wrap, bukan Row: di lebar sempit label turun ke bawah angka.
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.end,
            spacing: 8,
            children: [
              Text(
                '${selected.costBreakdown.safePortionPercent.toStringAsFixed(1)}%',
                key: const ValueKey('safe-percent'),
                style: figureStyle(
                  const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: AppPalette.primary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'porsi aman dari waktu dan risiko',
                style: TextStyle(fontSize: 14, color: AppPalette.textMuted),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 16,
            runSpacing: 10,
            children: [
              _Metric(
                label: 'Kendaraan terpakai',
                value: '${vehiclesUsed(selected)}/$vehicleCount',
              ),
              _Metric(label: 'Mulai masak paling awal', value: firstCook),
              _Metric(label: 'Total porsi', value: '${data.totalPortions}'),
              _Metric(label: 'Kapasitas total', value: '${data.totalCapacity}'),
              _Metric(
                label: 'Porsi melebihi kapasitas',
                value: '${selected.costBreakdown.overloadPortions}',
                valueColor: selected.costBreakdown.overloadPortions > 0
                    ? AppPalette.danger
                    : null,
              ),
            ],
          ),
          if (selected.costBreakdown.overloadPortions > 0) ...[
            const SizedBox(height: 10),
            Container(
              key: const ValueKey('overload-warning'),
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppPalette.dangerTint,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppPalette.danger),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.warning_amber_rounded,
                    size: 18,
                    color: AppPalette.danger,
                    semanticLabel: 'Peringatan',
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${selected.costBreakdown.overloadPortions} porsi melebihi '
                      'kapasitas satu kendaraan. Bagi ulang sekolah atau tambah '
                      'kendaraan.',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppPalette.text,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (data.isOverCapacity) ...[
            const SizedBox(height: 10),
            Container(
              key: const ValueKey('capacity-warning'),
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppPalette.dangerTint,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppPalette.danger),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.warning_amber_rounded,
                    size: 18,
                    color: AppPalette.danger,
                    semanticLabel: 'Peringatan',
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Kapasitas total lebih kecil dari total porsi. '
                      'Semua metode akan kelebihan muatan.',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppPalette.text,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value, this.valueColor});

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 140,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: AppPalette.textMuted),
          ),
          Text(
            value,
            style: figureStyle(
              TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: valueColor ?? AppPalette.text,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

const _tableBodyStyle = TextStyle(fontSize: 14, color: AppPalette.text);

Widget _tableHeader(String label, {bool right = true}) => _tableCell(
  Text(
    label,
    style: const TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w700,
      color: AppPalette.textMuted,
    ),
  ),
  right: right,
);

Widget _tableFigure(String text, {Key? key}) =>
    Text(text, key: key, style: figureStyle(_tableBodyStyle));

Widget _tableCell(Widget child, {bool right = true}) => Padding(
  padding: _cellPadding,
  child: Align(
    alignment: right ? Alignment.centerRight : Alignment.centerLeft,
    child: child,
  ),
);

class ComparisonTable extends StatelessWidget {
  const ComparisonTable({super.key, required this.data, required this.selected});

  final ScenarioRun data;
  final OptimizationResult selected;

  @override
  Widget build(BuildContext context) {
    final vehicleCount = data.selection.config.vehicleCount;
    final rows = [data.integrated, ...data.comparisons];

    // Kolom Metode dibuat terpisah dan tidak ikut digulir, supaya setiap angka
    // tetap bisa dikaitkan ke nama metodenya di layar 360dp.
    final methodColumn = Table(
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      columnWidths: const {0: FixedColumnWidth(_wMethod)},
      children: [
        TableRow(
          children: [
            _fixedRow(_headerHeight, _tableHeader('Metode', right: false)),
          ],
        ),
        for (final r in rows)
          TableRow(
            decoration: _rowDecoration(identical(r, selected)),
            children: [
              _fixedRow(
                _rowHeight,
                _methodCell(r.methodName, selected: identical(r, selected)),
              ),
            ],
          ),
      ],
    );

    final figureColumns = Table(
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      columnWidths: const {
        0: FixedColumnWidth(_wVehicles),
        1: FixedColumnWidth(_wCost),
        2: FixedColumnWidth(_wUnsafe),
        3: FixedColumnWidth(_wRisk),
        4: FixedColumnWidth(_wOver),
        5: FixedColumnWidth(_wKm),
        6: FixedColumnWidth(_wSafe),
      },
      children: [
        TableRow(
          children: [
            _fixedRow(_headerHeight, _tableHeader('Kendaraan')),
            _fixedRow(_headerHeight, _tableHeader('Biaya')),
            _fixedRow(_headerHeight, _tableHeader('Tidak aman')),
            _fixedRow(_headerHeight, _tableHeader('Risiko tinggi')),
            _fixedRow(_headerHeight, _tableHeader('Kelebihan')),
            _fixedRow(_headerHeight, _tableHeader('Jarak km')),
            _fixedRow(_headerHeight, _tableHeader('Aman %')),
          ],
        ),
        for (final (row, r) in rows.indexed)
          TableRow(
            decoration: _rowDecoration(identical(r, selected)),
            children: [
              _fixedRow(
                _rowHeight,
                _tableCell(
                  _tableFigure(
                    '${vehiclesUsed(r)}/$vehicleCount',
                    key: ValueKey('vehicles-used-$row'),
                  ),
                ),
              ),
              _fixedRow(
                _rowHeight,
                _tableCell(
                  _tableFigure(r.costBreakdown.totalCost.toStringAsFixed(1)),
                ),
              ),
              _fixedRow(
                _rowHeight,
                _tableCell(_tableFigure('${r.costBreakdown.unsafePortions}')),
              ),
              _fixedRow(
                _rowHeight,
                _tableCell(_tableFigure('${r.costBreakdown.highRiskPortions}')),
              ),
              _fixedRow(
                _rowHeight,
                _tableCell(_tableFigure('${r.costBreakdown.overloadPortions}')),
              ),
              _fixedRow(
                _rowHeight,
                _tableCell(
                  _tableFigure(
                    r.costBreakdown.totalDistanceKm.toStringAsFixed(1),
                  ),
                ),
              ),
              _fixedRow(
                _rowHeight,
                _tableCell(
                  _tableFigure(
                    r.costBreakdown.safePortionPercent.toStringAsFixed(1),
                  ),
                ),
              ),
            ],
          ),
      ],
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: _wMethod, child: methodColumn),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: figureColumns,
          ),
        ),
      ],
    );
  }

  /// Baris terpilih: latar sorot, teks tebal, dan ikon centang. Penandanya
  /// tidak hanya warna (DESIGN §7).
  static BoxDecoration? _rowDecoration(bool isSelected) =>
      isSelected ? const BoxDecoration(color: AppPalette.highlight) : null;

  static Widget _methodCell(String name, {required bool selected}) => Padding(
    padding: _cellPadding,
    child: Row(
      children: [
        if (selected)
          const Padding(
            padding: EdgeInsets.only(right: 4),
            child: Icon(
              Icons.check,
              size: 16,
              color: AppPalette.primary,
              semanticLabel: 'Dipilih',
            ),
          ),
        Expanded(
          child: Text(
            name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: _tableBodyStyle.copyWith(
              fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
            ),
          ),
        ),
      ],
    ),
  );

  static Widget _fixedRow(double height, Widget child) =>
      SizedBox(height: height, child: child);
}

class _VehicleCard extends StatelessWidget {
  const _VehicleCard({
    required this.index,
    required this.schools,
    required this.schedule,
    required this.capacity,
  });

  final int index;
  final List<School> schools;
  final RouteSchedule schedule;
  final int capacity;

  @override
  Widget build(BuildContext context) {
    final label = 'K${index + 1}';
    final color = AppPalette.vehicleColor(index);

    if (schools.isEmpty) {
      return _Card(
        child: Row(
          children: [
            _VehicleBadge(label: label, color: color),
            const SizedBox(width: 8),
            const Expanded(
              child: Text(
                'Kendaraan tidak dipakai (tidak ada sekolah).',
                style: TextStyle(fontSize: 13, color: AppPalette.textMuted),
              ),
            ),
          ],
        ),
      );
    }

    final nameById = {for (final s in schools) s.id: s.name};
    final load = schools.fold<int>(0, (sum, s) => sum + s.portionCount);
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _VehicleBadge(label: label, color: color),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Mulai masak ${formatMinuteOfDay(schedule.cookStartMin)} · '
                  'selesai ${formatMinuteOfDay(schedule.cookFinishMin)} · '
                  'berangkat ${formatMinuteOfDay(schedule.departureMin)}',
                  style: figureStyle(
                    const TextStyle(fontSize: 13, color: AppPalette.text),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 4,
            children: [
              Text(
                'Muatan $load/$capacity porsi',
                key: ValueKey('vehicle-load-$index'),
                style: figureStyle(
                  const TextStyle(fontSize: 13, color: AppPalette.text),
                ),
              ),
              if (load > capacity)
                const _StatusPill(
                  label: 'Melebihi kapasitas',
                  color: AppPalette.danger,
                  tint: AppPalette.dangerTint,
                ),
            ],
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Table(
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              columnWidths: const {
                0: FixedColumnWidth(_wSchool),
                1: FixedColumnWidth(_wArrival),
                2: FixedColumnWidth(_wServe),
                3: FixedColumnWidth(_wAge),
                4: FixedColumnWidth(_wStatus),
              },
              children: [
                TableRow(
                  children: [
                    _tableHeader('Sekolah', right: false),
                    _tableHeader('Tiba'),
                    _tableHeader('Sajian'),
                    _tableHeader('Umur (menit)'),
                    _tableHeader('Status', right: false),
                  ],
                ),
                for (final s in schedule.stops)
                  TableRow(
                    children: [
                      _tableCell(
                        Text(
                          nameById[s.id] ?? s.id,
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppPalette.text,
                          ),
                        ),
                        right: false,
                      ),
                      _tableCell(_tableFigure(formatMinuteOfDay(s.arrivalMin))),
                      _tableCell(
                        _tableFigure(formatMinuteOfDay(s.serveTimeMin)),
                      ),
                      _tableCell(_tableFigure('${s.foodAgeMin.round()}')),
                      _tableCell(
                        Wrap(
                          spacing: 4,
                          runSpacing: 4,
                          children: [
                            for (final pill in scheduleStatusPills(s))
                              _StatusPill(
                                label: pill.label,
                                color: pill.color,
                                tint: pill.tint,
                              ),
                          ],
                        ),
                        right: false,
                      ),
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

class _VehicleBadge extends StatelessWidget {
  const _VehicleBadge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }
}

/// Pil status: teks gelap di atas latar tint, dengan titik warna di depan.
class _StatusPill extends StatelessWidget {
  const _StatusPill({
    required this.label,
    required this.color,
    required this.tint,
  });

  final String label;
  final Color color;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: tint,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppPalette.text,
            ),
          ),
        ],
      ),
    );
  }
}
