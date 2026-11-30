import 'package:flutter/material.dart';

import '../utils/app_theme.dart';
import 'app_card.dart';

class ProfileCard extends StatelessWidget {
  final String name;
  final String programme;
  final String campus;
  final String device;

  const ProfileCard({
    super.key,
    this.name = 'Ken Louis Q. Lustre',
    this.programme = 'BS Information Technology',
    this.campus = 'LPU Cavite',
    this.device = 'Honor 600',
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 30,
              backgroundColor: AppColors.maroonTint,
              child: Icon(Icons.person, color: AppColors.maroon, size: 32),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    programme,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.secondaryText,
                    ),
                  ),
                  Text(
                    campus,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.secondaryText,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.smartphone,
                        size: 16,
                        color: AppColors.maroon,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          device,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: AppColors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
