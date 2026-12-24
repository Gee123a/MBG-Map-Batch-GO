import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/app/screens/map_first_workspace.dart';
import 'package:mbg_map_batch_go/map/map.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Mengalihkan semua HTTPS ke server lokal, jadi tes ini tidak menyentuh OSM.
class _LocalOnly extends HttpOverrides {
  _LocalOnly(this.port);
  final int port;

  @override
  HttpClient createHttpClient(SecurityContext? context) =>
      super.createHttpClient(context)
        ..connectionFactory = (_, _, _) =>
            Socket.startConnect(InternetAddress.loopbackIPv4, port);
}

class _StubOsrm extends OsrmRouteService {
  @override
  Future<List<MapVehicleRoute>> resolveRoutes({
    required depot,
    required List<MapVehicleRoute> routes,
  }) async => routes;
}

Future<Uint8List> _tilePng() async {
  final recorder = ui.PictureRecorder();
  Canvas(recorder).drawColor(Colors.green, BlendMode.src);
  final image = await recorder.endRecording().toImage(256, 256);
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  return data!.buffer.asUint8List();
}

void main() {
  // Socket sungguhan tidak jalan di jam palsu testWidgets biasa.
  LiveTestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({});

  testWidgets('peta tetap tampil saat hitungan selesai sebelum tile tiba', (
    tester,
  ) async {
    const channel = MethodChannel('plugins.flutter.io/path_provider');
    final cache = Directory.systemTemp.createTempSync('mbg_tile_test_');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (_) async => cache.path,
    );
    final png = await _tilePng();
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) async {
      await Future<void>.delayed(const Duration(milliseconds: 1500));
      request.response.headers.contentType = ContentType('image', 'png');
      request.response.headers.set('cache-control', 'max-age=60');
      request.response.add(png);
      await request.response.close().catchError((_) {});
    });
    HttpOverrides.global = _LocalOnly(server.port);
    addTearDown(() async {
      HttpOverrides.global = null;
      await server.close(force: true);
      cache.deleteSync(recursive: true);
    });

    await tester.pumpWidget(
      MaterialApp(home: MapFirstWorkspace(osrm: _StubOsrm())),
    );
    for (var i = 0; i < 25; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }

    final widths = tester
        .widgetList<RawImage>(find.byType(RawImage))
        .map((tile) => tile.image?.width)
        .toList();
    expect(widths, isNotEmpty);
    // Tile yang dibatalkan diganti gambar transparan 1x1: peta abu-abu.
    expect(widths, everyElement(256));
  });
}
