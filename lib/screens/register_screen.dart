import 'package:flutter/material.dart';
import '../models/student.dart';
import '../widgets/age_slider.dart';
import '../widgets/agree_checkbox.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/gender_dropdown.dart';
import '../widgets/shift_radio.dart';
import '../widgets/summary_dialog.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();

  String? _gender;
  double _age = 18;
  String _shift = 'ព្រឹក';
  bool _agree = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    if (!_agree) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('សូមយល់ព្រមលក្ខខណ្ឌជាមុនសិន')),
      );
      return;
    }

    final student = Student(
      name: _nameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      gender: _gender!,
      age: _age.round(),
      shift: _shift,
      agree: _agree,
    );
    showSummaryDialog(context, student);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ទម្រង់ចុះឈ្មោះ')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                controller: _nameCtrl,
                label: 'ឈ្មោះ',
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'សូមបញ្ចូលឈ្មោះ' : null,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _emailCtrl,
                label: 'អ៊ីមែល',
                keyboardType: TextInputType.emailAddress,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'សូមបញ្ចូលអ៊ីមែល';
                  if (!v.contains('@') || !v.contains('.')) {
                    return 'អ៊ីមែលមិនត្រឹមត្រូវ';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              GenderDropdown(
                value: _gender,
                onChanged: (v) => setState(() => _gender = v),
              ),
              const SizedBox(height: 16),
              AgeSlider(
                value: _age,
                onChanged: (v) => setState(() => _age = v),
              ),
              ShiftRadio(
                value: _shift,
                onChanged: (v) => setState(() => _shift = v),
              ),
              AgreeCheckbox(
                value: _agree,
                onChanged: (v) => setState(() => _agree = v),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _save,
                  child: const Text('Save'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}