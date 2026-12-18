import 'package:flutter/material.dart';

import 'screens/input_screen.dart';
import 'screens/map_screen.dart';
import 'screens/result_screen.dart';

/// Kerangka 3 layar (Input, Peta, Hasil) dengan navigasi bawah.
///
/// Dipasang di `main.dart` sebagai `home: const AppShell()`.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  static const _screens = <Widget>[
    InputScreen(),
    MapScreen(),
    ResultScreen(),
  ];

  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.edit_note),
            label: 'Input',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            label: 'Peta',
          ),
          NavigationDestination(
            icon: Icon(Icons.table_chart_outlined),
            label: 'Hasil',
          ),
        ],
      ),
    );
  }
}
