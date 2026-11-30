import 'package:flutter/material.dart';

import '../models/student_record.dart';
import '../services/student_storage.dart';
import '../widgets/primary_button.dart';
import '../widgets/summary_tile.dart';
import 'storage_confirmation_screen.dart';

class SummaryScreen extends StatefulWidget {
  final String studentName;
  final String studentId;
  final String email;
  final String program;
  final String yearLevel;
  final String contact;
  final String address;

  const SummaryScreen({
    super.key,
    required this.studentName,
    required this.studentId,
    required this.email,
    required this.program,
    required this.yearLevel,
    this.contact = '',
    this.address = '',
  });

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  bool _saving = false;

  Future<void> _saveAndExport() async {
    setState(() => _saving = true);

    final record = StudentRecord(
      name: widget.studentName,
      studentId: widget.studentId,
      email: widget.email,
      program: widget.program,
      yearLevel: widget.yearLevel,
      contact: widget.contact,
      address: widget.address,
    );

    try {
      await StudentStorage.saveToPreferences(record);
      final result = await StudentStorage.exportToFile(record);
      if (!mounted) return;
      setState(() => _saving = false);
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => StorageConfirmationScreen(result: result),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Save failed: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final fields = <List<String>>[
      ['Student Name', widget.studentName],
      ['Student ID', widget.studentId],
      ['Email Address', widget.email],
      ['Program', widget.program],
      ['Year Level', widget.yearLevel],
      ['Contact Number', widget.contact],
      ['Address', widget.address],
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Summary')),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: [
                for (final f in fields) ...[
                  SummaryTile(label: f[0], value: f[1]),
                  const SizedBox(height: 12),
                ],
                const SizedBox(height: 12),
                PrimaryButton(
                  label: 'Save & Export',
                  loading: _saving,
                  onPressed: _saveAndExport,
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Edit Information'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
