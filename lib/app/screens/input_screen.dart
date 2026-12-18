import 'package:flutter/material.dart';
import 'package:mbg_map_batch_go/data/data.dart';

import '../app_palette.dart';
import '../input_selection.dart';

InputDecoration _fieldDecoration(String label) => InputDecoration(
  labelText: label,
  floatingLabelBehavior: FloatingLabelBehavior.always,
);

/// Layar Input, dibagi tiga kartu (DESIGN.md §4): Skenario, Kendaraan, Metode.
/// Tekan "Jalankan" untuk mengirim [InputSelection] ke [onSubmit].
class InputScreen extends StatefulWidget {
  const InputScreen({super.key, this.onSubmit, this.busy = false});

  final ValueChanged<InputSelection>? onSubmit;

  /// True saat skenario sebelumnya masih berjalan. Tombol dinonaktifkan.
  final bool busy;

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final _formKey = GlobalKey<FormState>();
  final _vehicleCountController = TextEditingController(text: '3');
  final _capacityController = TextEditingController(text: '1100');

  DatasetChoice _dataset = DatasetChoice.real6;
  bool _isTrafficJam = false;
  MenuType _menuType = MenuType.normal;
  TemperatureLevel _temperature = TemperatureLevel.hot;
  MethodChoice _method = MethodChoice.integrated;

  @override
  void dispose() {
    _vehicleCountController.dispose();
    _capacityController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final selection = InputSelection(
      dataset: _dataset,
      method: _method,
      config: ScenarioConfig(
        vehicleCount: int.parse(_vehicleCountController.text.trim()),
        vehicleCapacity: int.parse(_capacityController.text.trim()),
        isTrafficJam: _isTrafficJam,
        menuType: _menuType,
        temperatureLevel: _temperature,
      ),
    );
    widget.onSubmit?.call(selection);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        key: const ValueKey('screen-input'),
        padding: const EdgeInsets.all(12),
        children: [
          _Section(
            title: 'Skenario',
            children: [
              DropdownButtonFormField<DatasetChoice>(
                initialValue: _dataset,
                decoration: _fieldDecoration('Data sekolah'),
                isExpanded: true,
                items: [
                  for (final c in DatasetChoice.values)
                    DropdownMenuItem(value: c, child: Text(c.label)),
                ],
                onChanged: (v) => setState(() => _dataset = v ?? _dataset),
              ),
              const SizedBox(height: 12),
              _ChoiceRow<TemperatureLevel>(
                label: 'Suhu makanan',
                value: _temperature,
                options: const [
                  (TemperatureLevel.hot, 'Panas'),
                  (TemperatureLevel.warm, 'Hangat'),
                  (TemperatureLevel.ambient, 'Suhu ruang'),
                ],
                onChanged: (v) => setState(() => _temperature = v),
              ),
              const SizedBox(height: 12),
              _ChoiceRow<MenuType>(
                label: 'Jenis menu',
                value: _menuType,
                options: const [
                  (MenuType.normal, 'Normal'),
                  (MenuType.eggOrCoconutMilk, 'Telur atau santan'),
                ],
                onChanged: (v) => setState(() => _menuType = v),
              ),
              const SizedBox(height: 12),
              _ChoiceRow<bool>(
                label: 'Kondisi jalan',
                value: _isTrafficJam,
                options: const [(false, 'Lancar'), (true, 'Macet')],
                onChanged: (v) => setState(() => _isTrafficJam = v),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _Section(
            title: 'Kendaraan',
            children: [
              TextFormField(
                controller: _vehicleCountController,
                decoration: _fieldDecoration('Jumlah kendaraan'),
                keyboardType: TextInputType.number,
                validator: (v) =>
                    InputValidation.vehicleCount(int.tryParse(v?.trim() ?? '')),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _capacityController,
                decoration: _fieldDecoration('Kapasitas per kendaraan (porsi)'),
                keyboardType: TextInputType.number,
                validator: (v) => InputValidation.vehicleCapacity(
                  int.tryParse(v?.trim() ?? ''),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _Section(
            title: 'Metode',
            children: [
              DropdownButtonFormField<MethodChoice>(
                initialValue: _method,
                decoration: _fieldDecoration('Metode'),
                isExpanded: true,
                items: [
                  for (final m in MethodChoice.values)
                    DropdownMenuItem(value: m, child: Text(m.label)),
                ],
                onChanged: (v) => setState(() => _method = v ?? _method),
              ),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppPalette.primary,
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(48),
            ),
            onPressed: widget.busy ? null : _submit,
            child: Text(widget.busy ? 'Sedang berjalan…' : 'Jalankan'),
          ),
        ],
      ),
    );
  }
}

/// Pilihan 2–3 opsi sebagai chip (DESIGN.md §4). Label di atas, pilihan aktif
/// diberi centang dan tepi `primary`, tidak hanya warna.
class _ChoiceRow<T> extends StatelessWidget {
  const _ChoiceRow({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String label;
  final T value;
  final List<(T, String)> options;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: AppPalette.textMuted),
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (optionValue, text) in options)
              ChoiceChip(
                label: Text(text),
                selected: optionValue == value,
                showCheckmark: true,
                checkmarkColor: AppPalette.primary,
                selectedColor: AppPalette.highlight,
                backgroundColor: AppPalette.card,
                labelStyle: const TextStyle(
                  color: AppPalette.text,
                  fontSize: 14,
                ),
                side: BorderSide(
                  color: optionValue == value
                      ? AppPalette.primary
                      : AppPalette.border,
                ),
                onSelected: (_) => onChanged(optionValue),
              ),
          ],
        ),
      ],
    );
  }
}

/// Kartu bagian form: judul tebal di atas, isi di bawah. Tanpa bayangan.
class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    // Material, bukan Container: SwitchListTile di dalamnya butuh Material
    // sebagai leluhur terdekat agar efek sentuhnya tampil.
    return Material(
      color: AppPalette.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppPalette.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppPalette.text,
              ),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }
}
