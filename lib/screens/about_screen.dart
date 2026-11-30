import 'package:flutter/material.dart';

import '../utils/app_theme.dart';
import '../widgets/app_card.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About LPU')),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: const [
                _AboutCard(
                  icon: Icons.flag_outlined,
                  title: 'Mission',
                  body: 'Guided by the ideals of Jose P. Laurel, LPU is committed to advancing and preserving knowledge through research, and to forming skilled professionals with strong values.',
                ),
                SizedBox(height: 12),
                _AboutCard(
                  icon: Icons.visibility_outlined,
                  title: 'Vision',
                  body: 'A world-class university committed to innovation and excellence in the service of God and Country.',
                ),
                SizedBox(height: 12),
                _AboutCard(
                  icon: Icons.favorite_border,
                  title: 'Core Values',
                  body: '• God-centeredness\n• Leadership\n• Integrity\n• Nationalism\n• Collaboration\n• Service Orientation',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AboutCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;

  const _AboutCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppColors.red),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              body,
              style: const TextStyle(
                fontSize: 15,
                height: 1.4,
                color: AppColors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
