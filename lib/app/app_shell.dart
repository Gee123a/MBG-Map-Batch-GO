import 'package:flutter/material.dart';

import 'input_selection.dart';
import 'scenario_run.dart';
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
  /// Satu future dipakai bersama oleh layar Peta dan Hasil supaya skenario
  /// hanya dijalankan sekali.
  Future<ScenarioRun>? _run;
  bool _running = false;
  int _index = 0;

  void _onSubmit(InputSelection selection) {
    final future = ScenarioRunner.run(selection);
    setState(() {
      _run = future;
      _running = true;
      _index = 1;
    });
    void done() {
      if (mounted) setState(() => _running = false);
    }
    future.then((_) => done(), onError: (Object _) => done());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          InputScreen(onSubmit: _onSubmit, busy: _running),
          MapScreen(run: _run),
          ResultScreen(run: _run),
        ],
      ),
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
