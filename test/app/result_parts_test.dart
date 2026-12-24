import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/app/app_palette.dart';
import 'package:mbg_map_batch_go/app/input_selection.dart';
import 'package:mbg_map_batch_go/app/scenario_run.dart';
import 'package:mbg_map_batch_go/app/screens/result_parts.dart';
import 'package:mbg_map_batch_go/baselines/baselines.dart';
import 'package:mbg_map_batch_go/data/data.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';

/// Membuat ScenarioRun kecil tanpa memuat asset. Ketiga "metode" memakai
/// hasil B1 yang sama, cukup untuk menguji tampilan.
ScenarioRun _run() {
  final base = SyntheticSchoolGenerator.generate(
    count: 10,
    depotLat: -7.3335,
    depotLng: 112.7355,
    seed: 3,
  );
  final depot = const School(
    id: 'depot',
    name: 'SPPG',
    lat: -7.3335,
    lng: 112.7355,
    portionCount: 0,
    serveTimeMin: 0,
    isSynthetic: false,
  );
  final dataset = MbgDataset(
    depot: depot,
    schools: base,
    matrix: TravelMatrix.fromHaversine(depot: depot, schools: base),
  );
  final selection = InputSelection(
    dataset: DatasetChoice.synthetic10,
    method: MethodChoice.b1Greedy,
    config: const ScenarioConfig(
      vehicleCount: 2,
      vehicleCapacity: 5000,
      isTrafficJam: false,
      menuType: MenuType.normal,
      temperatureLevel: TemperatureLevel.hot,
    ),
  );
  final b1 = B1GreedyBaseline.solve(dataset: dataset, config: selection.config);
  return ScenarioRun(
    dataset: dataset,
    selection: selection,
    integrated: b1,
    comparisons: [b1, b1, b1],
  );
}

void main() {
  Future<void> pumpTable(WidgetTester tester, ScenarioRun run) =>
      tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ComparisonTable(data: run, selected: run.integrated),
          ),
        ),
      );

  testWidgets(
    'comparison table shows vehicles used out of vehicles requested',
    (tester) async {
      final run = _run();
      await pumpTable(tester, run);

      final used = vehiclesUsed(run.integrated);
      expect(used, inInclusiveRange(1, 2));
      final cell = tester.widget<Text>(
        find.byKey(const ValueKey('vehicles-used-0')),
      );
      expect(cell.data, '$used/2');
      expect(find.text('Kendaraan'), findsOneWidget);
    },
  );

  testWidgets('selected method row has a check icon, not only a tint', (
    tester,
  ) async {
    await pumpTable(tester, _run());

    // Fixture memakai satu objek hasil untuk semua baris, jadi semua baris
    // dianggap terpilih. Yang diuji: penanda centang tampil (bukan hanya warna).
    expect(find.byIcon(Icons.check), findsNWidgets(4));
    expect(find.text('B1 Greedy'), findsNWidgets(4));
  });

  test('schedule status pills show both unsafe and late together', () {
    List<String> labels({bool late = false, bool unsafe = false}) => [
      for (final p in scheduleStatusPills(
        ScheduledStop(
          id: 's',
          arrivalMin: 0,
          serveTimeMin: 0,
          foodAgeMin: 0,
          isLate: late,
          isUnsafe: unsafe,
        ),
      ))
        p.label,
    ];

    expect(labels(), ['Aman']);
    expect(labels(late: true), ['Terlambat']);
    expect(labels(unsafe: true), ['Tidak aman']);
    expect(labels(unsafe: true, late: true), ['Tidak aman', 'Terlambat']);
  });

  test(
    'vehicle palette matches DESIGN.md section 2 (K2 and K4 contrast fix)',
    () {
      expect(AppPalette.vehicles, const [
        Color(0xFF2563EB),
        Color(0xFFC2410C),
        Color(0xFF7C3AED),
        Color(0xFF0F766E),
        Color(0xFFDB2777),
      ]);
    },
  );

  test('vehicle count has an upper bound', () {
    expect(InputValidation.vehicleCount(kMaxVehicles), isNull);
    expect(InputValidation.vehicleCount(kMaxVehicles + 1), isNotNull);
  });

  test('validation helpers', () {
    expect(InputValidation.vehicleCount(null), isNotNull);
    expect(InputValidation.vehicleCount(1), isNull);
    expect(InputValidation.vehicleCapacity(0), isNotNull);
    expect(InputValidation.vehicleCapacity(1), isNull);
  });

  test('every method has a label', () {
    for (final m in MethodChoice.values) {
      expect(m.label, isNotEmpty);
    }
  });
}
