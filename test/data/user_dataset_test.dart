import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/baselines/baselines.dart';
import 'package:mbg_map_batch_go/data/data.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _depot = School(
  id: kDepotId,
  name: 'Dapur Uji',
  lat: -7.3335,
  lng: 112.7355,
  portionCount: 0,
  serveTimeMin: 0,
  isSynthetic: false,
);

School _school({
  String id = 'user_school_1',
  String name = 'SDN Uji',
  double lat = -7.32,
  double lng = 112.74,
  int portions = 200,
  int serve = 690,
}) => School(
  id: id,
  name: name,
  lat: lat,
  lng: lng,
  portionCount: portions,
  serveTimeMin: serve,
  isSynthetic: false,
);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('validasi isian', () {
    test('menolak isian kosong atau di luar batas', () {
      expect(UserDatasetValidation.name('  '), isNotNull);
      expect(UserDatasetValidation.lat(null), isNotNull);
      expect(UserDatasetValidation.lat(-90.1), isNotNull);
      expect(UserDatasetValidation.lat(double.nan), isNotNull);
      expect(UserDatasetValidation.lng(180.1), isNotNull);
      expect(UserDatasetValidation.portionCount(0), isNotNull);
      expect(UserDatasetValidation.portionCount(5001), isNotNull);
      expect(UserDatasetValidation.name('a' * 81), isNotNull);
      expect(UserDatasetValidation.serveTimeMin(null), isNotNull);
      expect(UserDatasetValidation.serveTimeMin(299), isNotNull);
      expect(UserDatasetValidation.serveTimeMin(1201), isNotNull);
    });

    test('menerima isian yang benar, termasuk nilai batas', () {
      expect(UserDatasetValidation.name('a' * 80), isNull);
      expect(UserDatasetValidation.lat(-90), isNull);
      expect(UserDatasetValidation.lng(180), isNull);
      expect(UserDatasetValidation.portionCount(1), isNull);
      expect(UserDatasetValidation.portionCount(5000), isNull);
      expect(UserDatasetValidation.serveTimeMin(300), isNull);
      expect(UserDatasetValidation.serveTimeMin(1200), isNull);
    });
  });

  group('validasi dataset', () {
    String? check(List<School> schools) =>
        UserDatasetValidation.dataset(_depot, schools);
    List<School> many(int n) => [
      for (var i = 0; i < n; i++) _school(id: 'user_school_$i'),
    ];

    test('perlu 1 sampai $kMaxUserSchools sekolah', () {
      expect(check([]), contains('minimal 1'));
      expect(check(many(kMaxUserSchools)), isNull);
      expect(check(many(kMaxUserSchools + 1)), contains('Maksimal'));
    });

    test('menolak id ganda dan id dapur', () {
      expect(check([_school(), _school()]), contains('dua kali'));
      expect(check([_school(id: kDepotId)]), contains('dua kali'));
    });

    test('menangkap koordinat salah ketik', () {
      expect(check([_school(lat: 7.32)]), contains('periksa koordinatnya'));
      expect(
        check([_school(lat: _depot.lat, lng: _depot.lng)]),
        contains('sama dengan dapur'),
      );
    });

    test('constructor menolak data yang tidak valid', () {
      expect(
        () => UserDataset(depot: _depot, schools: [_school(portions: 0)]),
        throwsFormatException,
      );
    });
  });

  test('id sekolah baru tidak pernah bentrok', () {
    expect(UserDataset.nextSchoolId([]), 'user_school_1');
    expect(
      UserDataset.nextSchoolId([_school(), _school(id: 'user_school_3')]),
      'user_school_2',
    );
  });

  test('6 sekolah nyata lolos validasi, jadi bisa jadi isian awal form', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final real = await MbgDataLoader.loadDataset();
    expect(UserDatasetValidation.dataset(real.depot, real.schools), isNull);
  });

  group('penyimpanan', () {
    test('menyimpan, memuat, dan menghapus', () async {
      expect(await UserDatasetStore.load(), isNull);

      final data = UserDataset(depot: _depot, schools: [_school()]);
      await UserDatasetStore.save(data);
      expect((await UserDatasetStore.load())!.toJson(), data.toJson());

      await UserDatasetStore.clear();
      expect(await UserDatasetStore.load(), isNull);
    });

    test('data rusak dianggap belum ada', () async {
      for (final raw in ['bukan json', '[]', '{}', '{"depot":{},"schools":[]}']) {
        SharedPreferences.setMockInitialValues({
          UserDatasetStore.storageKey: raw,
        });
        expect(await UserDatasetStore.load(), isNull, reason: raw);
      }
    });
  });

  test('dataset pengguna bisa langsung dihitung', () {
    final data = UserDataset(
      depot: _depot,
      schools: [
        _school(),
        _school(id: 'user_school_2', lat: -7.34, serve: 720),
      ],
    ).toMbgDataset();

    expect(data.matrix.locationIds, [kDepotId, 'user_school_1', 'user_school_2']);
    expect(data.matrix.durationMin(kDepotId, 'user_school_1'), greaterThan(0));

    final result = B1GreedyBaseline.solve(
      dataset: data,
      config: const ScenarioConfig(
        vehicleCount: 1,
        vehicleCapacity: 800,
        isTrafficJam: false,
        menuType: MenuType.normal,
        temperatureLevel: TemperatureLevel.hot,
      ),
    );
    expect(result.routes.expand((r) => r).length, 2);
  });
}
