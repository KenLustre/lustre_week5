import 'package:flutter/material.dart';

import '../utils/app_theme.dart';
import 'app_card.dart';

class ActivityFeed extends StatelessWidget {
  const ActivityFeed({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppCard(
      child: SizedBox(
        height: 96,
        child: Center(
          child: Text(
            'No Activity Available',
            style: TextStyle(fontSize: 15, color: AppColors.secondaryText),
          ),
        ),
      ),
    );
  }
}
