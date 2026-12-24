import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/app/app_shell.dart';
import 'package:mbg_map_batch_go/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('MyApp launches AppShell on the MapFirstWorkspace', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(AppShell), findsOneWidget);
    expect(find.byKey(const ValueKey('screen-map-first')), findsOneWidget);
  });
}
