import 'package:flutter/material.dart';
import '../services/calculators.dart';

class UnitConverterTab extends StatefulWidget {
  const UnitConverterTab({super.key});

  @override
  State<UnitConverterTab> createState() => _UnitConverterTabState();
}

class _UnitConverterTabState extends State<UnitConverterTab> {
  final _formKey = GlobalKey<FormState>();
  final _valueController = TextEditingController(text: '1');

  UnitCategory _category = UnitCategory.temperature;
  late String _fromUnit = _category.units.first;
  late String _toUnit = _category.units[1];
  String? _resultText;

  @override
  void initState() {
    super.initState();
    _calculate();
  }

  @override
  void dispose() {
    _valueController.dispose();
    super.dispose();
  }

  void _onCategoryChanged(UnitCategory newCategory) {
    setState(() {
      _category = newCategory;
      _fromUnit = newCategory.units.first;
      _toUnit = newCategory.units[1];
      _calculate();
    });
  }

  void _swapUnits() {
    setState(() {
      final temp = _fromUnit;
      _fromUnit = _toUnit;
      _toUnit = temp;
      _calculate();
    });
  }

  void _calculate() {
    final raw = _valueController.text.trim();
    final parsed = double.tryParse(raw);

    if (raw.isEmpty || parsed == null || parsed.isNaN || parsed.isInfinite) {
      setState(() => _resultText = null);
      return;
    }

    if (!_category.allowsNegative && parsed < 0) {
      setState(() => _resultText = null);
      return;
    }

    final converted = UnitConverterService.convert(
      category: _category,
      fromUnit: _fromUnit,
      toUnit: _toUnit,
      value: parsed,
    );

    setState(() {
      _resultText = '${converted.toStringAsFixed(2)} $_toUnit';
    });
  }

  String? _validateInput(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Enter a value';
    final parsed = double.tryParse(trimmed);
    if (parsed == null || parsed.isNaN || parsed.isInfinite) {
      return 'Enter a valid number';
    }
    if (!_category.allowsNegative && parsed < 0) {
      return '${_category.label} cannot be negative';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final units = _category.units;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SegmentedButton<UnitCategory>(
              segments: UnitCategory.values
                  .map((cat) => ButtonSegment(value: cat, label: Text(cat.label)))
                  .toList(),
              selected: {_category},
              onSelectionChanged: (set) => _onCategoryChanged(set.first),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _valueController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
                signed: true,
              ),
              decoration: InputDecoration(
                labelText: 'Value ($_fromUnit)',
                border: const OutlineInputBorder(),
              ),
              validator: _validateInput,
              onChanged: (_) {
                _formKey.currentState?.validate();
                _calculate();
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _fromUnit,
                    decoration: const InputDecoration(
                      labelText: 'From',
                      border: OutlineInputBorder(),
                    ),
                    items: units
                        .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                        .toList(),
                    onChanged: (val) {
                      if (val == null) return;
                      setState(() => _fromUnit = val);
                      _calculate();
                    },
                  ),
                ),
                IconButton(
                  onPressed: _swapUnits,
                  tooltip: 'Swap units',
                  icon: const Icon(Icons.swap_horiz),
                ),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _toUnit,
                    decoration: const InputDecoration(
                      labelText: 'To',
                      border: OutlineInputBorder(),
                    ),
                    items: units
                        .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                        .toList(),
                    onChanged: (val) {
                      if (val == null) return;
                      setState(() => _toUnit = val);
                      _calculate();
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  _calculate();
                }
              },
              icon: const Icon(Icons.calculate),
              label: const Text('Convert'),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text('Converted Result'),
                    const SizedBox(height: 8),
                    Text(
                      _resultText ?? 'Check input values',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
