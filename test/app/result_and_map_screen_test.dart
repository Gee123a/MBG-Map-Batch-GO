import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/app/app_palette.dart';
import 'package:mbg_map_batch_go/app/input_selection.dart';
import 'package:mbg_map_batch_go/app/scenario_run.dart';
import 'package:mbg_map_batch_go/app/screens/input_screen.dart';
import 'package:mbg_map_batch_go/app/screens/result_screen.dart';
import 'package:mbg_map_batch_go/baselines/baselines.dart';
import 'package:mbg_map_batch_go/data/data.dart';
import 'package:mbg_map_batch_go/risk/risk.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';

/// Gulir ke bagian "Perbandingan metode" lalu buka ExpansionTile-nya.
Future<void> _openComparison(WidgetTester tester) async {
  await tester.scrollUntilVisible(
    find.text('Perbandingan metode (evaluasi B1–B3)'),
    300,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.tap(find.text('Perbandingan metode (evaluasi B1–B3)'));
  await tester.pumpAndSettle();
}

/// Membuat ScenarioRun kecil tanpa memuat asset. Ketiga "metode" memakai
/// hasil B1 yang sama, cukup untuk menguji tampilan.
ScenarioRun _run({
  MethodChoice method = MethodChoice.b1Greedy,
  int vehicleCapacity = 5000,
}) {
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
    method: method,
    config: ScenarioConfig(
      vehicleCount: 2,
      vehicleCapacity: vehicleCapacity,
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
  testWidgets('result screen shows comparison table and schedule', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: ResultScreen(run: Future.value(_run()))),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Jadwal masak & antar per kendaraan'), findsOneWidget);
    expect(find.text('Metode: B1 Greedy'), findsOneWidget);
    expect(find.byKey(const ValueKey('safe-percent')), findsOneWidget);
    expect(find.text('K1'), findsWidgets);
    expect(find.textContaining('Mulai masak'), findsWidgets);
    expect(find.byKey(const ValueKey('capacity-warning')), findsNothing);
  });

  testWidgets(
    'comparison table shows vehicles used out of vehicles requested',
    (tester) async {
      final run = _run();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: ResultScreen(run: Future.value(run))),
        ),
      );
      await tester.pumpAndSettle();

      final used = vehiclesUsed(run.integrated);
      expect(used, inInclusiveRange(0, 2));
      // Tabel banding ada di ExpansionTile yang default tertutup.
      await _openComparison(tester);
      expect(find.byKey(const ValueKey('vehicles-used-0')), findsOneWidget);
      expect(find.text('$used/2'), findsWidgets);
      expect(find.text('Kendaraan'), findsOneWidget);
    },
  );

  testWidgets('result screen has no overflow at 360dp width', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ResultScreen(run: Future.value(_run(vehicleCapacity: 1))),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Tidak ada exception overflow: test gagal otomatis jika ada.
    expect(find.byKey(const ValueKey('screen-result')), findsOneWidget);
  });

  testWidgets(
    'result screen warns when total capacity is below total portions',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ResultScreen(run: Future.value(_run(vehicleCapacity: 1))),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('capacity-warning')), findsOneWidget);
    },
  );

  testWidgets('selected method row has a check icon, not only a tint', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: ResultScreen(run: Future.value(_run()))),
      ),
    );
    await tester.pumpAndSettle();
    await _openComparison(tester);

    // Fixture memakai satu objek hasil untuk semua baris, jadi semua baris
    // dianggap terpilih. Yang diuji: penanda centang tampil (bukan hanya warna).
    expect(find.byIcon(Icons.check), findsWidgets);
    expect(find.text('B1 Greedy'), findsWidgets);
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

  testWidgets(
    'warns about a vehicle over capacity even when total capacity is enough',
    (tester) async {
      // Hasil uji: satu kendaraan memuat semua sekolah, kendaraan lain kosong.
      // Total kapasitas (dua kendaraan) cukup, tapi K1 melebihi muatannya.
      final base = _run();
      final total = base.totalPortions;
      final capacity = total ~/ 2 + 1;
      final run = _run(vehicleCapacity: capacity);
      final baseCost = base.selectedResult.costBreakdown;
      final all = [for (final r in base.selectedResult.routes) ...r];
      final forced = OptimizationResult(
        methodName: 'Uji kelebihan muatan',
        routes: [all, const []],
        schedules: base.selectedResult.schedules,
        costBreakdown: CostBreakdown(
          totalCost: baseCost.totalCost,
          unsafePortions: baseCost.unsafePortions,
          highRiskPortions: baseCost.highRiskPortions,
          overloadPortions: total - capacity,
          unsafeStopCount: baseCost.unsafeStopCount,
          highRiskStopCount: baseCost.highRiskStopCount,
          overloadVehicleCount: 1,
          totalDistanceKm: baseCost.totalDistanceKm,
          unsafePenalty: baseCost.unsafePenalty,
          highRiskPenalty: baseCost.highRiskPenalty,
          overloadPenalty: baseCost.overloadPenalty,
          safePortions: baseCost.safePortions,
          totalPortions: baseCost.totalPortions,
        ),
      );
      final forcedRun = ScenarioRun(
        dataset: run.dataset,
        selection: run.selection,
        integrated: forced,
        comparisons: [forced],
      );

      expect(forcedRun.totalCapacity, greaterThanOrEqualTo(total));
      expect(forcedRun.isOverCapacity, isFalse);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: ResultScreen(run: Future.value(forcedRun))),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('overload-warning')), findsOneWidget);
      expect(find.byKey(const ValueKey('capacity-warning')), findsNothing);
      expect(find.text('Muatan $total/$capacity porsi'), findsOneWidget);
      expect(find.text('Melebihi kapasitas'), findsWidgets);
    },
  );

  test('scheduleStatusLabel shows both unsafe and late together', () {
    ScheduledStop stop({bool late = false, bool unsafe = false}) =>
        ScheduledStop(
          id: 's',
          arrivalMin: 0,
          serveTimeMin: 0,
          foodAgeMin: 0,
          isLate: late,
          isUnsafe: unsafe,
        );

    expect(scheduleStatusLabel(stop()), 'Aman');
    expect(scheduleStatusLabel(stop(late: true)), 'Terlambat');
    expect(scheduleStatusLabel(stop(unsafe: true)), 'Tidak aman');
    expect(
      scheduleStatusLabel(stop(unsafe: true, late: true)),
      'Tidak aman, terlambat',
    );
  });

  test('vehicle count has an upper bound', () {
    expect(InputValidation.vehicleCount(kMaxVehicles), isNull);
    expect(InputValidation.vehicleCount(kMaxVehicles + 1), isNotNull);
  });

  testWidgets('input button is disabled while a scenario is running', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: InputScreen(busy: true))),
    );
    await tester.scrollUntilVisible(
      find.text('Sedang berjalan…'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
    expect(find.text('Sedang berjalan…'), findsOneWidget);
  });
}
