import 'package:flutter/material.dart';

import '../utils/responsive.dart';

class DashboardGrid extends StatelessWidget {
  final List<Widget> children;
  final double height;

  const DashboardGrid({super.key, required this.children, this.height = 104});

  @override
  Widget build(BuildContext context) {
    return GridView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: gridColumns(context),
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        mainAxisExtent: height,
      ),
      children: children,
    );
  }
}
