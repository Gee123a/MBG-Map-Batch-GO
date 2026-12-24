import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/app/input_selection.dart';
import 'package:mbg_map_batch_go/app/scenario_run.dart';
import 'package:mbg_map_batch_go/app/screens/map_first_workspace.dart';
import 'package:mbg_map_batch_go/app/screens/school_form_sheets.dart';
import 'package:mbg_map_batch_go/data/data.dart';
import 'package:mbg_map_batch_go/map/map.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _NoopOsrm extends OsrmRouteService {
  @override
  Future<List<MapVehicleRoute>> resolveRoutes({
    required School depot,
    required List<MapVehicleRoute> routes,
  }) async =>
      routes;
}

const _pathProviderChannel = MethodChannel('plugins.flutter.io/path_provider');
Directory? _tempCacheDir;

void _mockPathProvider() {
  final dir = Directory.systemTemp.createTempSync('mbg_school_form_test_');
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

void _usePhoneViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(412, 915);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Future<void> _pumpModal(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
}

Future<void> _waitForWorkspace(WidgetTester tester) async {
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
      await tester.pump(const Duration(milliseconds: 200));
      return;
    }
  }
  fail('Timed out waiting for MapFirstWorkspace.');
}

const _depotUji = School(
  id: kDepotId,
  name: 'Dapur Uji',
  lat: -7.3335,
  lng: 112.7355,
  portionCount: 0,
  serveTimeMin: 0,
  isSynthetic: false,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(_mockPathProvider);
  tearDownAll(_unmockPathProvider);

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    // Future aset yang dibuat di jam palsu tes sebelumnya tidak pernah selesai.
    rootBundle.clear();
  });

  testWidgets('opens Dapur & sekolah from chip, adds school with trimmed name, and applies',
      (tester) async {
    _usePhoneViewport(tester);
    final osrm = _NoopOsrm();
    addTearDown(osrm.close);
    await tester.pumpWidget(
      MaterialApp(
        home: MapFirstWorkspace(osrm: osrm),
      ),
    );
    await _waitForWorkspace(tester);

    // Tap "6 Sekolah" chip at top-left.
    await tester.tap(find.byKey(const ValueKey('dataset-chip-button')));
    await _pumpModal(tester);

    expect(find.text('Dapur & sekolah'), findsOneWidget);
    expect(find.text('6 sekolah'), findsOneWidget);

    // Tap "+ Tambah sekolah".
    await tester.tap(find.byKey(const ValueKey('add-school-button')));
    await _pumpModal(tester);

    expect(find.text('Tambah sekolah'), findsWidgets);

    await tester.enterText(
      find.byKey(const ValueKey('school-name-field')),
      '  SD Contoh Baru  ',
    );
    await tester.ensureVisible(
      find.byKey(const ValueKey('school-location-field')),
    );
    await tester.enterText(
      find.byKey(const ValueKey('school-location-field')),
      '-7.3290, 112.7401',
    );
    await tester.pump();

    // Kolom yang belum disentuh belum boleh merah.
    expect(find.text('Porsi harus lebih dari 0'), findsNothing);

    // Live distance preview appears under Lokasi.
    expect(find.textContaining('km dari dapur'), findsOneWidget);

    await tester.ensureVisible(
      find.byKey(const ValueKey('school-portions-field')),
    );
    await tester.enterText(
      find.byKey(const ValueKey('school-portions-field')),
      '300',
    );
    await tester.pump();

    await tester.ensureVisible(find.byKey(const ValueKey('save-school-button')));
    await tester.tap(find.byKey(const ValueKey('save-school-button')));
    await _pumpModal(tester);

    expect(find.text('7 sekolah'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('SD Contoh Baru'),
      120,
      scrollable: find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .last,
    );
    expect(find.text('SD Contoh Baru'), findsOneWidget);

    // Apply & recalculate.
    await tester.tap(find.byKey(const ValueKey('apply-user-dataset-button')));
    await _waitForWorkspace(tester);

    expect(find.text('7 Sekolah'), findsOneWidget);
    expect(find.text('Data pengguna · perkiraan jarak'), findsOneWidget);
    expect(find.text('Data sintetis'), findsNothing);

    final saved = await UserDatasetStore.load();
    expect(saved, isNotNull);
    expect(saved!.schools.length, 7);
    expect(saved.schools.last.name, 'SD Contoh Baru');
  });

  testWidgets('edits depot and school, and deletes school with confirmation',
      (tester) async {
    _usePhoneViewport(tester);
    final initial = await tester.runAsync(() => MbgDataLoader.loadDataset());
    final userInitial = UserDataset(
      depot: initial!.depot,
      schools: [
        for (final s in initial.schools)
          School(
            id: s.id,
            name: s.name,
            lat: s.lat,
            lng: s.lng,
            portionCount: s.portionCount,
            serveTimeMin: s.serveTimeMin,
            isSynthetic: false,
          ),
      ],
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => showSchoolListSheet(
                context,
                initialDataset: userInitial,
                totalCapacity: 2400,
              ),
              child: const Text('Buka'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Buka'));
    await _pumpModal(tester);

    // Edit depot name.
    await tester.tap(find.byKey(const ValueKey('depot-edit-card')));
    await _pumpModal(tester);

    await tester.enterText(
      find.byKey(const ValueKey('depot-name-field')),
      'Dapur Wonosari Baru',
    );
    await tester.tap(find.byKey(const ValueKey('save-depot-button')));
    await _pumpModal(tester);
    expect(find.text('Dapur Wonosari Baru'), findsOneWidget);

    // Edit first school, then delete it.
    await tester.tap(find.byKey(const ValueKey('school-row-sman10_sby')));
    await _pumpModal(tester);

    expect(find.text('Ubah sekolah'), findsOneWidget);
    await tester.enterText(
      find.byKey(const ValueKey('school-name-field')),
      'SMAN 10 Revisi',
    );
    await tester.ensureVisible(find.byKey(const ValueKey('save-school-button')));
    await tester.tap(find.byKey(const ValueKey('save-school-button')));
    await _pumpModal(tester);
    expect(find.text('SMAN 10 Revisi'), findsOneWidget);

    // Re-open and delete.
    await tester.tap(find.byKey(const ValueKey('school-row-sman10_sby')));
    await _pumpModal(tester);
    await tester.ensureVisible(find.byKey(const ValueKey('delete-school-button')));
    await tester.tap(find.byKey(const ValueKey('delete-school-button')));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Hapus sekolah?'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Hapus'));
    await _pumpModal(tester);

    expect(find.text('5 sekolah'), findsOneWidget);
    expect(find.text('SMAN 10 Revisi'), findsNothing);
  });

  testWidgets('shows validation errors under invalid fields and blocks delete on last school',
      (tester) async {
    _usePhoneViewport(tester);
    const onlySchool = School(
      id: 'user_school_1',
      name: 'Sekolah Satu',
      lat: -7.3204,
      lng: 112.7407,
      portionCount: 300,
      serveTimeMin: 720,
      isSynthetic: false,
    );
    final initial = UserDataset(depot: _depotUji, schools: const [onlySchool]);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => showSchoolListSheet(
                context,
                initialDataset: initial,
                totalCapacity: 2400,
              ),
              child: const Text('Buka'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Buka'));
    await _pumpModal(tester);

    // Try deleting the only school -> blocked with message.
    await tester.tap(find.byKey(const ValueKey('school-row-user_school_1')));
    await _pumpModal(tester);
    await tester.ensureVisible(find.byKey(const ValueKey('delete-school-button')));
    await tester.tap(find.byKey(const ValueKey('delete-school-button')));
    await tester.pump();
    expect(find.text('Minimal 1 sekolah harus tersisa'), findsOneWidget);

    // Invalid inputs -> errors appear under fields, sheet stays open.
    await tester.ensureVisible(find.byKey(const ValueKey('school-name-field')));
    await tester.enterText(find.byKey(const ValueKey('school-name-field')), '   ');
    await tester.ensureVisible(
      find.byKey(const ValueKey('school-location-field')),
    );
    await tester.enterText(
      find.byKey(const ValueKey('school-location-field')),
      '-7.3202, 12.7417',
    );
    await tester.pump();
    await tester.ensureVisible(
      find.byKey(const ValueKey('school-portions-field')),
    );
    await tester.tap(find.byKey(const ValueKey('school-portions-field')));
    await tester.pump();
    await tester.enterText(
      find.byKey(const ValueKey('school-portions-field')),
      '0',
    );
    await tester.pump();
    await tester.ensureVisible(find.byKey(const ValueKey('save-school-button')));
    await tester.tap(find.byKey(const ValueKey('save-school-button')));
    await tester.pump();

    expect(find.text('Nama wajib diisi'), findsOneWidget);
    expect(find.textContaining('km dari dapur, periksa koordinatnya'), findsOneWidget);
    expect(find.text('Porsi harus lebih dari 0'), findsOneWidget);
    expect(find.text('Ubah sekolah'), findsOneWidget);

    await tester.ensureVisible(
      find.byKey(const ValueKey('school-portions-field')),
    );
    await tester.enterText(
      find.byKey(const ValueKey('school-portions-field')),
      '300.5',
    );
    await tester.pump();
    expect(find.text('Porsi harus bilangan bulat'), findsOneWidget);

    // Same coordinates as depot -> specific error under Lokasi.
    await tester.ensureVisible(
      find.byKey(const ValueKey('school-location-field')),
    );
    await tester.enterText(
      find.byKey(const ValueKey('school-location-field')),
      '-7.3335, 112.7355',
    );
    await tester.pump();
    expect(find.text('Koordinatnya sama dengan dapur'), findsOneWidget);
  });

  testWidgets('menutup daftar tanpa Terapkan tidak menyimpan apa pun, dan sekolah ke-21 ditolak',
      (tester) async {
    _usePhoneViewport(tester);
    final initial = UserDataset(
      depot: _depotUji,
      schools: [
        for (var i = 1; i <= kMaxUserSchools; i++)
          School(
            id: 'user_school_$i',
            name: 'Sekolah $i',
            lat: -7.32 - i / 1000,
            lng: 112.74,
            portionCount: 100,
            serveTimeMin: 720,
            isSynthetic: false,
          ),
      ],
    );
    UserDataset? result;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () async => result = await showSchoolListSheet(
                context,
                initialDataset: initial,
                totalCapacity: 2400,
              ),
              child: const Text('Buka'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Buka'));
    await _pumpModal(tester);

    await tester.tap(find.byKey(const ValueKey('add-school-button')));
    await _pumpModal(tester);
    expect(find.text('Maksimal 20 sekolah'), findsOneWidget);
    expect(find.byKey(const ValueKey('school-name-field')), findsNothing);

    await tester.tap(find.byKey(const ValueKey('school-row-user_school_1')));
    await _pumpModal(tester);
    await tester.enterText(
      find.byKey(const ValueKey('school-name-field')),
      'Nama Diubah',
    );
    await tester.ensureVisible(find.byKey(const ValueKey('save-school-button')));
    await tester.tap(find.byKey(const ValueKey('save-school-button')));
    await _pumpModal(tester);
    expect(find.text('Nama Diubah'), findsOneWidget);

    await tester.tap(find.byTooltip('Tutup'));
    await _pumpModal(tester);
    expect(result, isNull);
    expect(await UserDatasetStore.load(), isNull);
  });

  testWidgets('daftar memakai parameter editor yang belum diterapkan, dan "Data pengguna" baru muncul setelah ada data',
      (tester) async {
    _usePhoneViewport(tester);
    final osrm = _NoopOsrm();
    addTearDown(osrm.close);
    await tester.pumpWidget(MaterialApp(home: MapFirstWorkspace(osrm: osrm)));
    await _waitForWorkspace(tester);

    final dropdown = find.byType(DropdownButtonFormField<DatasetChoice>);
    List<DatasetChoice?> choices() => tester
        .widget<DropdownButton<DatasetChoice>>(
          find.descendant(
            of: dropdown,
            matching: find.byType(DropdownButton<DatasetChoice>),
          ),
        )
        .items!
        .map((item) => item.value)
        .toList();
    Future<void> scrollTo(Finder finder) => tester.scrollUntilVisible(
      finder,
      200,
      scrollable: find
          .descendant(
            of: find.byType(DraggableScrollableSheet),
            matching: find.byType(Scrollable),
          )
          .first,
    );

    await tester.tap(find.byKey(const ValueKey('top-param-bar')));
    await _pumpModal(tester);
    await scrollTo(find.widgetWithText(TextFormField, '800'));
    await tester.enterText(find.widgetWithText(TextFormField, '800'), '1100');
    await tester.pump();
    final openList = find.byKey(const ValueKey('editor-open-school-list'));
    await scrollTo(openList);
    expect(choices(), isNot(contains(DatasetChoice.userCustom)));
    await tester.tap(openList);
    // Aset dibaca lewat I/O sungguhan sebelum daftar terbuka.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await _pumpModal(tester);
    expect(find.textContaining('/ 3300 porsi'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('apply-user-dataset-button')));
    await _pumpModal(tester);
    await _waitForWorkspace(tester);
    expect(find.text('3×1100'), findsOneWidget);
    await scrollTo(openList);
    expect(choices(), contains(DatasetChoice.userCustom));
  });

  testWidgets('dapur bisa pindah kota, dan peta ikut pindah', (tester) async {
    _usePhoneViewport(tester);
    final osrm = _NoopOsrm();
    addTearDown(osrm.close);
    await tester.pumpWidget(MaterialApp(home: MapFirstWorkspace(osrm: osrm)));
    await _waitForWorkspace(tester);
    await tester.tap(find.byKey(const ValueKey('dataset-chip-button')));
    await _pumpModal(tester);

    Future<void> tapKey(String key) async {
      final finder = find.byKey(ValueKey(key));
      await tester.ensureVisible(finder);
      await tester.tap(finder);
      await _pumpModal(tester);
    }

    Future<void> type(String key, String text) async {
      await tester.ensureVisible(find.byKey(ValueKey(key)));
      await tester.enterText(find.byKey(ValueKey(key)), text);
      await tester.pump();
    }

    await tapKey('depot-edit-card');
    await type('depot-location-field', '-6.2000, 106.8166');
    await tapKey('save-depot-button');
    expect(find.text('Ubah dapur'), findsNothing);

    // Sekolah lama masih di Surabaya: Terapkan menjelaskan apa yang salah.
    await tapKey('apply-user-dataset-button');
    expect(
      find.textContaining('km dari dapur, periksa koordinatnya'),
      findsOneWidget,
    );

    await tapKey('add-school-button');
    await type('school-name-field', 'SD Jakarta');
    await type('school-location-field', '-6.2100, 106.8200');
    await type('school-portions-field', '200');
    await tapKey('save-school-button');
    expect(find.text('7 sekolah'), findsOneWidget);

    for (var left = 6; left >= 1; left--) {
      await tester.tap(
        find
            .byWidgetPredicate(
              (w) =>
                  w.key is ValueKey<String> &&
                  (w.key! as ValueKey<String>).value.startsWith('school-row-'),
            )
            .first,
      );
      await _pumpModal(tester);
      await tapKey('delete-school-button');
      await tester.tap(find.widgetWithText(FilledButton, 'Hapus'));
      await _pumpModal(tester);
      expect(find.text('$left sekolah'), findsOneWidget);
    }

    await tapKey('apply-user-dataset-button');
    await _waitForWorkspace(tester);
    final saved = (await UserDatasetStore.load())!;
    expect(saved.depot.lat, -6.2);
    expect(saved.schools.single.name, 'SD Jakarta');
    final center = MapCamera.of(tester.element(find.byType(TileLayer))).center;
    expect(center.latitude, closeTo(-6.2, 1e-6));
    expect(center.longitude, closeTo(106.8166, 1e-6));
  });

  testWidgets('data tersimpan hanya diganti setelah dikonfirmasi',
      (tester) async {
    _usePhoneViewport(tester);
    await UserDatasetStore.save(
      UserDataset(
        depot: _depotUji,
        schools: const [
          School(
            id: 'user_school_1',
            name: 'Sekolah Lama',
            lat: -7.3204,
            lng: 112.7407,
            portionCount: 300,
            serveTimeMin: 720,
            isSynthetic: false,
          ),
        ],
      ),
    );
    final osrm = _NoopOsrm();
    addTearDown(osrm.close);
    await tester.pumpWidget(MaterialApp(home: MapFirstWorkspace(osrm: osrm)));
    await _waitForWorkspace(tester);

    await tester.tap(find.byKey(const ValueKey('dataset-chip-button')));
    await _pumpModal(tester);
    final apply = find.byKey(const ValueKey('apply-user-dataset-button'));
    await tester.tap(apply);
    await _pumpModal(tester);
    expect(find.text('Ganti data tersimpan?'), findsOneWidget);

    // Batal: kembali ke daftar, data lama utuh.
    await tester.tap(find.text('Batal'));
    await _pumpModal(tester);
    expect(find.text('Dapur & sekolah'), findsOneWidget);
    expect((await UserDatasetStore.load())!.schools.single.name, 'Sekolah Lama');

    await tester.tap(apply);
    await _pumpModal(tester);
    await tester.tap(find.text('Ganti'));
    await _pumpModal(tester);
    await _waitForWorkspace(tester);
    expect((await UserDatasetStore.load())!.schools.length, 6);

    // Data pengguna sudah aktif, jadi tidak ditanya lagi.
    await tester.tap(find.byKey(const ValueKey('dataset-chip-button')));
    await _pumpModal(tester);
    await tester.tap(apply);
    await _pumpModal(tester);
    expect(find.text('Ganti data tersimpan?'), findsNothing);
    await _waitForWorkspace(tester);
  });

  test('sekolah sintetis yang ikut diubah tetap diberi label sintetis', () async {
    await UserDatasetStore.save(
      UserDataset(
        depot: _depotUji,
        schools: SyntheticSchoolGenerator.generate(
          count: 10,
          depotLat: _depotUji.lat,
          depotLng: _depotUji.lng,
        ),
      ),
    );
    final run = await ScenarioRunner.run(
      const InputSelection(
        dataset: DatasetChoice.userCustom,
        method: MethodChoice.integrated,
        config: ScenarioConfig(
          vehicleCount: 3,
          vehicleCapacity: 800,
          isTrafficJam: false,
          menuType: MenuType.normal,
          temperatureLevel: TemperatureLevel.hot,
        ),
      ),
      annealingConfig: const AnnealingConfig(iterations: 200, seed: 42),
    );
    expect(run.isUserCustom, isTrue);
    expect(run.isSynthetic, isTrue);
  });

  test('ScenarioRunner falls back cleanly when UserDatasetStore.load() is null or corrupted',
      () async {
    SharedPreferences.setMockInitialValues({
      UserDatasetStore.storageKey: '{not valid json',
    });

    final run = await ScenarioRunner.run(
      const InputSelection(
        dataset: DatasetChoice.userCustom,
        method: MethodChoice.integrated,
        config: ScenarioConfig(
          vehicleCount: 3,
          vehicleCapacity: 800,
          isTrafficJam: false,
          menuType: MenuType.normal,
          temperatureLevel: TemperatureLevel.hot,
        ),
      ),
      annealingConfig: const AnnealingConfig(iterations: 200, seed: 42),
    );

    expect(run.dataset.schools.length, 6);
    expect(run.isUserCustom, isTrue);
    expect(run.isSynthetic, isFalse);
  });
}
