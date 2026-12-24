import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mbg_map_batch_go/data/data.dart';
import 'package:mbg_map_batch_go/map/map.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';

import '../app_palette.dart';
import '../input_selection.dart';
import '../scenario_run.dart';
import 'result_parts.dart';
import 'school_form_sheets.dart';

/// Ruang kerja utama berbasis peta satu layar (Map-First Workspace).
///
/// Menggabungkan peta (`MbgMapView`), bilah parameter mengambang di atas, dan
/// bottom sheet tiga tingkat (ringkasan, jadwal timeline per kendaraan, serta
/// editor parameter & perbandingan B1-B3) tanpa memaksa alur tab 1-2-3.
class MapFirstWorkspace extends StatefulWidget {
  const MapFirstWorkspace({super.key, this.osrm});

  /// Layanan rute jalan (opsional untuk pengujian).
  final OsrmRouteService? osrm;

  @override
  State<MapFirstWorkspace> createState() => _MapFirstWorkspaceState();
}

class _MapFirstWorkspaceState extends State<MapFirstWorkspace> {
  static const double _peekSize = 0.25;
  static const double _halfSize = 0.56;
  static const double _fullSize = 0.90;

  final _sheetController = DraggableScrollableController();
  final _formKey = GlobalKey<FormState>();

  http.Client? _ownClient;
  late final OsrmRouteService _osrm;

  // Pilihan aktif yang sedang ditampilkan di peta dan jadwal.
  InputSelection _activeSelection = const InputSelection(
    dataset: DatasetChoice.real6,
    method: MethodChoice.integrated,
    config: ScenarioConfig(
      vehicleCount: 3,
      vehicleCapacity: 800,
      isTrafficJam: false,
      menuType: MenuType.normal,
      temperatureLevel: TemperatureLevel.hot,
    ),
  );

  // State editor parameter di dalam sheet (Sinkron dengan _activeSelection).
  late DatasetChoice _draftDataset = _activeSelection.dataset;
  late MethodChoice _draftMethod = _activeSelection.method;
  late TemperatureLevel _draftTemp = _activeSelection.config.temperatureLevel;
  late MenuType _draftMenu = _activeSelection.config.menuType;
  late bool _draftTraffic = _activeSelection.config.isTrafficJam;
  late int _draftVehicles = _activeSelection.config.vehicleCount;
  late final TextEditingController _vehicleController = TextEditingController(
    text: '${_activeSelection.config.vehicleCount}',
  );
  late final TextEditingController _capacityController = TextEditingController(
    text: '${_activeSelection.config.vehicleCapacity}',
  );

  Future<ScenarioRun>? _run;
  bool _running = false;

  /// Pilihan "Data pengguna" baru ada setelah pengguna menyimpan data.
  bool _hasSavedData = false;
  ScenarioRun? _resolvedFor;
  Future<List<MapVehicleRoute>>? _resolvedRoutes;

  /// Filter kendaraan di peta: null = semua kendaraan, 0..n = indeks K1..Kn.
  int? _vehicleFilter;

  /// Sekolah yang dipilih saat mengetuk marker di peta.
  String? _selectedSchoolId;

  @override
  void initState() {
    super.initState();
    if (widget.osrm == null) {
      _ownClient = http.Client();
      _osrm = OsrmRouteService(client: _ownClient);
    } else {
      _osrm = widget.osrm!;
    }
    _runScenario(_activeSelection);
    _checkSavedData();
  }

  @override
  void dispose() {
    _ownClient?.close();
    _sheetController.dispose();
    _vehicleController.dispose();
    _capacityController.dispose();
    super.dispose();
  }

  void _runScenario(InputSelection selection) {
    // Hitungan memakai thread tampilan. Tunggu satu frame dulu, supaya
    // "Sedang menghitung…" sempat muncul sebelum layar berhenti merespons.
    final future = WidgetsBinding.instance.endOfFrame
        .then((_) => ScenarioRunner.run(selection));
    setState(() {
      _activeSelection = selection;
      _run = future;
      _running = true;
      _vehicleFilter = null;
      _selectedSchoolId = null;
    });
    void done() {
      if (mounted) setState(() => _running = false);
    }

    future.then((_) => done(), onError: (Object _) => done());
  }

  Future<List<MapVehicleRoute>> _resolveFor(ScenarioRun data) {
    if (!identical(_resolvedFor, data)) {
      _resolvedFor = data;
      _resolvedRoutes = _osrm.resolveRoutes(
        depot: data.dataset.depot,
        routes: _straightRoutes(data),
      );
    }
    return _resolvedRoutes!;
  }

  static List<MapVehicleRoute> _straightRoutes(ScenarioRun data) {
    final result = data.selectedResult;
    return [
      for (var v = 0; v < result.routes.length; v++)
        MapVehicleRoute(vehicleLabel: 'K${v + 1}', stops: result.routes[v]),
    ];
  }

  void _animateSheet(double size) {
    if (!_sheetController.isAttached) return;
    _sheetController.animateTo(
      size,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
    );
  }

  void _onSchoolTap(School school) {
    setState(() => _selectedSchoolId = school.id);
    _animateSheet(_halfSize);
  }

  /// Parameter yang sedang diisi di editor, atau null kalau belum valid.
  ScenarioConfig? get _draftConfig {
    final vehicles = int.tryParse(_vehicleController.text.trim());
    final capacity = int.tryParse(_capacityController.text.trim());
    if (InputValidation.vehicleCount(vehicles) != null ||
        InputValidation.vehicleCapacity(capacity) != null) {
      return null;
    }
    return ScenarioConfig(
      vehicleCount: vehicles!,
      vehicleCapacity: capacity!,
      isTrafficJam: _draftTraffic,
      menuType: _draftMenu,
      temperatureLevel: _draftTemp,
    );
  }

  void _applyDraft() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final config = _draftConfig;
    if (config == null) return;
    _runScenario(
      InputSelection(
        dataset: _draftDataset,
        method: _draftMethod,
        config: config,
      ),
    );
    _animateSheet(_halfSize);
  }

  void _stepVehicles(int delta) {
    final next = (_draftVehicles + delta).clamp(1, kMaxVehicles);
    setState(() {
      _draftVehicles = next;
      _vehicleController.text = '$next';
    });
  }

  void _setCapacityPreset(int cap) {
    setState(() {
      _capacityController.text = '$cap';
    });
  }

  static Future<UserDataset> _editableDataset(DatasetChoice choice) async {
    final base = await ScenarioRunner.loadDataset(choice);
    return UserDataset(depot: base.depot, schools: base.schools);
  }

  Future<void> _checkSavedData() async {
    final saved = await UserDatasetStore.load();
    if (mounted) setState(() => _hasSavedData = saved != null);
  }

  /// Menyimpan data pengguna. False kalau gagal, supaya hasil lama tidak
  /// ditampilkan seolah-olah memakai data baru.
  Future<bool> _saveUserDataset(UserDataset dataset) async {
    try {
      await UserDatasetStore.save(dataset);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Data gagal disimpan, coba lagi.')),
        );
      }
      return false;
    }
    if (!mounted) return false;
    setState(() {
      _hasSavedData = true;
      _draftDataset = DatasetChoice.userCustom;
    });
    return true;
  }

  /// Jumlah sekolah di data tersimpan yang akan tertimpa kalau [edited]
  /// diubah, atau null kalau tidak ada yang tertimpa.
  static Future<int?> _savedCountAtRisk(DatasetChoice edited) async {
    if (edited == DatasetChoice.userCustom) return null;
    return (await UserDatasetStore.load())?.schools.length;
  }

  /// Membuka daftar dengan data dan parameter yang sedang dipilih di editor,
  /// karena tombolnya juga "Terapkan & Hitung".
  Future<void> _openSchoolList() async {
    final config = _draftConfig;
    if (config == null) {
      _formKey.currentState?.validate();
      _animateSheet(_fullSize);
      return;
    }
    final initial = await _editableDataset(_draftDataset);
    final savedCount = await _savedCountAtRisk(_draftDataset);
    if (!mounted) return;
    final updated = await showSchoolListSheet(
      context,
      initialDataset: initial,
      totalCapacity: config.vehicleCount * config.vehicleCapacity,
      savedSchoolCount: savedCount,
    );
    if (updated == null || !await _saveUserDataset(updated)) return;
    _runScenario(
      InputSelection(
        dataset: DatasetChoice.userCustom,
        method: _draftMethod,
        config: config,
      ),
    );
    _animateSheet(_halfSize);
  }

  Future<void> _editSelectedSchool(ScenarioRun data, School school) async {
    final editable = await _editableDataset(_activeSelection.dataset);
    if (!mounted) return;
    final res = await showSchoolFormSheet(
      context,
      depot: editable.depot,
      existingSchools: editable.schools,
      totalCapacity: data.totalCapacity,
      existing: school,
    );
    if (res == null || !mounted) return;

    final nextSchools = List<School>.from(editable.schools);
    if (res.deletedId != null) {
      nextSchools.removeWhere((s) => s.id == res.deletedId);
    } else if (res.school != null) {
      final idx = nextSchools.indexWhere((s) => s.id == res.school!.id);
      if (idx >= 0) {
        nextSchools[idx] = res.school!;
      } else {
        nextSchools.add(res.school!);
      }
    }
    final err = UserDatasetValidation.dataset(editable.depot, nextSchools);
    if (err != null) return;

    final savedCount = await _savedCountAtRisk(_activeSelection.dataset);
    if (!mounted) return;
    if (savedCount != null &&
        !await confirmReplaceSaved(
          context,
          savedCount: savedCount,
          newCount: nextSchools.length,
        )) {
      return;
    }

    final updated = UserDataset(depot: editable.depot, schools: nextSchools);
    if (!await _saveUserDataset(updated)) return;
    _runScenario(
      InputSelection(
        dataset: DatasetChoice.userCustom,
        method: _activeSelection.method,
        config: _activeSelection.config,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey('screen-map-first'),
      body: FutureBuilder<ScenarioRun>(
        future: _run,
        builder: (context, snapshot) {
          final data = snapshot.data;
          final hasError = snapshot.hasError;

          Widget buildEditor(int? totalPortions) {
            return _ParameterEditorSection(
              formKey: _formKey,
              draftDataset: _draftDataset,
              hasSavedData: _hasSavedData,
              draftMethod: _draftMethod,
              draftTemp: _draftTemp,
              draftMenu: _draftMenu,
              draftTraffic: _draftTraffic,
              draftVehicles: _draftVehicles,
              vehicleController: _vehicleController,
              capacityController: _capacityController,
              totalPortions: totalPortions,
              running: _running,
              onDatasetChanged: (v) => setState(() => _draftDataset = v),
              onMethodChanged: (v) => setState(() => _draftMethod = v),
              onTempChanged: (v) => setState(() => _draftTemp = v),
              onMenuChanged: (v) => setState(() => _draftMenu = v),
              onTrafficChanged: (v) => setState(() => _draftTraffic = v),
              onStepVehicles: _stepVehicles,
              onCapacityPreset: _setCapacityPreset,
              onVehiclesTyped: (v) {
                final parsed = int.tryParse(v.trim());
                if (parsed != null && parsed >= 1) {
                  setState(() => _draftVehicles = parsed);
                }
              },
              onCapacityTyped: (_) => setState(() {}),
              onOpenSchoolList: () => _openSchoolList(),
              onApply: _applyDraft,
            );
          }

          return Stack(
            children: [
              // 1. Kanvas Peta Penuh
              Positioned.fill(
                child: _buildMapLayer(data: data, hasError: hasError),
              ),

              // 2. Bilah Parameter & Filter Mengambang di Atas
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _TopParamBar(
                        selection: _activeSelection,
                        schoolCount: data?.dataset.schools.length,
                        isOverCapacity: data?.isOverCapacity ?? false,
                        running: _running,
                        onTapDataset: () => _openSchoolList(),
                        onTapParam: () => _animateSheet(_fullSize),
                      ),
                      if (data != null) ...[
                        const SizedBox(height: 8),
                        _VehicleFilterRow(
                          routes: data.selectedResult.routes,
                          selectedIndex: _vehicleFilter,
                          onSelect: (idx) =>
                              setState(() => _vehicleFilter = idx),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              // 3. Bottom Sheet 3 Tingkat (Ringkas / Jadwal / Editor + B1-B3)
              DraggableScrollableSheet(
                controller: _sheetController,
                initialChildSize: _peekSize,
                minChildSize: 0.18,
                maxChildSize: _fullSize,
                snap: true,
                snapSizes: const [_peekSize, _halfSize, _fullSize],
                builder: (context, scrollController) {
                  return Container(
                    decoration: const BoxDecoration(
                      color: AppPalette.card,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                      border: Border(top: BorderSide(color: AppPalette.border)),
                    ),
                    child: ListView(
                      controller: scrollController,
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                      children: [
                        // Handle tarik
                        Center(
                          child: Container(
                            width: 36,
                            height: 4,
                            margin: const EdgeInsets.only(bottom: 12),
                            decoration: BoxDecoration(
                              color: AppPalette.border,
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                        ),
                        if (hasError) ...[
                          _ErrorCard(
                            onRetry: () => _runScenario(_activeSelection),
                          ),
                          const SizedBox(height: 12),
                          buildEditor(null),
                        ] else if (data == null)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                                SizedBox(width: 12),
                                Flexible(
                                  child: Text(
                                    'Menghitung rute dan jadwal…',
                                    style: TextStyle(color: AppPalette.text),
                                  ),
                                ),
                              ],
                            ),
                          )
                        else ...[
                          _PeekSummaryHeader(data: data),
                          const SizedBox(height: 16),
                          if (_selectedSchoolId != null) ...[
                            _SelectedSchoolSpotlight(
                              data: data,
                              schoolId: _selectedSchoolId!,
                              onEdit: (school) =>
                                  _editSelectedSchool(data, school),
                              onClose: () =>
                                  setState(() => _selectedSchoolId = null),
                            ),
                            const SizedBox(height: 12),
                          ],
                          _ScheduleTimelineSection(data: data),
                          const SizedBox(height: 20),
                          buildEditor(data.totalPortions),
                          const SizedBox(height: 20),
                          const Text(
                            'Perbandingan Metode (B1–B3)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppPalette.text,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Jarak km dihitung dari matriks perkiraan, bukan jarak jalan sebenarnya.',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppPalette.textMuted,
                            ),
                          ),
                          Text(
                            'Waktu hitung semua metode di perangkat ini: '
                            '${(data.computeTime.inMilliseconds / 1000).toStringAsFixed(2)} detik.',
                            key: const ValueKey('compute-time'),
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppPalette.textMuted,
                            ),
                          ),
                          const SizedBox(height: 8),
                          ComparisonTable(
                            data: data,
                            selected: data.selectedResult,
                          ),
                        ],
                      ],
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMapLayer({required ScenarioRun? data, required bool hasError}) {
    if (hasError) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Skenario gagal dijalankan. Periksa parameter di bawah.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
    if (data == null) {
      return const MbgMapView(showLegend: false);
    }

    return FutureBuilder<List<MapVehicleRoute>>(
      future: _resolveFor(data),
      builder: (context, routeSnapshot) {
        final allRoutes = routeSnapshot.data ?? _straightRoutes(data);
        final visibleRoutes = _vehicleFilter == null
            ? allRoutes
            : [
                if (_vehicleFilter! < allRoutes.length)
                  allRoutes[_vehicleFilter!],
              ];
        final depot = data.dataset.depot;
        return MbgMapView(
          // Titik tengah peta hanya dibaca saat dibuat, jadi peta dibuat ulang
          // kalau dapurnya pindah.
          key: ValueKey('map-${depot.lat},${depot.lng}'),
          depot: depot,
          schools: data.dataset.schools,
          routes: visibleRoutes,
          showLegend: false,
          isSynthetic: data.isSynthetic,
          onSchoolTap: _onSchoolTap,
        );
      },
    );
  }
}

class _TopParamBar extends StatelessWidget {
  const _TopParamBar({
    required this.selection,
    this.schoolCount,
    required this.isOverCapacity,
    required this.running,
    required this.onTapDataset,
    required this.onTapParam,
  });

  final InputSelection selection;
  final int? schoolCount;
  final bool isOverCapacity;
  final bool running;
  final VoidCallback onTapDataset;
  final VoidCallback onTapParam;

  String get _datasetShort => switch (selection.dataset) {
    DatasetChoice.real6 => '6 Sekolah',
    DatasetChoice.userCustom =>
      schoolCount != null ? '$schoolCount Sekolah' : 'Data pengguna',
    DatasetChoice.synthetic10 => '10 Sintetis',
    DatasetChoice.synthetic15 => '15 Sintetis',
    DatasetChoice.synthetic20 => '20 Sintetis',
  };

  String get _tempShort => switch (selection.config.temperatureLevel) {
    TemperatureLevel.hot => 'Panas',
    TemperatureLevel.warm => 'Hangat',
    TemperatureLevel.ambient => 'Suhu ruang',
  };

  @override
  Widget build(BuildContext context) {
    final c = selection.config;
    return Material(
      color: AppPalette.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AppPalette.border),
      ),
      child: InkWell(
        key: const ValueKey('top-param-bar'),
        borderRadius: BorderRadius.circular(14),
        onTap: onTapParam,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    InkWell(
                      key: const ValueKey('dataset-chip-button'),
                      borderRadius: BorderRadius.circular(999),
                      onTap: onTapDataset,
                      child: _MiniChip(
                        label: _datasetShort,
                        bg: AppPalette.primary,
                        fg: Colors.white,
                      ),
                    ),
                    _MiniChip(
                      label: '${c.vehicleCount}×${c.vehicleCapacity}',
                      bg: isOverCapacity
                          ? AppPalette.dangerTint
                          : AppPalette.surface,
                      fg: AppPalette.text,
                      borderColor: isOverCapacity
                          ? AppPalette.danger
                          : AppPalette.border,
                    ),
                    _MiniChip(label: _tempShort),
                    _MiniChip(label: c.isTrafficJam ? 'Macet' : 'Lancar'),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (running)
                const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              else
                const Icon(
                  Icons.tune,
                  size: 20,
                  color: AppPalette.text,
                  semanticLabel: 'Ubah parameter',
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniChip extends StatelessWidget {
  const _MiniChip({
    required this.label,
    this.bg = AppPalette.surface,
    this.fg = AppPalette.text,
    this.borderColor = AppPalette.border,
  });

  final String label;
  final Color bg;
  final Color fg;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: borderColor),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: fg),
      ),
    );
  }
}

class _VehicleFilterRow extends StatelessWidget {
  const _VehicleFilterRow({
    required this.routes,
    required this.selectedIndex,
    required this.onSelect,
  });

  final List<List<School>> routes;
  final int? selectedIndex;
  final ValueChanged<int?> onSelect;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _FilterPill(
            label: 'Semua',
            selected: selectedIndex == null,
            dotColor: AppPalette.primary,
            onTap: () => onSelect(null),
          ),
          for (var i = 0; i < routes.length; i++)
            if (routes[i].isNotEmpty) ...[
              const SizedBox(width: 6),
              _FilterPill(
                label: 'K${i + 1}',
                selected: selectedIndex == i,
                dotColor: AppPalette.vehicleColor(i),
                onTap: () => onSelect(selectedIndex == i ? null : i),
              ),
            ],
        ],
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.dotColor,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color dotColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppPalette.primary : AppPalette.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(999),
        side: BorderSide(
          color: selected ? AppPalette.primary : AppPalette.border,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: selected ? Colors.white : dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: selected ? Colors.white : AppPalette.text,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PeekSummaryHeader extends StatelessWidget {
  const _PeekSummaryHeader({required this.data});

  final ScenarioRun data;

  @override
  Widget build(BuildContext context) {
    final selected = data.selectedResult;
    final vehicleCount = data.selection.config.vehicleCount;
    final cookStarts = [
      for (var v = 0; v < selected.routes.length; v++)
        if (selected.routes[v].isNotEmpty) selected.schedules[v].cookStartMin,
    ].whereType<double>();
    final firstCook = cookStarts.isEmpty
        ? '-'
        : formatMinuteOfDay(cookStarts.reduce((a, b) => a < b ? a : b));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 4,
          children: [
            Text(
              '${selected.costBreakdown.safePortionPercent.toStringAsFixed(1)}% Aman',
              key: const ValueKey('safe-percent'),
              style: figureStyle(
                const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppPalette.primary,
                ),
              ),
            ),
            if (data.isSynthetic)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppPalette.warnTint,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  'Data sintetis',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppPalette.text,
                  ),
                ),
              )
            else if (data.isUserCustom)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppPalette.highlight,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: AppPalette.border),
                ),
                child: const Text(
                  'Data pengguna · perkiraan jarak',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppPalette.primary,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          '${vehiclesUsed(selected)}/$vehicleCount Armada · '
          'Masak $firstCook · '
          '${selected.costBreakdown.totalDistanceKm.toStringAsFixed(1)} km (matriks)',
          style: figureStyle(
            const TextStyle(fontSize: 13, color: AppPalette.textMuted),
          ),
        ),
        if (data.isOverCapacity ||
            selected.costBreakdown.overloadPortions > 0) ...[
          const SizedBox(height: 8),
          Container(
            key: ValueKey(
              data.isOverCapacity ? 'capacity-warning' : 'overload-warning',
            ),
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppPalette.dangerTint,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppPalette.danger),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.warning_amber_rounded,
                  size: 18,
                  color: AppPalette.danger,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    data.isOverCapacity
                        ? 'Kapasitas ${data.totalCapacity} < ${data.totalPortions} porsi '
                              '(kurang ${data.totalPortions - data.totalCapacity} porsi).'
                        : '${selected.costBreakdown.overloadPortions} porsi melebihi '
                              'kapasitas satu kendaraan.',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppPalette.text,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _SelectedSchoolSpotlight extends StatelessWidget {
  const _SelectedSchoolSpotlight({
    required this.data,
    required this.schoolId,
    required this.onEdit,
    required this.onClose,
  });

  final ScenarioRun data;
  final String schoolId;
  final ValueChanged<School> onEdit;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final result = data.selectedResult;
    for (var v = 0; v < result.routes.length; v++) {
      final stops = result.routes[v];
      for (var i = 0; i < stops.length; i++) {
        if (stops[i].id == schoolId) {
          final school = stops[i];
          final sched = result.schedules[v].stops[i];
          final pills = scheduleStatusPills(sched);
          return Container(
            key: const ValueKey('selected-school-card'),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppPalette.highlight,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppPalette.primary),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${school.name} · K${v + 1} #${i + 1}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppPalette.text,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${school.portionCount} porsi · '
                        'Tiba ${formatMinuteOfDay(sched.arrivalMin)} · '
                        'Sajian ${formatMinuteOfDay(sched.serveTimeMin)} · '
                        '${pills.map((p) => p.label).join(', ')}',
                        style: figureStyle(
                          const TextStyle(
                            fontSize: 12,
                            color: AppPalette.textMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  key: const ValueKey('spotlight-edit-school'),
                  onPressed: () => onEdit(school),
                  child: const Text('Ubah'),
                ),
                IconButton(
                  onPressed: onClose,
                  icon: const Icon(Icons.close, size: 18),
                  tooltip: 'Tutup detail',
                ),
              ],
            ),
          );
        }
      }
    }
    return const SizedBox.shrink();
  }
}

class _ScheduleTimelineSection extends StatelessWidget {
  const _ScheduleTimelineSection({required this.data});

  final ScenarioRun data;

  @override
  Widget build(BuildContext context) {
    final selected = data.selectedResult;
    final cap = data.selection.config.vehicleCapacity;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Jadwal Masak & Antar',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppPalette.text,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Satu dapur memasak rute bergantian, '
          '${const CookingTimes().kitchenPortionsPerHour.round()} porsi per jam '
          '(asumsi tim).',
          key: const ValueKey('kitchen-assumption'),
          style: const TextStyle(fontSize: 12, color: AppPalette.textMuted),
        ),
        const SizedBox(height: 8),
        for (var v = 0; v < selected.routes.length; v++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _TimelineVehicleCard(
              index: v,
              schools: selected.routes[v],
              schedule: selected.schedules[v],
              capacity: cap,
            ),
          ),
      ],
    );
  }
}

class _TimelineVehicleCard extends StatelessWidget {
  const _TimelineVehicleCard({
    required this.index,
    required this.schools,
    required this.schedule,
    required this.capacity,
  });

  final int index;
  final List<School> schools;
  final RouteSchedule schedule;
  final int capacity;

  @override
  Widget build(BuildContext context) {
    final badgeColor = AppPalette.vehicleColor(index);
    final load = schools.fold(0, (s, e) => s + e.portionCount);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppPalette.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppPalette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: badgeColor,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'K${index + 1}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: schools.isEmpty
                    ? const Text(
                        'Kendaraan tidak dipakai',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppPalette.textMuted,
                        ),
                      )
                    : Text(
                        '${formatMinuteOfDay(schedule.cookStartMin)} Masak → '
                        '${formatMinuteOfDay(schedule.cookFinishMin)} Selesai → '
                        '${formatMinuteOfDay(schedule.departureMin)} Berangkat',
                        style: figureStyle(
                          const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppPalette.text,
                          ),
                        ),
                      ),
              ),
            ],
          ),
          if (schools.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              'Muatan $load/$capacity porsi',
              style: figureStyle(
                TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: load > capacity
                      ? AppPalette.danger
                      : AppPalette.textMuted,
                ),
              ),
            ),
            const SizedBox(height: 8),
            for (var i = 0; i < schools.length; i++)
              _TimelineStopRow(
                order: i + 1,
                school: schools[i],
                stop: schedule.stops[i],
                badgeColor: badgeColor,
              ),
          ],
        ],
      ),
    );
  }
}

class _TimelineStopRow extends StatelessWidget {
  const _TimelineStopRow({
    required this.order,
    required this.school,
    required this.stop,
    required this.badgeColor,
  });

  final int order;
  final School school;
  final ScheduledStop stop;
  final Color badgeColor;

  @override
  Widget build(BuildContext context) {
    final pills = scheduleStatusPills(stop);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22,
            height: 22,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: badgeColor,
              shape: BoxShape.circle,
            ),
            child: Text(
              '$order',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  school.name,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppPalette.text,
                  ),
                ),
                Text(
                  '${formatMinuteOfDay(stop.arrivalMin)} → '
                  '${formatMinuteOfDay(stop.serveTimeMin)} · '
                  'Umur ${stop.foodAgeMin.round()} mnt',
                  style: figureStyle(
                    const TextStyle(fontSize: 12, color: AppPalette.textMuted),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Wrap(
            spacing: 4,
            children: [
              for (final p in pills)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: p.tint,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: p.color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        p.label,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppPalette.text,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ParameterEditorSection extends StatelessWidget {
  const _ParameterEditorSection({
    required this.formKey,
    required this.draftDataset,
    required this.hasSavedData,
    required this.draftMethod,
    required this.draftTemp,
    required this.draftMenu,
    required this.draftTraffic,
    required this.draftVehicles,
    required this.vehicleController,
    required this.capacityController,
    required this.totalPortions,
    required this.running,
    required this.onDatasetChanged,
    required this.onMethodChanged,
    required this.onTempChanged,
    required this.onMenuChanged,
    required this.onTrafficChanged,
    required this.onStepVehicles,
    required this.onCapacityPreset,
    required this.onVehiclesTyped,
    required this.onCapacityTyped,
    required this.onOpenSchoolList,
    required this.onApply,
  });

  final GlobalKey<FormState> formKey;
  final DatasetChoice draftDataset;
  final bool hasSavedData;
  final MethodChoice draftMethod;
  final TemperatureLevel draftTemp;
  final MenuType draftMenu;
  final bool draftTraffic;
  final int draftVehicles;
  final TextEditingController vehicleController;
  final TextEditingController capacityController;

  /// Null saat skenario gagal dan total porsi belum diketahui.
  final int? totalPortions;
  final bool running;
  final ValueChanged<DatasetChoice> onDatasetChanged;
  final ValueChanged<MethodChoice> onMethodChanged;
  final ValueChanged<TemperatureLevel> onTempChanged;
  final ValueChanged<MenuType> onMenuChanged;
  final ValueChanged<bool> onTrafficChanged;
  final ValueChanged<int> onStepVehicles;
  final ValueChanged<int> onCapacityPreset;
  final ValueChanged<String> onVehiclesTyped;
  final ValueChanged<String> onCapacityTyped;
  final VoidCallback onOpenSchoolList;
  final VoidCallback onApply;

  @override
  Widget build(BuildContext context) {
    final parsedVehicles = int.tryParse(vehicleController.text.trim()) ?? 0;
    final parsedCap = int.tryParse(capacityController.text.trim()) ?? 0;
    final previewCap = math.max(0, parsedVehicles * parsedCap);
    final total = totalPortions;
    final ratio = total != null && total > 0
        ? (previewCap / total).clamp(0.0, 1.0)
        : 1.0;
    final deficit = total == null ? 0 : math.max(0, total - previewCap);

    return Form(
      key: formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppPalette.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppPalette.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Ubah Parameter & Armada Gran Max',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppPalette.text,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Jumlah kendaraan',
                    style: TextStyle(fontSize: 13, color: AppPalette.text),
                  ),
                ),
                IconButton.outlined(
                  onPressed: () => onStepVehicles(-1),
                  icon: const Icon(Icons.remove, size: 18),
                  tooltip: 'Kurangi kendaraan',
                ),
                SizedBox(
                  width: 56,
                  child: TextFormField(
                    controller: vehicleController,
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    onChanged: onVehiclesTyped,
                    validator: (v) => InputValidation.vehicleCount(
                      int.tryParse(v?.trim() ?? ''),
                    ),
                  ),
                ),
                IconButton.outlined(
                  onPressed: () => onStepVehicles(1),
                  icon: const Icon(Icons.add, size: 18),
                  tooltip: 'Tambah kendaraan',
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('800 Standar'),
                  selected: parsedCap == 800,
                  selectedColor: AppPalette.highlight,
                  onSelected: (_) => onCapacityPreset(800),
                ),
                ChoiceChip(
                  label: const Text('1100 Jumbo'),
                  selected: parsedCap == 1100,
                  selectedColor: AppPalette.highlight,
                  onSelected: (_) => onCapacityPreset(1100),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: capacityController,
              decoration: const InputDecoration(
                labelText: 'Kapasitas per kendaraan (porsi)',
              ),
              keyboardType: TextInputType.number,
              onChanged: onCapacityTyped,
              validator: (v) => InputValidation.vehicleCapacity(
                int.tryParse(v?.trim() ?? ''),
              ),
            ),
            if (total != null) ...[
              const SizedBox(height: 10),
              LinearProgressIndicator(
                value: ratio,
                backgroundColor: AppPalette.border,
                color: deficit > 0 ? AppPalette.danger : AppPalette.primary,
                minHeight: 6,
                borderRadius: BorderRadius.circular(999),
              ),
              const SizedBox(height: 6),
              Text(
                deficit > 0
                    ? '$previewCap / $total porsi (Kurang $deficit)'
                    : '$previewCap / $total porsi (Cukup)',
                style: figureStyle(
                  TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: deficit > 0 ? AppPalette.danger : AppPalette.primary,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 12),
            DropdownButtonFormField<DatasetChoice>(
              initialValue: draftDataset,
              decoration: const InputDecoration(labelText: 'Data sekolah'),
              isExpanded: true,
              items: [
                for (final c in DatasetChoice.values)
                  if (c != DatasetChoice.userCustom || hasSavedData)
                    DropdownMenuItem(value: c, child: Text(c.label)),
              ],
              onChanged: (v) => onDatasetChanged(v ?? draftDataset),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                key: const ValueKey('editor-open-school-list'),
                onPressed: onOpenSchoolList,
                icon: const Icon(Icons.edit_location_alt_outlined, size: 18),
                label: const Text('Ubah dapur & sekolah'),
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final t in TemperatureLevel.values)
                  ChoiceChip(
                    label: Text(switch (t) {
                      TemperatureLevel.hot => 'Panas',
                      TemperatureLevel.warm => 'Hangat',
                      TemperatureLevel.ambient => 'Suhu ruang',
                    }),
                    selected: draftTemp == t,
                    selectedColor: AppPalette.highlight,
                    onSelected: (_) => onTempChanged(t),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('Menu Normal'),
                  selected: draftMenu == MenuType.normal,
                  selectedColor: AppPalette.highlight,
                  onSelected: (_) => onMenuChanged(MenuType.normal),
                ),
                ChoiceChip(
                  label: const Text('Telur/Santan'),
                  selected: draftMenu == MenuType.eggOrCoconutMilk,
                  selectedColor: AppPalette.highlight,
                  onSelected: (_) => onMenuChanged(MenuType.eggOrCoconutMilk),
                ),
                ChoiceChip(
                  label: const Text('Lancar'),
                  selected: !draftTraffic,
                  selectedColor: AppPalette.highlight,
                  onSelected: (_) => onTrafficChanged(false),
                ),
                ChoiceChip(
                  label: const Text('Macet'),
                  selected: draftTraffic,
                  selectedColor: AppPalette.highlight,
                  onSelected: (_) => onTrafficChanged(true),
                ),
              ],
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<MethodChoice>(
              initialValue: draftMethod,
              decoration: const InputDecoration(labelText: 'Metode'),
              isExpanded: true,
              items: [
                for (final m in MethodChoice.values)
                  DropdownMenuItem(value: m, child: Text(m.label)),
              ],
              onChanged: (v) => onMethodChanged(v ?? draftMethod),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: running ? null : onApply,
              child: Text(running ? 'Sedang menghitung…' : 'Terapkan & Hitung'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppPalette.dangerTint,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppPalette.danger),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              'Gagal menghitung rute. Periksa parameter lalu coba lagi.',
              style: TextStyle(fontSize: 13, color: AppPalette.text),
            ),
          ),
          TextButton(onPressed: onRetry, child: const Text('Coba lagi')),
        ],
      ),
    );
  }
}
