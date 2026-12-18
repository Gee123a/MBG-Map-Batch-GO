import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/app/input_selection.dart';
import 'package:mbg_map_batch_go/app/screens/input_screen.dart';
import 'package:mbg_map_batch_go/data/data.dart';

void main() {
  Future<void> pumpInput(WidgetTester tester, ValueChanged<InputSelection> onSubmit) {
    return tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: InputScreen(onSubmit: onSubmit)),
      ),
    );
  }

  testWidgets('submitting defaults sends the default selection', (tester) async {
    InputSelection? sent;
    await pumpInput(tester, (s) => sent = s);

    await tester.tap(find.text('Jalankan'));
    await tester.pump();

    expect(sent, isNotNull);
    expect(sent!.dataset, DatasetChoice.real6);
    expect(sent!.method, MethodChoice.b1Greedy);
    expect(sent!.config.vehicleCount, 3);
    expect(sent!.config.vehicleCapacity, 1100);
    expect(sent!.config.isTrafficJam, isFalse);
    expect(sent!.config.menuType, MenuType.normal);
    expect(sent!.config.temperatureLevel, TemperatureLevel.hot);
  });

  testWidgets('invalid capacity shows an error and does not submit', (tester) async {
    InputSelection? sent;
    await pumpInput(tester, (s) => sent = s);

    await tester.enterText(find.widgetWithText(TextFormField, '1100'), '0');
    await tester.tap(find.text('Jalankan'));
    await tester.pump();

    expect(find.text('Kapasitas harus lebih dari 0'), findsOneWidget);
    expect(sent, isNull);
  });

  testWidgets('zero vehicles shows an error and does not submit', (tester) async {
    InputSelection? sent;
    await pumpInput(tester, (s) => sent = s);

    await tester.enterText(find.widgetWithText(TextFormField, '3'), '0');
    await tester.tap(find.text('Jalankan'));
    await tester.pump();

    expect(find.text('Minimal 1 kendaraan'), findsOneWidget);
    expect(sent, isNull);
  });

  test('validation helpers', () {
    expect(InputValidation.vehicleCount(null), isNotNull);
    expect(InputValidation.vehicleCount(1), isNull);
    expect(InputValidation.vehicleCapacity(0), isNotNull);
    expect(InputValidation.vehicleCapacity(1), isNull);
  });

  test('only the integrated method is unavailable', () {
    expect(MethodChoice.integrated.isAvailable, isFalse);
    expect(MethodChoice.b1Greedy.isAvailable, isTrue);
    expect(MethodChoice.b2SaDistance.isAvailable, isTrue);
    expect(MethodChoice.b3RouteThenSchedule.isAvailable, isTrue);
  });
}
