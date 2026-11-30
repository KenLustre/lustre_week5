import 'package:flutter/material.dart';

import '../models/student_record.dart';
import '../utils/app_theme.dart';
import 'app_card.dart';

class SavedStudentCard extends StatelessWidget {
  final SavedStudent? student;

  const SavedStudentCard({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    final s = student;

    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Last Saved Student',
              style: TextStyle(fontSize: 13, color: AppColors.secondaryText),
            ),
            const SizedBox(height: 6),
            if (s == null)
              const Text(
                'No saved record yet',
                style: TextStyle(fontSize: 16, color: AppColors.black),
              )
            else ...[
              Text(
                s.name,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'ID: ${s.studentId}',
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.secondaryText,
                ),
              ),
              Text(
                s.program,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.secondaryText,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
