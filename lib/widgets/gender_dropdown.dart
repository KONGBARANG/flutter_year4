import 'package:flutter/material.dart';

class GenderDropdown extends StatelessWidget {
  final String? value;
  final ValueChanged<String?> onChanged;

  const GenderDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  static const _genders = ['ប្រុស', 'ស្រី'];

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: const InputDecoration(
        labelText: 'ភេទ',
        border: OutlineInputBorder(),
      ),
      items: _genders
          .map((g) => DropdownMenuItem(value: g, child: Text(g)))
          .toList(),
      onChanged: onChanged,
      validator: (v) => v == null ? 'សូមជ្រើសរើសភេទ' : null,
    );
  }
}