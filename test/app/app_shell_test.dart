import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/app/app_shell.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('AppShell launches MapFirstWorkspace with default 3x800 bar', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: AppShell()));
    await tester.pump();

    expect(find.byKey(const ValueKey('screen-map-first')), findsOneWidget);
    expect(find.byKey(const ValueKey('top-param-bar')), findsOneWidget);
    expect(find.text('6 Sekolah'), findsOneWidget);
    expect(find.text('3×800'), findsOneWidget);
  });
}
