import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/app/input_selection.dart';
import 'package:mbg_map_batch_go/app/screens/map_first_workspace.dart';
import 'package:mbg_map_batch_go/app/screens/result_parts.dart';
import 'package:mbg_map_batch_go/data/data.dart';
import 'package:mbg_map_batch_go/map/map.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

const _testFontFamily = 'TestSans';
const _pathProviderChannel = MethodChannel('plugins.flutter.io/path_provider');
String? _loadedFontFamily;
Directory? _tempCacheDir;

/// Stub `path_provider` agar tile caching `flutter_map` tidak melempar
/// `MissingPluginException` saat widget test berjalan tanpa plugin native.
void _mockPathProvider() {
  final dir = Directory.systemTemp.createTempSync('mbg_map_test_cache_');
  _tempCacheDir = dir;
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(_pathProviderChannel, (MethodCall call) async {
        switch (call.method) {
          case 'getApplicationCacheDirectory':
          case 'getTemporaryDirectory':
          case 'getApplicationDocumentsDirectory':
          case 'getApplicationSupportDirectory':
            return dir.path;
          default:
            return null;
        }
      });
}

void _unmockPathProvider() {
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(_pathProviderChannel, null);
  final dir = _tempCacheDir;
  _tempCacheDir = null;
  if (dir != null && dir.existsSync()) {
    dir.deleteSync(recursive: true);
  }
}

/// Memuat font proporsional dari sistem (Arial di macOS / DejaVu/Liberation di
/// Linux) agar widget test tidak memakai font kotak Ahem yang memicu overflow
/// palsu. Aman dilewati jika tidak ada font sistem yang cocok.
Future<void> _loadProportionalTestFont() async {
  const candidates = [
    '/System/Library/Fonts/Supplemental/Arial.ttf',
    '/Library/Fonts/Arial.ttf',
    '/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf',
    '/usr/share/fonts/truetype/liberation/LiberationSans-Regular.ttf',
  ];
  for (final path in candidates) {
    final file = File(path);
    if (file.existsSync()) {
      final bytes = file.readAsBytesSync();
      final loader = FontLoader(_testFontFamily)
        ..addFont(Future.value(ByteData.sublistView(bytes)));
      await loader.load();
      _loadedFontFamily = _testFontFamily;
      return;
    }
  }
}

/// Menunggu FutureBuilder skenario & rute OSRM selesai.
///
/// `ScenarioRunner.run` memuat asset lewat `rootBundle.loadString` (I/O nyata),
/// jadi kita perlu `tester.runAsync` agar event loop nyata sempat menyelesaikan
/// future tersebut di dalam `testWidgets`.
Future<void> _waitForScenario(WidgetTester tester) async {
  // Let pending setState / FutureBuilder frames start before polling.
  await tester.pump();
  for (var i = 0; i < 150; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 25)),
    );
    await tester.pump(const Duration(milliseconds: 50));

    final stillRunning =
        find.text('Sedang menghitung…').evaluate().isNotEmpty ||
        find.byType(CircularProgressIndicator).evaluate().isNotEmpty;
    final mapFinder = find.byType(MbgMapView);
    final mapReady =
        mapFinder.evaluate().isNotEmpty &&
        tester.widget<MbgMapView>(mapFinder).onSchoolTap != null;

    if (!stillRunning && mapReady) {
      await tester.pump(const Duration(milliseconds: 250));
      return;
    }
  }
  fail('Timed out waiting for ScenarioRunner & MbgMapView to finish loading.');
}

/// Menggulir bottom sheet kembali ke posisi paling atas agar ringkasan KPI
/// dan banner peringatan ter-mount ulang di viewport.
Future<void> _scrollSheetToTop(WidgetTester tester) async {
  final sheetScrollable = find
      .descendant(
        of: find.byType(DraggableScrollableSheet),
        matching: find.byType(Scrollable),
      )
      .first;
  final position = tester.state<ScrollableState>(sheetScrollable).position;
  // Isi di atas layar bisa bertambah tinggi (20 sekolah), lalu ListView
  // menggeser balik offset setelah lompatan pertama. Ulangi sampai di atas.
  for (var i = 0; i < 5; i++) {
    position.jumpTo(0);
    await tester.pump(const Duration(milliseconds: 150));
    if (position.pixels == 0) return;
  }
  fail('Bottom sheet tidak sampai ke posisi teratas.');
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
    MaterialApp(
      theme: ThemeData(fontFamily: _loadedFontFamily),
      home: MapFirstWorkspace(osrm: osrm),
    ),
  );
  await _waitForScenario(tester);
}

/// Membuka MapFirstWorkspace di layar 360×780 dengan textScaler 2.0.
Future<void> _pumpLargeText360(WidgetTester tester) async {
  tester.view.physicalSize = const Size(360, 780);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final osrm = _StubOsrmRouteService();
  addTearDown(osrm.close);

  await tester.pumpWidget(
    MaterialApp(
      theme: ThemeData(fontFamily: _loadedFontFamily),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: const TextScaler.linear(2.0)),
        child: child!,
      ),
      home: MapFirstWorkspace(osrm: osrm),
    ),
  );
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
  await tester.scrollUntilVisible(finder, delta, scrollable: sheetScrollable);
  await tester.pump(const Duration(milliseconds: 100));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    _mockPathProvider();
    await _loadProportionalTestFont();
  });

  tearDownAll(() {
    _unmockPathProvider();
  });

  setUp(() {
    // Clear cached asset Futures from previous testWidgets zones.
    rootBundle.clear();
    SharedPreferences.setMockInitialValues({});
  });

  group('Persona: Operator Dapur (perencanaan harian)', () {
    testWidgets(
      '1. Launch default 3x800 menampilkan peta tanpa legenda & tanpa peringatan kapasitas',
      (tester) async {
        await _pumpWorkspace(tester);

        expect(find.byKey(const ValueKey('screen-map-first')), findsOneWidget);
        expect(find.byKey(const ValueKey('top-param-bar')), findsOneWidget);
        expect(find.text('6 Sekolah'), findsOneWidget);
        expect(find.text('3×800'), findsOneWidget);
        expect(find.text('Panas'), findsWidgets);
        expect(find.text('Lancar'), findsWidgets);

        final mapView = tester.widget<MbgMapView>(find.byType(MbgMapView));
        expect(mapView.showLegend, isFalse);

        expect(find.byKey(const ValueKey('safe-percent')), findsOneWidget);
        expect(find.byKey(const ValueKey('capacity-warning')), findsNothing);
        expect(find.byKey(const ValueKey('overload-warning')), findsNothing);
        expect(find.textContaining('Kapasitas 1600'), findsNothing);
      },
    );

    testWidgets(
      '1b. Kartu kendaraan menampilkan muatan, dan rute dimasak bergantian',
      (tester) async {
        await _pumpWorkspace(tester);
        await _expandSheetToFull(tester);
        await _scrollSheetTo(
          tester,
          find.byKey(const ValueKey('kitchen-assumption')),
        );
        expect(find.textContaining('1000 porsi per jam'), findsOneWidget);
        await _scrollSheetTo(tester, find.textContaining('Muatan ').first);
        expect(
          find.textContaining(RegExp(r'^Muatan \d+/800 porsi$')),
          findsWidgets,
        );

        await _scrollSheetTo(tester, find.byKey(const ValueKey('compute-time')));
        expect(find.textContaining(RegExp(r'\d+\.\d\d detik')), findsOneWidget);
      },
    );

    testWidgets(
      '1c. Tombol hitung nonaktif selama hitungan berjalan',
      (tester) async {
        await _pumpWorkspace(tester);
        await _expandSheetToFull(tester);
        final apply = find.widgetWithText(FilledButton, 'Terapkan & Hitung');
        await _scrollSheetTo(tester, apply);

        await tester.tap(apply);
        await tester.pump();
        final busy = find.widgetWithText(FilledButton, 'Sedang menghitung…');
        expect(busy, findsOneWidget);
        expect(tester.widget<FilledButton>(busy).onPressed, isNull);

        await _waitForScenario(tester);
        expect(find.text('Sedang menghitung…'), findsNothing);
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
        expect(find.textContaining(targetSchool.name), findsWidgets);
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
      '4. Armada 2x800 memunculkan peringatan kapasitas; preset 1100 Jumbo menghapusnya',
      (tester) async {
        await _pumpWorkspace(tester);
        expect(find.byKey(const ValueKey('capacity-warning')), findsNothing);

        await _expandSheetToFull(tester);
        await _scrollSheetTo(tester, find.byTooltip('Kurangi kendaraan'));
        await tester.tap(find.byTooltip('Kurangi kendaraan'));
        await tester.pump(const Duration(milliseconds: 100));

        await _scrollSheetTo(tester, find.text('Terapkan & Hitung'));
        await tester.tap(find.text('Terapkan & Hitung'));
        await _waitForScenario(tester);
        await _scrollSheetToTop(tester);

        expect(find.text('2×800'), findsOneWidget);
        expect(find.byKey(const ValueKey('capacity-warning')), findsOneWidget);
        expect(find.byKey(const ValueKey('overload-warning')), findsNothing);
        expect(
          find.textContaining(
            'Kapasitas 1600 < 1920 porsi (kurang 320 porsi).',
          ),
          findsOneWidget,
        );

        // Alur demo: pilih preset 1100 Jumbo, peringatan kapasitas hilang.
        await _expandSheetToFull(tester);
        await _scrollSheetTo(tester, find.text('1100 Jumbo'));
        await tester.tap(find.text('1100 Jumbo'));
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.text('2200 / 1920 porsi (Cukup)'), findsOneWidget);

        await _scrollSheetTo(tester, find.text('Terapkan & Hitung'));
        await tester.tap(find.text('Terapkan & Hitung'));
        await _waitForScenario(tester);
        await _scrollSheetToTop(tester);

        expect(find.text('2×1100'), findsOneWidget);
        expect(find.byKey(const ValueKey('capacity-warning')), findsNothing);
        expect(find.byKey(const ValueKey('overload-warning')), findsNothing);
      },
    );

    testWidgets(
      '4b. Satu sekolah melebihi muatan satu kendaraan memunculkan peringatan walau total cukup',
      (tester) async {
        await _pumpWorkspace(tester);
        await _expandSheetToFull(tester);

        // 5x400 = 2000 cukup untuk 1920 porsi, tapi satu sekolah butuh 450.
        final vehicles = find.widgetWithText(TextFormField, '3');
        await _scrollSheetTo(tester, vehicles);
        await tester.enterText(vehicles, '5');
        final capacity = find.widgetWithText(TextFormField, '800');
        await _scrollSheetTo(tester, capacity);
        await tester.enterText(capacity, '400');
        await tester.pump(const Duration(milliseconds: 100));

        await _scrollSheetTo(tester, find.text('Terapkan & Hitung'));
        await tester.tap(find.text('Terapkan & Hitung'));
        await _waitForScenario(tester);
        await _scrollSheetToTop(tester);

        expect(find.text('5×400'), findsOneWidget);
        expect(find.byKey(const ValueKey('overload-warning')), findsOneWidget);
        expect(find.byKey(const ValueKey('capacity-warning')), findsNothing);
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

        final vehicleField = find.byType(TextFormField).first;
        await _scrollSheetTo(tester, vehicleField, delta: -240);
        await tester.enterText(vehicleField, '0');
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.text('Minimal 1 kendaraan'), findsOneWidget);

        await _scrollSheetTo(tester, find.text('Terapkan & Hitung'));
        await tester.tap(find.text('Terapkan & Hitung'));
        await tester.pump(const Duration(milliseconds: 150));

        // Konfigurasi aktif tidak berubah karena validasi gagal.
        expect(find.text('3×800'), findsOneWidget);
      },
    );

    testWidgets(
      '6. Mengubah armada 4x800 + Macet + Telur/Santan + Suhu ruang menghitung ulang',
      (tester) async {
        await _pumpWorkspace(tester);
        await _expandSheetToFull(tester);

        await _scrollSheetTo(tester, find.byTooltip('Tambah kendaraan'));
        await tester.tap(find.byTooltip('Tambah kendaraan'));
        await tester.pump(const Duration(milliseconds: 100));

        await _scrollSheetTo(tester, find.text('Suhu ruang'));
        await tester.tap(find.text('Suhu ruang'));
        await tester.pump(const Duration(milliseconds: 50));

        await _scrollSheetTo(tester, find.text('Telur/Santan'));
        await tester.tap(find.text('Telur/Santan'));
        await tester.pump(const Duration(milliseconds: 50));

        await _scrollSheetTo(tester, find.text('Macet'));
        await tester.tap(find.text('Macet'));
        await tester.pump(const Duration(milliseconds: 50));

        await _scrollSheetTo(tester, find.text('Terapkan & Hitung'));
        await tester.tap(find.text('Terapkan & Hitung'));
        await _waitForScenario(tester);
        await _scrollSheetToTop(tester);

        expect(find.text('4×800'), findsOneWidget);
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

        final methodDropdown = find.byType(
          DropdownButtonFormField<MethodChoice>,
        );
        await _scrollSheetTo(tester, methodDropdown, delta: -240);
        await tester.tap(methodDropdown);
        await tester.pump(const Duration(milliseconds: 250));
        await tester.tap(find.text('B1 Greedy').last);
        await tester.pump(const Duration(milliseconds: 200));

        await _scrollSheetTo(tester, find.text('Terapkan & Hitung'));
        await tester.tap(find.text('Terapkan & Hitung'));
        await _waitForScenario(tester);
        await _scrollSheetToTop(tester);

        expect(find.byKey(const ValueKey('safe-percent')), findsOneWidget);
        expect(find.text('Sedang menghitung…'), findsNothing);
      },
    );

    testWidgets(
      '8. Memilih dataset sintetis 20 sekolah menampilkan lencana Data sintetis',
      (tester) async {
        await _pumpWorkspace(tester);
        await _expandSheetToFull(tester);

        final datasetDropdown = find.byType(
          DropdownButtonFormField<DatasetChoice>,
        );
        await _scrollSheetTo(tester, datasetDropdown);
        await tester.tap(datasetDropdown);
        await tester.pump(const Duration(milliseconds: 250));
        await tester.tap(find.text('Sintetis (20 sekolah)').last);
        await tester.pump(const Duration(milliseconds: 200));

        await _scrollSheetTo(tester, find.text('Terapkan & Hitung'));
        await tester.tap(find.text('Terapkan & Hitung'));
        await _waitForScenario(tester);
        await _scrollSheetToTop(tester);

        expect(find.text('20 Sintetis'), findsOneWidget);
        expect(find.text('Data sintetis'), findsOneWidget);
        expect(find.text('Sedang menghitung…'), findsNothing);

        final mapView = tester.widget<MbgMapView>(find.byType(MbgMapView));
        expect(mapView.isSynthetic, isTrue);
      },
    );
  });

  group('Ketahanan tata letak & status gagal', () {
    testWidgets('9. Pil filter kendaraan punya target sentuh minimal 44 dp', (
      tester,
    ) async {
      await _pumpWorkspace(tester);

      final pill = find
          .ancestor(of: find.text('Semua'), matching: find.byType(InkWell))
          .first;
      expect(tester.getSize(pill).height, greaterThanOrEqualTo(44));

      // Chip di bilah atas bukan tombol terpisah; seluruh bilah satu target.
      final topBar = find.byKey(const ValueKey('top-param-bar'));
      expect(tester.getSize(topBar).height, greaterThanOrEqualTo(44));
    });

    testWidgets(
      '10a. Status memuat di 360 dp dan textScaler 2.0 tidak overflow',
      (tester) async {
        // Asset tidak pernah selesai dimuat, jadi layar tetap di status memuat.
        final pending = Completer<ByteData?>();
        tester.binding.defaultBinaryMessenger.setMockMessageHandler(
          'flutter/assets',
          (_) => pending.future,
        );
        addTearDown(
          () => tester.binding.defaultBinaryMessenger.setMockMessageHandler(
            'flutter/assets',
            null,
          ),
        );
        await _pumpLargeText360(tester);
        await tester.pump(const Duration(milliseconds: 100));

        expect(find.text('Menghitung rute dan jadwal…'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('10b. Hasil di 360 dp dan textScaler 2.0 tidak overflow', (
      tester,
    ) async {
      await _pumpLargeText360(tester);
      await _waitForScenario(tester);
      expect(find.byKey(const ValueKey('safe-percent')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      '11. Saat skenario gagal, editor parameter tetap bisa dipakai',
      (tester) async {
        // Semua asset gagal dimuat, jadi ScenarioRunner.run melempar error.
        tester.binding.defaultBinaryMessenger.setMockMessageHandler(
          'flutter/assets',
          (_) async => null,
        );
        addTearDown(
          () => tester.binding.defaultBinaryMessenger.setMockMessageHandler(
            'flutter/assets',
            null,
          ),
        );
        tester.view.physicalSize = const Size(412, 915);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final osrm = _StubOsrmRouteService();
        addTearDown(osrm.close);

        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData(fontFamily: _loadedFontFamily),
            home: MapFirstWorkspace(osrm: osrm),
          ),
        );
        for (
          var i = 0;
          i < 100 && find.text('Coba lagi').evaluate().isEmpty;
          i++
        ) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 20)),
          );
          await tester.pump(const Duration(milliseconds: 50));
        }

        expect(find.text('Coba lagi'), findsOneWidget);
        await _expandSheetToFull(tester);
        await _scrollSheetTo(tester, find.text('Terapkan & Hitung'));
        expect(find.text('Terapkan & Hitung'), findsOneWidget);
        // Total porsi belum diketahui, jadi pratinjau kapasitas disembunyikan.
        expect(find.textContaining('porsi (Cukup)'), findsNothing);
        expect(find.textContaining('porsi (Kurang'), findsNothing);
      },
    );
  });
}
