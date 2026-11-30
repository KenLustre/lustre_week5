import 'package:flutter/material.dart';

import '../utils/app_theme.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;

  const AppCard({super.key, required this.child, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: AppColors.white,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: AppTheme.cardShape,
      child: onTap == null ? child : InkWell(onTap: onTap, child: child),
    );
  }
}
