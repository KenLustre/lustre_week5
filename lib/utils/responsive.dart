import 'package:flutter/material.dart';

/// Phone = 2 columns, Tablet (width > 600) = 4 columns
int gridColumns(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  return width > 600 ? 4 : 2;
}
