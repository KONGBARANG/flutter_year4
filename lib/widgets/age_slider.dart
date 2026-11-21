import 'package:flutter/material.dart';

class AgeSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;

  const AgeSlider({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('អាយុ: ${value.round()} ឆ្នាំ'),
        Slider(
          value: value,
          min: 10,
          max: 60,
          divisions: 50,
          label: value.round().toString(),
          onChanged: onChanged,
        ),
      ],
    );
  }
}