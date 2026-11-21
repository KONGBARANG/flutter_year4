import 'package:flutter/material.dart';
import '../models/student.dart';

void showSummaryDialog(BuildContext context, Student s) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('ព័ត៌មានដែលបានបញ្ចូល'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('ឈ្មោះ: ${s.name}'),
          Text('អ៊ីមែល: ${s.email}'),
          Text('ភេទ: ${s.gender}'),
          Text('អាយុ: ${s.age} ឆ្នាំ'),
          Text('វេនសិក្សា: ${s.shift}'),
          Text('យល់ព្រមលក្ខខណ្ឌ: ${s.agree ? "បាទ/ចាស" : "ទេ"}'),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('យល់ព្រម'),
        ),
      ],
    ),
  );
}