import 'package:flutter/material.dart';
import 'package:mbg_map_batch_go/data/data.dart';

import '../input_selection.dart';

/// Layar Input: pilih data sekolah, kendaraan, kondisi jalan, menu, suhu,
/// dan metode. Tekan "Jalankan" untuk mengirim [InputSelection] ke [onSubmit].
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
  MethodChoice _method = MethodChoice.b1Greedy;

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
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<DatasetChoice>(
            initialValue: _dataset,
            decoration: const InputDecoration(labelText: 'Data sekolah'),
            isExpanded: true,
            items: [
              for (final c in DatasetChoice.values)
                DropdownMenuItem(value: c, child: Text(c.label)),
            ],
            onChanged: (v) => setState(() => _dataset = v ?? _dataset),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _vehicleCountController,
            decoration: const InputDecoration(labelText: 'Jumlah kendaraan'),
            keyboardType: TextInputType.number,
            validator: (v) => InputValidation.vehicleCount(int.tryParse(v?.trim() ?? '')),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _capacityController,
            decoration: const InputDecoration(
              labelText: 'Kapasitas per kendaraan (porsi)',
            ),
            keyboardType: TextInputType.number,
            validator: (v) => InputValidation.vehicleCapacity(int.tryParse(v?.trim() ?? '')),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            title: const Text('Kondisi jalan macet'),
            value: _isTrafficJam,
            onChanged: (v) => setState(() => _isTrafficJam = v),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<MenuType>(
            initialValue: _menuType,
            decoration: const InputDecoration(labelText: 'Jenis menu'),
            items: const [
              DropdownMenuItem(value: MenuType.normal, child: Text('Normal')),
              DropdownMenuItem(
                value: MenuType.eggOrCoconutMilk,
                child: Text('Telur atau santan'),
              ),
            ],
            onChanged: (v) => setState(() => _menuType = v ?? _menuType),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<TemperatureLevel>(
            initialValue: _temperature,
            decoration: const InputDecoration(labelText: 'Suhu makanan'),
            items: const [
              DropdownMenuItem(value: TemperatureLevel.hot, child: Text('Panas')),
              DropdownMenuItem(value: TemperatureLevel.warm, child: Text('Hangat')),
              DropdownMenuItem(
                value: TemperatureLevel.ambient,
                child: Text('Suhu ruang'),
              ),
            ],
            onChanged: (v) => setState(() => _temperature = v ?? _temperature),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<MethodChoice>(
            initialValue: _method,
            decoration: const InputDecoration(labelText: 'Metode'),
            isExpanded: true,
            items: [
              for (final m in MethodChoice.values)
                DropdownMenuItem(
                  value: m,
                  enabled: m.isAvailable,
                  child: Text(m.label),
                ),
            ],
            onChanged: (v) => setState(() => _method = v ?? _method),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: widget.busy ? null : _submit,
            child: Text(widget.busy ? 'Sedang berjalan...' : 'Jalankan'),
          ),
        ],
      ),
    );
  }
}
