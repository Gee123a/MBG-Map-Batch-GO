import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/app/input_selection.dart';
import 'package:mbg_map_batch_go/app/screens/map_first_workspace.dart';
import 'package:mbg_map_batch_go/app/screens/result_screen.dart';
import 'package:mbg_map_batch_go/data/data.dart';
import 'package:mbg_map_batch_go/map/map.dart';

/// Stub layanan OSRM agar widget test tidak menunggu permintaan jaringan
/// dan langsung mengembalikan rute garis lurus.
class _StubOsrmRouteService extends OsrmRouteService {
  @override
  Future<List<MapVehicleRoute>> resolveRoutes({
    required School depot,
    required List<MapVehicleRoute> routes,
  }) async {
    return routes;
  }
}

/// Menunggu FutureBuilder skenario selesai (maks ~5 detik waktu frame test)
/// tanpa bergantung pada pumpAndSettle yang bisa tertahan oleh tile peta.
Future<void> _waitForScenario(WidgetTester tester) async {
  for (var i = 0; i < 60; i++) {
    await tester.pump(const Duration(milliseconds: 50));
    if (find.byKey(const ValueKey('safe-percent')).evaluate().isNotEmpty &&
        find.text('Sedang menghitung…').evaluate().isEmpty) {
      await tester.pump(const Duration(milliseconds: 250));
      return;
    }
  }
}

/// Membuka MapFirstWorkspace di viewport ponsel standar (412×915) dengan stub OSRM.
Future<void> _pumpWorkspace(WidgetTester tester) async {
  tester.view.physicalSize = const Size(412, 915);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final osrm = _StubOsrmRouteService();
  addTearDown(osrm.close);

  await tester.pumpWidget(
    MaterialApp(home: MapFirstWorkspace(osrm: osrm)),
  );
  await _waitForScenario(tester);
}

/// Membuka bottom sheet ke ukuran penuh lewat bilah parameter atas.
Future<void> _expandSheetToFull(WidgetTester tester) async {
  await tester.tap(find.byKey(const ValueKey('top-param-bar')));
  await tester.pump(const Duration(milliseconds: 300));
  await tester.pump(const Duration(milliseconds: 100));
}

/// Menggulir ListView di dalam DraggableScrollableSheet sampai widget terlihat.
Future<void> _scrollSheetTo(
  WidgetTester tester,
  Finder finder, {
  double delta = 240,
}) async {
  final sheetScrollable = find
      .descendant(
        of: find.byType(DraggableScrollableSheet),
        matching: find.byType(Scrollable),
      )
      .first;
  await tester.scrollUntilVisible(
    finder,
    delta,
    scrollable: sheetScrollable,
  );
  await tester.pump(const Duration(milliseconds: 100));
}

void main() {
  group('Persona: Operator Dapur (perencanaan harian)', () {
    testWidgets(
      '1. Launch default 2x800 menampilkan peta tanpa legenda & 1 peringatan kapasitas',
      (tester) async {
        await _pumpWorkspace(tester);

        expect(find.byKey(const ValueKey('screen-map-first')), findsOneWidget);
        expect(find.byKey(const ValueKey('top-param-bar')), findsOneWidget);
        expect(find.text('6 Sekolah'), findsOneWidget);
        expect(find.text('2×800'), findsOneWidget);
        expect(find.text('Panas'), findsWidgets);
        expect(find.text('Lancar'), findsWidgets);

        final mapView = tester.widget<MbgMapView>(find.byType(MbgMapView));
        expect(mapView.showLegend, isFalse);

        expect(find.byKey(const ValueKey('safe-percent')), findsOneWidget);
        expect(find.byKey(const ValueKey('capacity-warning')), findsOneWidget);
        expect(find.byKey(const ValueKey('overload-warning')), findsNothing);
        expect(
          find.textContaining('Kapasitas 1600 < 1920 porsi (kurang 320 porsi).'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      '2. Mengetuk marker sekolah membuka kartu detail lalu bisa ditutup',
      (tester) async {
        await _pumpWorkspace(tester);

        final mapView = tester.widget<MbgMapView>(find.byType(MbgMapView));
        expect(mapView.onSchoolTap, isNotNull);
        expect(mapView.schools, isNotEmpty);

        final targetSchool = mapView.schools.first;
        mapView.onSchoolTap!(targetSchool);
        await tester.pump(const Duration(milliseconds: 300));

        expect(
          find.byKey(const ValueKey('selected-school-card')),
          findsOneWidget,
        );
        expect(
          find.textContaining(targetSchool.name),
          findsWidgets,
        );
        expect(find.textContaining('Tiba '), findsWidgets);
        expect(find.textContaining('Sajian '), findsWidgets);

        await tester.tap(find.byTooltip('Tutup detail'));
        await tester.pump(const Duration(milliseconds: 150));

        expect(
          find.byKey(const ValueKey('selected-school-card')),
          findsNothing,
        );
      },
    );

    testWidgets(
      '3. Filter rute kendaraan K1 menyaring peta dan Semua memulihkan semua rute',
      (tester) async {
        await _pumpWorkspace(tester);

        final beforeMap = tester.widget<MbgMapView>(find.byType(MbgMapView));
        final totalRoutes = beforeMap.routes.length;
        expect(totalRoutes, greaterThan(1));

        await tester.tap(find.text('K1').first);
        await tester.pump(const Duration(milliseconds: 150));

        final filteredMap = tester.widget<MbgMapView>(find.byType(MbgMapView));
        expect(filteredMap.routes.length, 1);
        expect(filteredMap.routes.first.vehicleLabel, 'K1');

        await tester.tap(find.text('Semua'));
        await tester.pump(const Duration(milliseconds: 150));

        final restoredMap = tester.widget<MbgMapView>(find.byType(MbgMapView));
        expect(restoredMap.routes.length, totalRoutes);
      },
    );

    testWidgets(
      '4. Mengganti preset Gran Max 1100 Jumbo menghapus peringatan kapasitas',
      (tester) async {
        await _pumpWorkspace(tester);
        expect(find.byKey(const ValueKey('capacity-warning')), findsOneWidget);

        await _expandSheetToFull(tester);
        await _scrollSheetTo(tester, find.text('1100 Jumbo'));
        await tester.tap(find.text('1100 Jumbo'));
        await tester.pump(const Duration(milliseconds: 100));

        expect(find.text('2200 / 1920 porsi (Cukup)'), findsOneWidget);

        await _scrollSheetTo(tester, find.text('Terapkan & Hitung'));
        await tester.tap(find.text('Terapkan & Hitung'));
        await _waitForScenario(tester);

        expect(find.text('2×1100'), findsOneWidget);
        expect(find.byKey(const ValueKey('capacity-warning')), findsNothing);
        expect(find.byKey(const ValueKey('overload-warning')), findsNothing);
      },
    );

    testWidgets(
      '5. Input tidak valid menampilkan error inline dan tidak menjalankan solver',
      (tester) async {
        await _pumpWorkspace(tester);
        await _expandSheetToFull(tester);

        final capacityField = find.widgetWithText(
          TextFormField,
          'Kapasitas per kendaraan (porsi)',
        );
        await _scrollSheetTo(tester, capacityField);

        await tester.enterText(capacityField, '0');
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.text('Kapasitas harus lebih dari 0'), findsOneWidget);

        final vehicleField = find.widgetWithText(TextFormField, '2');
        await tester.enterText(vehicleField, '0');
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.text('Minimal 1 kendaraan'), findsOneWidget);

        await _scrollSheetTo(tester, find.text('Terapkan & Hitung'));
        await tester.tap(find.text('Terapkan & Hitung'));
        await tester.pump(const Duration(milliseconds: 150));

        // Konfigurasi aktif tidak berubah karena validasi gagal.
        expect(find.text('2×800'), findsOneWidget);
      },
    );

    testWidgets(
      '6. Mengubah armada 3x800 + Macet + Telur/Santan + Suhu ruang menghitung ulang',
      (tester) async {
        await _pumpWorkspace(tester);
        await _expandSheetToFull(tester);

        await _scrollSheetTo(tester, find.byTooltip('Tambah kendaraan'));
        await tester.tap(find.byTooltip('Tambah kendaraan'));
        await tester.pump(const Duration(milliseconds: 100));

        await _scrollSheetTo(tester, find.text('Suhu ruang'));
        await tester.tap(find.text('Suhu ruang'));
        await tester.tap(find.text('Telur/Santan'));
        await tester.tap(find.text('Macet'));
        await tester.pump(const Duration(milliseconds: 100));

        await _scrollSheetTo(tester, find.text('Terapkan & Hitung'));
        await tester.tap(find.text('Terapkan & Hitung'));
        await _waitForScenario(tester);

        expect(find.text('3×800'), findsOneWidget);
        expect(find.text('Suhu ruang'), findsWidgets);
        expect(find.text('Macet'), findsWidgets);
        expect(find.byKey(const ValueKey('safe-percent')), findsOneWidget);
        expect(find.byKey(const ValueKey('capacity-warning')), findsNothing);
      },
    );
  });

  group('Persona: Peneliti / Reviewer Skripsi', () {
    testWidgets(
      '7. Tabel perbandingan B1-B3 tampil dan pengguna bisa beralih ke B1 Greedy',
      (tester) async {
        await _pumpWorkspace(tester);
        await _expandSheetToFull(tester);

        await _scrollSheetTo(tester, find.byType(ComparisonTable));
        expect(find.text('Perbandingan Metode (B1–B3)'), findsOneWidget);
        expect(find.byType(ComparisonTable), findsOneWidget);
        expect(find.byKey(const ValueKey('vehicles-used-0')), findsOneWidget);

        final methodDropdown =
            find.byType(DropdownButtonFormField<MethodChoice>);
        await _scrollSheetTo(tester, methodDropdown, delta: -240);
        await tester.tap(methodDropdown);
        await tester.pump(const Duration(milliseconds: 250));
        await tester.tap(find.text('B1 Greedy').last);
        await tester.pump(const Duration(milliseconds: 200));

        await _scrollSheetTo(tester, find.text('Terapkan & Hitung'));
        await tester.tap(find.text('Terapkan & Hitung'));
        await _waitForScenario(tester);

        expect(find.byKey(const ValueKey('safe-percent')), findsOneWidget);
        expect(find.text('Sedang menghitung…'), findsNothing);
      },
    );

    testWidgets(
      '8. Memilih dataset sintetis 20 sekolah menampilkan lencana Data sintetis',
      (tester) async {
        await _pumpWorkspace(tester);
        await _expandSheetToFull(tester);

        final datasetDropdown =
            find.byType(DropdownButtonFormField<DatasetChoice>);
        await _scrollSheetTo(tester, datasetDropdown);
        await tester.tap(datasetDropdown);
        await tester.pump(const Duration(milliseconds: 250));
        await tester.tap(find.text('Sintetis (20 sekolah)').last);
        await tester.pump(const Duration(milliseconds: 200));

        await _scrollSheetTo(tester, find.text('Terapkan & Hitung'));
        await tester.tap(find.text('Terapkan & Hitung'));
        await _waitForScenario(tester);

        expect(find.text('20 Sintetis'), findsOneWidget);
        expect(find.text('Data sintetis'), findsOneWidget);
        expect(find.text('Sedang menghitung…'), findsNothing);

        final mapView = tester.widget<MbgMapView>(find.byType(MbgMapView));
        expect(mapView.isSynthetic, isTrue);
      },
    );
  });
}
