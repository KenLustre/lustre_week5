import 'package:flutter/material.dart';

import 'screens/dashboard_screen.dart';
import 'services/app_data.dart';
import 'services/device_data.dart';
import 'utils/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Exercise 7: auto-load saved records on startup
  await AppData.instance.loadStudents();
  await DeviceData.instance.load();

  runApp(const MyApp());

  // Activity 6.1: fetch now, then every 15 seconds
  AppData.instance.startAutoSync();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const DashboardScreen(),
    );
  }
}
