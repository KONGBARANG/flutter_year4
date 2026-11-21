import 'package:flutter/material.dart';

class AgreeCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const AgreeCheckbox({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      title: const Text('យល់ព្រមលក្ខខណ្ឌ'),
      value: value,
      controlAffinity: ListTileControlAffinity.leading,
      onChanged: (v) => onChanged(v ?? false),
    );
  }
}