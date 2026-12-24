import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mbg_map_batch_go/data/data.dart';

import '../app_palette.dart';
import '../scenario_run.dart';

/// Parses `"lat, lng"` into a coordinate pair, or `null` if invalid.
({double lat, double lng})? parseLatLngPair(String raw) {
  final parts = raw.split(',');
  if (parts.length != 2) return null;
  final lat = double.tryParse(parts[0].trim());
  final lng = double.tryParse(parts[1].trim());
  if (lat == null || lng == null || !lat.isFinite || !lng.isFinite) {
    return null;
  }
  return (lat: lat, lng: lng);
}

/// Result returned by [showSchoolFormSheet].
class SchoolFormResult {
  const SchoolFormResult.saved(this.school) : deletedId = null;
  const SchoolFormResult.deleted(this.deletedId) : school = null;

  final School? school;
  final String? deletedId;
}

/// Dialog ya/tidak yang dipakai form dapur dan sekolah.
Future<bool> _confirm(
  BuildContext context, {
  required String title,
  required String message,
  required String action,
  Color? actionColor,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: AppPalette.card,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: AppPalette.text,
        ),
      ),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Batal'),
        ),
        FilledButton(
          // Tema aplikasi melebarkan tombol, di dialog cukup selebar teks.
          style: FilledButton.styleFrom(
            backgroundColor: actionColor,
            minimumSize: const Size(88, 44),
          ),
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(action),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}

/// Bertanya sebelum data pengguna yang sudah tersimpan diganti.
Future<bool> confirmReplaceSaved(
  BuildContext context, {
  required int savedCount,
  required int newCount,
}) => _confirm(
  context,
  title: 'Ganti data tersimpan?',
  message:
      'Kamu punya data tersimpan berisi $savedCount sekolah. '
      'Data itu akan diganti dengan $newCount sekolah ini.',
  action: 'Ganti',
);

/// Opens the "Dapur & sekolah" list bottom sheet from the top dataset chip.
///
/// Returns an updated [UserDataset] when the user taps **Terapkan & Hitung**,
/// or `null` if dismissed without applying.
Future<UserDataset?> showSchoolListSheet(
  BuildContext context, {
  required UserDataset initialDataset,
  required int totalCapacity,
  int? savedSchoolCount,
}) {
  return showModalBottomSheet<UserDataset>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppPalette.card,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => _SchoolListSheet(
      initialDataset: initialDataset,
      totalCapacity: totalCapacity,
      savedSchoolCount: savedSchoolCount,
    ),
  );
}

/// Opens the "Tambah sekolah" / "Ubah sekolah" modal bottom sheet.
Future<SchoolFormResult?> showSchoolFormSheet(
  BuildContext context, {
  required School depot,
  required List<School> existingSchools,
  required int totalCapacity,
  School? existing,
}) {
  return showModalBottomSheet<SchoolFormResult>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppPalette.card,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => _SchoolFormSheet(
      depot: depot,
      existingSchools: existingSchools,
      totalCapacity: totalCapacity,
      existing: existing,
    ),
  );
}

/// Opens the "Ubah dapur" modal bottom sheet.
Future<School?> showDepotFormSheet(
  BuildContext context, {
  required School depot,
  required List<School> existingSchools,
}) {
  return showModalBottomSheet<School>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppPalette.card,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => _DepotFormSheet(
      depot: depot,
      existingSchools: existingSchools,
    ),
  );
}

class _SchoolListSheet extends StatefulWidget {
  const _SchoolListSheet({
    required this.initialDataset,
    required this.totalCapacity,
    this.savedSchoolCount,
  });

  final UserDataset initialDataset;
  final int totalCapacity;

  /// Jumlah sekolah di data tersimpan yang akan tertimpa, null jika tidak ada.
  final int? savedSchoolCount;

  @override
  State<_SchoolListSheet> createState() => _SchoolListSheetState();
}

class _SchoolListSheetState extends State<_SchoolListSheet> {
  late School _depot = widget.initialDataset.depot;
  late final List<School> _schools = List<School>.from(
    widget.initialDataset.schools,
  );
  bool _dirty = false;
  String? _error;

  Future<void> _editDepot() async {
    final updated = await showDepotFormSheet(
      context,
      depot: _depot,
      existingSchools: _schools,
    );
    if (updated == null || !mounted) return;
    setState(() {
      _depot = updated;
      _dirty = true;
      _error = null;
    });
  }

  Future<void> _openSchoolForm({School? existing}) async {
    if (existing == null && _schools.length >= kMaxUserSchools) {
      setState(() => _error = 'Maksimal $kMaxUserSchools sekolah');
      return;
    }

    final res = await showSchoolFormSheet(
      context,
      depot: _depot,
      existingSchools: _schools,
      totalCapacity: widget.totalCapacity,
      existing: existing,
    );
    if (res == null || !mounted) return;

    setState(() {
      if (res.deletedId != null) {
        _schools.removeWhere((s) => s.id == res.deletedId);
      } else if (res.school != null) {
        final idx = _schools.indexWhere((s) => s.id == res.school!.id);
        if (idx >= 0) {
          _schools[idx] = res.school!;
        } else {
          _schools.add(res.school!);
        }
      }
      _dirty = true;
      _error = null;
    });
  }

  Future<void> _apply() async {
    final err = UserDatasetValidation.dataset(_depot, _schools);
    if (err != null) {
      setState(() => _error = err);
      return;
    }
    final savedCount = widget.savedSchoolCount;
    if (savedCount != null &&
        !await confirmReplaceSaved(
          context,
          savedCount: savedCount,
          newCount: _schools.length,
        )) {
      return;
    }
    if (!mounted) return;
    Navigator.of(context).pop(UserDataset(depot: _depot, schools: _schools));
  }

  @override
  Widget build(BuildContext context) {
    final totalPortions =
        _schools.fold<int>(0, (sum, s) => sum + s.portionCount);

    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.82,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: AppPalette.border,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Dapur & sekolah',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppPalette.text,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                  tooltip: 'Tutup',
                ),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                children: [
                    Material(
                      color: AppPalette.card,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(color: AppPalette.border),
                      ),
                      child: InkWell(
                        key: const ValueKey('depot-edit-card'),
                        borderRadius: BorderRadius.circular(12),
                        onTap: _editDepot,
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                decoration: const BoxDecoration(
                                  color: AppPalette.primary,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.restaurant,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _depot.name,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: AppPalette.text,
                                      ),
                                    ),
                                    const Text(
                                      'Dapur',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppPalette.textMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(
                                Icons.chevron_right,
                                color: AppPalette.textMuted,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${_schools.length} sekolah',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppPalette.text,
                            ),
                          ),
                        ),
                        TextButton.icon(
                          key: const ValueKey('add-school-button'),
                          onPressed: () => _openSchoolForm(),
                          icon: const Icon(Icons.add, size: 18),
                          label: const Text('Tambah sekolah'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    for (final school in _schools)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Material(
                          color: AppPalette.card,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: const BorderSide(color: AppPalette.border),
                          ),
                          child: InkWell(
                            key: ValueKey('school-row-${school.id}'),
                            borderRadius: BorderRadius.circular(12),
                            onTap: () => _openSchoolForm(existing: school),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          school.name,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w700,
                                            color: AppPalette.text,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          'Makan ${formatMinuteOfDay(school.serveTimeMin.toDouble())}',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: AppPalette.textMuted,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    '${school.portionCount} porsi',
                                    style: figureStyle(
                                      const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: AppPalette.text,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  const Icon(
                                    Icons.chevron_right,
                                    color: AppPalette.textMuted,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: 4),
                    Text(
                      _dirty
                          ? 'Data diubah — waktu tempuh memakai perkiraan jarak.'
                          : 'Kalau data diubah, waktu tempuh memakai perkiraan jarak.',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppPalette.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              _CapacityPreviewBar(
                totalPortions: totalPortions,
                totalCapacity: widget.totalCapacity,
              ),
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(
                  _error!,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppPalette.danger,
                  ),
                ),
              ],
              const SizedBox(height: 10),
              FilledButton(
                key: const ValueKey('apply-user-dataset-button'),
                onPressed: _apply,
                child: const Text('Terapkan & Hitung'),
              ),
            ],
          ),
        ),
    );
  }
}

class _SchoolFormSheet extends StatefulWidget {
  const _SchoolFormSheet({
    required this.depot,
    required this.existingSchools,
    required this.totalCapacity,
    this.existing,
  });

  final School depot;
  final List<School> existingSchools;
  final int totalCapacity;
  final School? existing;

  @override
  State<_SchoolFormSheet> createState() => _SchoolFormSheetState();
}

class _SchoolFormSheetState extends State<_SchoolFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController = TextEditingController(
    text: widget.existing?.name ?? '',
  );
  late final TextEditingController _locationController = TextEditingController(
    text: widget.existing != null
        ? '${widget.existing!.lat}, ${widget.existing!.lng}'
        : '',
  );
  late final TextEditingController _portionsController = TextEditingController(
    text: widget.existing != null ? '${widget.existing!.portionCount}' : '',
  );

  late int _serveTimeMin = widget.existing?.serveTimeMin ?? 11 * 60;
  String? _serveTimeError;
  String? _datasetError;
  String? _deleteError;

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _portionsController.dispose();
    super.dispose();
  }

  String? _validateLocation(String? raw) {
    final parsed = parseLatLngPair(raw ?? '');
    if (parsed == null) {
      return 'Masukkan koordinat dengan format: lat, lng';
    }
    final rangeErr =
        UserDatasetValidation.lat(parsed.lat) ??
        UserDatasetValidation.lng(parsed.lng);
    if (rangeErr != null) return rangeErr;

    if (parsed.lat == widget.depot.lat && parsed.lng == widget.depot.lng) {
      return 'Koordinatnya sama dengan dapur';
    }
    final km = haversineKm(
      widget.depot.lat,
      widget.depot.lng,
      parsed.lat,
      parsed.lng,
    );
    if (km > kMaxSchoolDistanceKm) {
      return '${km.round()} km dari dapur, periksa koordinatnya';
    }
    return null;
  }

  Future<void> _pasteLocation() async {
    final clip = await Clipboard.getData(Clipboard.kTextPlain);
    final text = clip?.text?.trim();
    if (text == null || text.isEmpty || !mounted) return;
    setState(() {
      _locationController.text = text;
    });
  }

  Future<void> _pickServeTime() async {
    final initial = TimeOfDay(
      hour: (_serveTimeMin ~/ 60).clamp(0, 23),
      minute: (_serveTimeMin % 60).clamp(0, 59),
    );
    final picked = await showTimePicker(
      context: context,
      initialTime: initial,
    );
    if (picked == null || !mounted) return;
    final nextMin = picked.hour * 60 + picked.minute;
    setState(() {
      _serveTimeMin = nextMin;
      _serveTimeError = UserDatasetValidation.serveTimeMin(nextMin);
    });
  }

  void _submit() {
    final timeErr = UserDatasetValidation.serveTimeMin(_serveTimeMin);
    final validForm = _formKey.currentState?.validate() ?? false;
    setState(() {
      _serveTimeError = timeErr;
      _datasetError = null;
      _deleteError = null;
    });
    if (!validForm || timeErr != null) return;

    final coords = parseLatLngPair(_locationController.text)!;
    final portions = int.parse(_portionsController.text.trim());
    final trimmedName = _nameController.text.trim();
    final id =
        widget.existing?.id ??
        UserDataset.nextSchoolId(widget.existingSchools);

    final candidate = School(
      id: id,
      name: trimmedName,
      lat: coords.lat,
      lng: coords.lng,
      portionCount: portions,
      serveTimeMin: _serveTimeMin,
      isSynthetic: false,
    );

    final nextSchools = [
      for (final s in widget.existingSchools)
        if (s.id != id) s,
      candidate,
    ];
    final datasetErr = UserDatasetValidation.dataset(widget.depot, nextSchools);
    if (datasetErr != null) {
      setState(() => _datasetError = datasetErr);
      return;
    }

    Navigator.of(context).pop(SchoolFormResult.saved(candidate));
  }

  Future<void> _confirmDelete() async {
    final existing = widget.existing;
    if (existing == null) return;
    if (widget.existingSchools.length <= 1) {
      setState(() {
        _deleteError = 'Minimal 1 sekolah harus tersisa';
      });
      return;
    }

    final confirmed = await _confirm(
      context,
      title: 'Hapus sekolah?',
      message: '${existing.name} akan dihapus dari daftar.',
      action: 'Hapus',
      actionColor: AppPalette.danger,
    );
    if (confirmed && mounted) {
      Navigator.of(context).pop(SchoolFormResult.deleted(existing.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existing != null;
    final parsedCoords = parseLatLngPair(_locationController.text);
    final validRange = parsedCoords != null &&
        UserDatasetValidation.lat(parsedCoords.lat) == null &&
        UserDatasetValidation.lng(parsedCoords.lng) == null;
    final previewKm = validRange
        ? haversineKm(
            widget.depot.lat,
            widget.depot.lng,
            parsedCoords.lat,
            parsedCoords.lng,
          )
        : null;
    final isPreviewOk = previewKm != null &&
        !(parsedCoords!.lat == widget.depot.lat &&
            parsedCoords.lng == widget.depot.lng) &&
        previewKm <= kMaxSchoolDistanceKm;

    final basePortions = widget.existingSchools
        .where((s) => s.id != widget.existing?.id)
        .fold<int>(0, (sum, s) => sum + s.portionCount);
    final typedPortions =
        math.max(0, int.tryParse(_portionsController.text.trim()) ?? 0);
    final projectedTotal = basePortions + typedPortions;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        12,
        16,
        16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      isEdit ? 'Ubah sekolah' : 'Tambah sekolah',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppPalette.text,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                    tooltip: 'Tutup',
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const ValueKey('school-name-field'),
                autovalidateMode: AutovalidateMode.onUserInteraction,
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nama sekolah',
                  counterText: '',
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                ),
                maxLength: kMaxNameLength,
                validator: UserDatasetValidation.name,
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const ValueKey('school-location-field'),
                autovalidateMode: AutovalidateMode.onUserInteraction,
                controller: _locationController,
                decoration: InputDecoration(
                  labelText: 'Lokasi (lat, lng)',
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  hintText: '-7.3290, 112.7401',
                  suffixIcon: IconButton(
                    onPressed: _pasteLocation,
                    icon: const Icon(Icons.content_paste_outlined),
                    tooltip: 'Tempel dari clipboard',
                  ),
                ),
                onChanged: (_) => setState(() {}),
                validator: _validateLocation,
              ),
              if (isPreviewOk) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.check_circle_outline,
                      size: 15,
                      color: AppPalette.safe,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${previewKm.toStringAsFixed(1)} km dari dapur',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppPalette.safe,
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextFormField(
                      key: const ValueKey('school-portions-field'),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      controller: _portionsController,
                      decoration: const InputDecoration(
                        labelText: 'Jumlah porsi',
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        suffixText: 'porsi',
                      ),
                      keyboardType: TextInputType.number,
                      onChanged: (_) => setState(() {}),
                      validator: (v) => UserDatasetValidation.portionCount(
                        int.tryParse(v?.trim() ?? ''),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: InkWell(
                      key: const ValueKey('school-serve-time-field'),
                      borderRadius: BorderRadius.circular(12),
                      onTap: _pickServeTime,
                      child: InputDecorator(
                        decoration: InputDecoration(
                          labelText: 'Jam makan',
                          errorText: _serveTimeError,
                          suffixIcon: const Icon(Icons.access_time, size: 18),
                        ),
                        child: Text(
                          formatMinuteOfDay(_serveTimeMin.toDouble()),
                          style: figureStyle(
                            const TextStyle(
                              fontSize: 14,
                              color: AppPalette.text,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _CapacityPreviewBar(
                totalPortions: projectedTotal,
                totalCapacity: widget.totalCapacity,
              ),
              if (_datasetError != null) ...[
                const SizedBox(height: 8),
                Text(
                  _datasetError!,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppPalette.danger,
                  ),
                ),
              ],
              const SizedBox(height: 14),
              FilledButton(
                key: const ValueKey('save-school-button'),
                onPressed: _submit,
                child: const Text('Simpan'),
              ),
              if (isEdit) ...[
                const SizedBox(height: 6),
                if (_deleteError != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      _deleteError!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppPalette.danger,
                      ),
                    ),
                  ),
                TextButton.icon(
                  key: const ValueKey('delete-school-button'),
                  onPressed: _confirmDelete,
                  style: TextButton.styleFrom(
                    foregroundColor: AppPalette.danger,
                  ),
                  icon: const Icon(Icons.delete_outline, size: 18),
                  label: const Text('Hapus sekolah'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _DepotFormSheet extends StatefulWidget {
  const _DepotFormSheet({
    required this.depot,
    required this.existingSchools,
  });

  final School depot;
  final List<School> existingSchools;

  @override
  State<_DepotFormSheet> createState() => _DepotFormSheetState();
}

class _DepotFormSheetState extends State<_DepotFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController = TextEditingController(
    text: widget.depot.name,
  );
  late final TextEditingController _locationController = TextEditingController(
    text: '${widget.depot.lat}, ${widget.depot.lng}',
  );

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  String? _validateLocation(String? raw) {
    final parsed = parseLatLngPair(raw ?? '');
    if (parsed == null) {
      return 'Masukkan koordinat dengan format: lat, lng';
    }
    final rangeErr =
        UserDatasetValidation.lat(parsed.lat) ??
        UserDatasetValidation.lng(parsed.lng);
    if (rangeErr != null) return rangeErr;

    final candidateDepot = School(
      id: kDepotId,
      name: _nameController.text.trim().isEmpty
          ? widget.depot.name
          : _nameController.text.trim(),
      lat: parsed.lat,
      lng: parsed.lng,
      portionCount: 0,
      serveTimeMin: 0,
      isSynthetic: false,
    );
    return UserDatasetValidation.dataset(candidateDepot, widget.existingSchools);
  }

  Future<void> _pasteLocation() async {
    final clip = await Clipboard.getData(Clipboard.kTextPlain);
    final text = clip?.text?.trim();
    if (text == null || text.isEmpty || !mounted) return;
    setState(() {
      _locationController.text = text;
    });
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final coords = parseLatLngPair(_locationController.text)!;
    Navigator.of(context).pop(
      School(
        id: kDepotId,
        name: _nameController.text.trim(),
        lat: coords.lat,
        lng: coords.lng,
        portionCount: 0,
        serveTimeMin: 0,
        isSynthetic: false,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        12,
        16,
        16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Ubah dapur',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppPalette.text,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                    tooltip: 'Tutup',
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const ValueKey('depot-name-field'),
                autovalidateMode: AutovalidateMode.onUserInteraction,
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nama dapur',
                  counterText: '',
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                ),
                maxLength: kMaxNameLength,
                validator: UserDatasetValidation.name,
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const ValueKey('depot-location-field'),
                autovalidateMode: AutovalidateMode.onUserInteraction,
                controller: _locationController,
                decoration: InputDecoration(
                  labelText: 'Lokasi (lat, lng)',
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  hintText: '-7.3335, 112.7355',
                  suffixIcon: IconButton(
                    onPressed: _pasteLocation,
                    icon: const Icon(Icons.content_paste_outlined),
                    tooltip: 'Tempel dari clipboard',
                  ),
                ),
                validator: _validateLocation,
              ),
              const SizedBox(height: 16),
              FilledButton(
                key: const ValueKey('save-depot-button'),
                onPressed: _submit,
                child: const Text('Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CapacityPreviewBar extends StatelessWidget {
  const _CapacityPreviewBar({
    required this.totalPortions,
    required this.totalCapacity,
  });

  final int totalPortions;
  final int totalCapacity;

  @override
  Widget build(BuildContext context) {
    final ratio = totalCapacity > 0
        ? (totalPortions / totalCapacity).clamp(0.0, 1.0)
        : 1.0;
    final over = totalPortions > totalCapacity;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LinearProgressIndicator(
          value: ratio,
          backgroundColor: AppPalette.border,
          color: over ? AppPalette.danger : AppPalette.primary,
          minHeight: 6,
          borderRadius: BorderRadius.circular(999),
        ),
        const SizedBox(height: 6),
        Text(
          over
              ? '$totalPortions / $totalCapacity porsi (Kurang ${totalPortions - totalCapacity})'
              : '$totalPortions / $totalCapacity porsi (Cukup)',
          style: figureStyle(
            TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: over ? AppPalette.danger : AppPalette.primary,
            ),
          ),
        ),
      ],
    );
  }
}
