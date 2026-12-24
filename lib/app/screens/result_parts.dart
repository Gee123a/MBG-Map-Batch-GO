import 'package:flutter/material.dart';
import 'package:mbg_map_batch_go/baselines/baselines.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';

import '../app_palette.dart';
import '../scenario_run.dart';

/// Jumlah kendaraan yang punya minimal satu sekolah. Kendaraan kosong tidak
/// punya rute dan tidak dihitung.
int vehiclesUsed(OptimizationResult result) =>
    result.routes.where((route) => route.isNotEmpty).length;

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

// Lebar kolom tetap, supaya judul dan angka tabel banding sejajar.
const double _wMethod = 190;
const double _wVehicles = 84;
const double _wCost = 84;
const double _wUnsafe = 96;
const double _wRisk = 96;
const double _wOver = 96;
const double _wKm = 84;
const double _wSafe = 84;

// Tinggi baris tetap, supaya kolom Metode yang diam dan kolom angka yang
// digulir tetap sejajar.
const double _headerHeight = 40;
const double _rowHeight = 56;

const _cellPadding = EdgeInsets.symmetric(horizontal: 8, vertical: 10);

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

/// Tabel banding metode terpadu dan B1-B3.
class ComparisonTable extends StatelessWidget {
  const ComparisonTable({
    super.key,
    required this.data,
    required this.selected,
  });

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
