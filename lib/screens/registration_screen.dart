import 'package:flutter/material.dart';

import '../models/programme.dart';
import '../utils/app_theme.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';
import '../widgets/section_title.dart';
import 'summary_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _nameController = TextEditingController();
  final _idController = TextEditingController();
  final _emailController = TextEditingController();
  final _contactController = TextEditingController();
  final _addressController = TextEditingController();

  static final List<String> _programs = Programme.all
      .map((p) => '${p.code} - ${p.name}')
      .toList();
  static const List<String> _years = [
    '1st Year',
    '2nd Year',
    '3rd Year',
    '4th Year',
  ];

  String? _program;
  String? _year;

  @override
  void dispose() {
    _nameController.dispose();
    _idController.dispose();
    _emailController.dispose();
    _contactController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  void _submit() {
    final name = _nameController.text.trim();
    final id = _idController.text.trim();
    final email = _emailController.text.trim();

    // Exercise 3: validation with SnackBar
    if (name.isEmpty) {
      _showMessage('Please enter the student name');
      return;
    }
    if (id.isEmpty) {
      _showMessage('Please enter the student ID');
      return;
    }
    if (email.isEmpty) {
      _showMessage('Please enter the email address');
      return;
    }
    final emailOk = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email);
    if (!emailOk) {
      _showMessage('Please enter a valid email address');
      return;
    }
    if (_program == null) {
      _showMessage('Please select a program');
      return;
    }
    if (_year == null) {
      _showMessage('Please select a year level');
      return;
    }

    // Part 4: pass data through the constructor
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SummaryScreen(
          studentName: name,
          studentId: id,
          email: email,
          program: _program!,
          yearLevel: _year!,
          contact: _contactController.text.trim(),
          address: _addressController.text.trim(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Registration')),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SectionTitle('Required'),
                  AppTextField(
                    controller: _nameController,
                    label: 'Student Name',
                  ),
                  const SizedBox(height: 12),
                  AppTextField(controller: _idController, label: 'Student ID'),
                  const SizedBox(height: 12),
                  AppTextField(
                    controller: _emailController,
                    label: 'Email Address',
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 12),
                  _DropdownBox(
                    hint: 'Program',
                    value: _program,
                    items: _programs,
                    onChanged: (v) => setState(() => _program = v),
                  ),
                  const SizedBox(height: 12),
                  _DropdownBox(
                    hint: 'Year Level',
                    value: _year,
                    items: _years,
                    onChanged: (v) => setState(() => _year = v),
                  ),
                  const SectionTitle('Optional'),
                  AppTextField(
                    controller: _contactController,
                    label: 'Contact Number',
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 12),
                  AppTextField(
                    controller: _addressController,
                    label: 'Address',
                    keyboardType: TextInputType.multiline,
                    maxLines: 3,
                  ),
                  const SizedBox(height: 24),
                  PrimaryButton(label: 'Submit', onPressed: _submit),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DropdownBox extends StatelessWidget {
  final String hint;
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _DropdownBox({
    required this.hint,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: DropdownButton<String>(
        value: value,
        isExpanded: true,
        underline: const SizedBox(),
        borderRadius: BorderRadius.circular(14),
        dropdownColor: AppColors.white,
        hint: Text(
          hint,
          style: const TextStyle(color: AppColors.secondaryText),
        ),
        items: items
            .map(
              (i) => DropdownMenuItem<String>(
                value: i,
                child: Text(i, overflow: TextOverflow.ellipsis),
              ),
            )
            .toList(),
        onChanged: onChanged,
      ),
    );
  }
}
