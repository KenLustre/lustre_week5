import 'package:flutter/material.dart';

import '../models/student.dart';
import '../services/app_data.dart';

class StudentFormScreen extends StatefulWidget {
  final Student? student; // null = Add, not null = Edit

  const StudentFormScreen({super.key, this.student});

  @override
  State<StudentFormScreen> createState() => _StudentFormScreenState();
}

class _StudentFormScreenState extends State<StudentFormScreen> {
  final data = AppData.instance;

  late final TextEditingController _idController;
  late final TextEditingController _nameController;
  late final TextEditingController _gradeController;
  late final TextEditingController _emailController;
  late final TextEditingController _contactController;
  late String _course;
  late String _yearLevel;

  bool get _isEdit => widget.student != null;

  @override
  void initState() {
    super.initState();
    final s = widget.student;
    _idController = TextEditingController(text: s?.id ?? '');
    _nameController = TextEditingController(text: s?.name ?? '');
    _gradeController = TextEditingController(
      text: s == null ? '' : s.grade.toString(),
    );
    _emailController = TextEditingController(text: s?.email ?? '');
    _contactController = TextEditingController(text: s?.contactNumber ?? '');
    _course = s?.course ?? courses.first;
    _yearLevel = s?.yearLevel ?? yearLevels.first;
  }

  @override
  void dispose() {
    _idController.dispose();
    _nameController.dispose();
    _gradeController.dispose();
    _emailController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _save() async {
    final id = _idController.text.trim();
    final name = _nameController.text.trim();
    final gradeText = _gradeController.text.trim();
    final email = _emailController.text.trim();
    final contact = _contactController.text.trim();

    if (id.isEmpty || name.isEmpty || gradeText.isEmpty || email.isEmpty) {
      _showMessage('Please fill in all required fields');
      return;
    }

    final grade = double.tryParse(gradeText);
    if (grade == null || grade < 0 || grade > 100) {
      _showMessage('Grade must be a number from 0 to 100');
      return;
    }

    if (!email.contains('@')) {
      _showMessage('Enter a valid email address');
      return;
    }

    if (data.idExists(id, exceptId: widget.student?.id)) {
      _showMessage('Student ID already exists');
      return;
    }

    final student = Student(
      id: id,
      name: name,
      course: _course,
      grade: grade,
      email: email,
      yearLevel: _yearLevel,
      contactNumber: contact,
    );

    if (_isEdit) {
      await data.updateStudent(widget.student!.id, student);
    } else {
      await data.addStudent(student);
    }

    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isEdit ? 'Edit Student' : 'Add Student')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _idController,
              decoration: const InputDecoration(
                labelText: 'Student ID *',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Name *',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _course,
              decoration: const InputDecoration(
                labelText: 'Course',
                border: OutlineInputBorder(),
              ),
              items: courses
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) => setState(() => _course = v!),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _yearLevel,
              decoration: const InputDecoration(
                labelText: 'Year Level',
                border: OutlineInputBorder(),
              ),
              items: yearLevels
                  .map((y) => DropdownMenuItem(value: y, child: Text(y)))
                  .toList(),
              onChanged: (v) => setState(() => _yearLevel = v!),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _gradeController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Grade (0-100) *',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email *',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _contactController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Contact Number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _save,
                icon: const Icon(Icons.save),
                label: const Text('Save'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
