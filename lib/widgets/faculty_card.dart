import 'package:flutter/material.dart';

import '../models/faculty.dart';
import '../utils/app_theme.dart';
import 'app_card.dart';
import 'info_line.dart';

class FacultyCard extends StatelessWidget {
  final Faculty faculty;

  const FacultyCard({super.key, required this.faculty});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(
              radius: 24,
              backgroundColor: AppColors.redTint,
              child: Icon(Icons.person_outline, color: AppColors.red),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    faculty.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                    ),
                  ),
                  Text(
                    faculty.department,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.secondaryText,
                    ),
                  ),
                  const SizedBox(height: 8),
                  InfoLine(icon: Icons.mail_outline, text: faculty.email),
                  const SizedBox(height: 4),
                  InfoLine(icon: Icons.phone_outlined, text: faculty.contact),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
