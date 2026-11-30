import 'package:flutter/material.dart';

import '../models/programme.dart';
import '../models/student_record.dart';
import '../screens/registration_screen.dart';
import '../services/student_storage.dart';
import 'primary_button.dart';
import 'saved_student_card.dart';
import 'section_title.dart';
import 'stat_card.dart';

class StudentSection extends StatefulWidget {
  const StudentSection({super.key});

  @override
  State<StudentSection> createState() => _StudentSectionState();
}

class _StudentSectionState extends State<StudentSection> {
  late Future<SavedStudent?> _saved;

  @override
  void initState() {
    super.initState();
    _saved = StudentStorage.loadFromPreferences();
  }

  Future<void> _openRegistration() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const RegistrationScreen()),
    );
    if (!mounted) return;
    setState(() {
      _saved = StudentStorage.loadFromPreferences();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Exercise 7: phone = vertical, tablet = horizontal
    final isTablet = MediaQuery.of(context).size.width > 600;
    final totalStudents = Programme.all.fold<int>(
      0,
      (sum, p) => sum + p.students,
    );

    final cards = <Widget>[
      StatCard(
        icon: Icons.people,
        title: 'Students',
        value: '$totalStudents',
        caption: 'Total Students',
      ),
      StatCard(
        icon: Icons.school,
        title: 'Programs',
        value: '${Programme.all.length}',
        caption: 'Active Programs',
      ),
      const StatCard(
        icon: Icons.location_city,
        title: 'Campus',
        value: 'LPU Cavite',
        caption: 'Current Semester: 1st Sem',
      ),
    ];

    final Widget layout = isTablet
        ? Row(
            children: [
              for (int i = 0; i < cards.length; i++) ...[
                Expanded(child: cards[i]),
                if (i != cards.length - 1) const SizedBox(width: 12),
              ],
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (int i = 0; i < cards.length; i++) ...[
                cards[i],
                if (i != cards.length - 1) const SizedBox(height: 12),
              ],
            ],
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionTitle('Student Information'),
        layout,
        const SizedBox(height: 12),
        FutureBuilder<SavedStudent?>(
          future: _saved,
          builder: (context, snapshot) =>
              SavedStudentCard(student: snapshot.data),
        ),
        const SizedBox(height: 12),
        PrimaryButton(label: 'Register Student', onPressed: _openRegistration),
      ],
    );
  }
}
