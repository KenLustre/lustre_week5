import 'package:flutter/material.dart';

import '../utils/app_theme.dart';
import 'app_card.dart';

class DashboardTile extends StatelessWidget {
  final String title;
  final IconData icon;

  const DashboardTile({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () {},
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 34, color: AppColors.red),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
