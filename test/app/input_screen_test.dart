import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/app/input_selection.dart';
import 'package:mbg_map_batch_go/app/screens/input_screen.dart';
import 'package:mbg_map_batch_go/data/data.dart';

/// Tombol Jalankan ada di bawah layar uji, jadi gulir dulu sampai terlihat.
Future<void> _tapJalankan(WidgetTester tester) async {
  await tester.scrollUntilVisible(
    find.text('Jalankan'),
    200,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.tap(find.text('Jalankan'));
}

void main() {
  Future<void> pumpInput(
    WidgetTester tester,
    ValueChanged<InputSelection> onSubmit,
  ) {
    return tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: InputScreen(onSubmit: onSubmit)),
      ),
    );
  }

  testWidgets('submitting defaults sends the default selection', (
    tester,
  ) async {
    InputSelection? sent;
    await pumpInput(tester, (s) => sent = s);

    await _tapJalankan(tester);
    await tester.pump();

    expect(sent, isNotNull);
    expect(sent!.dataset, DatasetChoice.real6);
    expect(sent!.method, MethodChoice.integrated);
    expect(sent!.config.vehicleCount, 3);
    expect(sent!.config.vehicleCapacity, 1100);
    expect(sent!.config.isTrafficJam, isFalse);
    expect(sent!.config.menuType, MenuType.normal);
    expect(sent!.config.temperatureLevel, TemperatureLevel.hot);
  });

  testWidgets('invalid capacity shows an error and does not submit', (
    tester,
  ) async {
    InputSelection? sent;
    await pumpInput(tester, (s) => sent = s);

    await tester.enterText(find.widgetWithText(TextFormField, '1100'), '0');
    await _tapJalankan(tester);
    await tester.pump();

    expect(find.text('Kapasitas harus lebih dari 0'), findsOneWidget);
    expect(sent, isNull);
  });

  testWidgets('zero vehicles shows an error and does not submit', (
    tester,
  ) async {
    InputSelection? sent;
    await pumpInput(tester, (s) => sent = s);

    await tester.enterText(find.widgetWithText(TextFormField, '3'), '0');
    await _tapJalankan(tester);
    await tester.pump();

    expect(find.text('Minimal 1 kendaraan'), findsOneWidget);
    expect(sent, isNull);
  });

  testWidgets('input screen has no overflow at 360dp width', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await pumpInput(tester, (_) {});
    await tester.pumpAndSettle();

    expect(find.text('Skenario'), findsOneWidget);
    expect(find.text('Kendaraan'), findsOneWidget);
    // Kartu Metode ada di bagian bawah dan belum terbangun; gulir dulu.
    await tester.drag(find.byType(ListView), const Offset(0, -600));
    await tester.pumpAndSettle();
    expect(find.text('Metode'), findsWidgets);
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
