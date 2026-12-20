// Step 2 (UX audit): tangkap layar Input, Peta, Hasil sebagai PNG.
// Jalankan dari root repo:
//   flutter test docs/ux-audit/capture_screens_test.dart --update-goldens
// Hasil: docs/ux-audit/screenshots/*.png. Ukuran 390x844 (kira-kira iPhone 14).
// Tile peta dan OSRM gagal di lingkungan uji; layar tetap dirender dengan garis lurus.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/app/app_shell.dart';

Future<void> _loadFonts() async {
  const sdk = '/Users/mynamegee/development/flutter/bin/cache/artifacts/material_fonts';
  final roboto = FontLoader('Roboto')
    ..addFont(Future.value(ByteData.sublistView(File('$sdk/Roboto-Regular.ttf').readAsBytesSync())))
    ..addFont(Future.value(ByteData.sublistView(File('$sdk/Roboto-Medium.ttf').readAsBytesSync())))
    ..addFont(Future.value(ByteData.sublistView(File('$sdk/Roboto-Bold.ttf').readAsBytesSync())));
  final icons = FontLoader('MaterialIcons')
    ..addFont(Future.value(ByteData.sublistView(File('$sdk/MaterialIcons-Regular.otf').readAsBytesSync())));
  await roboto.load();
  await icons.load();
}

void main() {
  setUpAll(() async {
    await _loadFonts();
    // flutter_map memakai path_provider untuk cache tile; beri folder sementara.
    final tmp = Directory.systemTemp.createTempSync('ux_audit_').path;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (_) async => tmp,
    );
  });

  testWidgets('capture Input, Peta, Hasil', (tester) async {
    tester.view.physicalSize = const Size(390 * 3, 844 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(fontFamily: 'Roboto'),
        home: const AppShell(),
      ),
    );
    await tester.pump();
    await expectLater(find.byType(AppShell), matchesGoldenFile('screenshots/1-input.png'));

    await tester.scrollUntilVisible(
      find.text('Jalankan'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Jalankan'));
    // Tunggu skenario dan garis rute selesai (indikator memuat hilang).
    for (var i = 0; i < 120; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 250)));
      await tester.pump(const Duration(milliseconds: 100));
      if (find.byKey(const ValueKey('map-caption')).evaluate().isNotEmpty &&
          find.byType(CircularProgressIndicator).evaluate().isEmpty) {
        break;
      }
    }
    await tester.pump(const Duration(milliseconds: 300));
    await expectLater(find.byType(AppShell), matchesGoldenFile('screenshots/2-peta.png'));

    await tester.tap(find.text('Hasil'));
    await tester.pump(const Duration(milliseconds: 300));
    await expectLater(find.byType(AppShell), matchesGoldenFile('screenshots/3-hasil.png'));
  });
}
