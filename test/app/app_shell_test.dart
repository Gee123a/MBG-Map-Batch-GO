import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/app/app_shell.dart';

void main() {
  Future<void> pumpShell(WidgetTester tester) {
    return tester.pumpWidget(const MaterialApp(home: AppShell()));
  }

  int currentIndex(WidgetTester tester) {
    return tester
        .widget<NavigationBar>(find.byType(NavigationBar))
        .selectedIndex;
  }

  testWidgets('starts on the Input screen', (tester) async {
    await pumpShell(tester);

    expect(currentIndex(tester), 0);
    expect(find.byKey(const ValueKey('screen-input')), findsOneWidget);
  });

  testWidgets('tapping Peta and Hasil switches the visible screen', (
    tester,
  ) async {
    await pumpShell(tester);

    await tester.tap(find.text('Peta'));
    await tester.pumpAndSettle();
    expect(currentIndex(tester), 1);
    expect(tester.widget<IndexedStack>(find.byType(IndexedStack)).index, 1);

    await tester.tap(find.text('Hasil'));
    await tester.pumpAndSettle();
    expect(currentIndex(tester), 2);
    expect(tester.widget<IndexedStack>(find.byType(IndexedStack)).index, 2);

    await tester.tap(find.text('Input'));
    await tester.pumpAndSettle();
    expect(currentIndex(tester), 0);
  });
}
