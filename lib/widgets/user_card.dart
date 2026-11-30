import 'package:flutter/material.dart';

import '../utils/app_theme.dart';
import 'app_card.dart';
import 'info_line.dart';

class UserCard extends StatelessWidget {
  final dynamic user;

  const UserCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final name = '${user['name']}';
    final company = user['company'] is Map
        ? '${user['company']['name']}'
        : 'N/A';
    final initial = name.isNotEmpty ? name[0].toUpperCase() : '?';

    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: AppColors.redTint,
              child: Text(
                initial,
                style: const TextStyle(
                  color: AppColors.red,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  InfoLine(icon: Icons.mail_outline, text: '${user['email']}'),
                  const SizedBox(height: 4),
                  InfoLine(
                    icon: Icons.phone_outlined,
                    text: '${user['phone']}',
                  ),
                  const SizedBox(height: 4),
                  InfoLine(icon: Icons.business_outlined, text: company),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
