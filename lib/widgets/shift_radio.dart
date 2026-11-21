import 'package:flutter/material.dart';

class ShiftRadio extends StatelessWidget {
  final String value;
  final ValueChanged<String> onChanged;

  const ShiftRadio({super.key, required this.value, required this.onChanged});

  static const _shifts = ['ព្រឹក', 'រសៀល', 'ល្ងាច'];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('វេនសិក្សា'),
        ..._shifts.map(
          (s) => RadioListTile<String>(
            title: Text(s),
            value: s,
            groupValue: value,
            onChanged: (v) => onChanged(v!),
          ),
        ),
      ],
    );
  }
}