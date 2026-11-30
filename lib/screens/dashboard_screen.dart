import 'package:flutter/material.dart';

import '../services/device_data.dart';
import 'accelerometer_screen.dart';
import 'camera_screen.dart';
import 'compass_screen.dart';
import 'device_dashboard_screen.dart';
import 'gallery_screen.dart';
import 'gyroscope_screen.dart';
import '../services/app_data.dart';
import '../widgets/action_tile.dart';
import '../widgets/profile_card.dart'; // Week 1
import '../widgets/stat_card.dart';
import '../widgets/sync_status_card.dart';
import 'about_screen.dart'; // Week 3
import 'online_directory_screen.dart';
import 'registration_screen.dart'; // Week 3
import 'settings_screen.dart';
import 'student_list_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final data = AppData.instance;

  void _open(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  Future<void> _refresh() async {
    await data.refreshDashboard();
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Dashboard refreshed')));
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final columns = width > 600 ? 4 : 2;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Management Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh Dashboard',
            onPressed: _refresh,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: data.fetchUsers,
        child: const Icon(Icons.sync),
      ),
      body: ListenableBuilder(
        listenable: data,
        builder: (context, _) {
          final top = data.topPerformer;

          return ListView(
            padding: const EdgeInsets.all(12),
            children: [
              const ProfileCard(), // Week 1
              const SizedBox(height: 8),
              SyncStatusCard(data: data),
              const SizedBox(height: 12),
              const Text(
                'Overview',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              GridView.count(
                crossAxisCount: columns,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 1.4,
                children: [
                  StatCard(
                    icon: Icons.people,
                    title: 'Total Students',
                    value: '${data.totalStudents}',
                    caption: 'Registered records',
                  ),
                  StatCard(
                    icon: Icons.bar_chart,
                    title: 'Average Grade',
                    value: data.averageGrade.toStringAsFixed(1),
                    caption: 'All students',
                  ),
                  StatCard(
                    icon: Icons.emoji_events,
                    title: 'Top Performer',
                    value: top == null ? 'N/A' : top.name,
                    caption: top == null
                        ? 'No records yet'
                        : 'Grade ${top.grade.toStringAsFixed(1)}',
                  ),
                  StatCard(
                    icon: Icons.cloud,
                    title: 'Online Users (API)',
                    value: '${data.onlineUsers.length}',
                    caption: 'Retrieved from API',
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.star, color: Colors.amber),
                  title: const Text('Highest Grade'),
                  trailing: Text(
                    data.highestGrade.toStringAsFixed(1),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Quick Actions',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              GridView.count(
                crossAxisCount: columns,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 1.3,
                children: [
                  ActionTile(
                    title: 'Student Records',
                    icon: Icons.school,
                    onTap: () => _open(const StudentListScreen()),
                  ),
                  ActionTile(
                    title: 'Online Directory',
                    icon: Icons.public,
                    onTap: () => _open(const OnlineDirectoryScreen()),
                  ),
                  ActionTile(
                    title: 'Settings',
                    icon: Icons.settings,
                    onTap: () => _open(const SettingsScreen()),
                  ),
                  ActionTile(
                    title: 'Registration (Week 3)',
                    icon: Icons.app_registration,
                    onTap: () => _open(const RegistrationScreen()), // Week 3
                  ),
                  ActionTile(
                    title: 'About LPU (Week 3)',
                    icon: Icons.info,
                    onTap: () => _open(const AboutScreen()), // Week 3
                  ),
                  ActionTile(
                    title: 'Device Dashboard',
                    icon: Icons.devices,
                    onTap: () => _open(const DeviceDashboardScreen()),
                  ),
                  ActionTile(
                    title: 'Camera',
                    icon: Icons.camera_alt,
                    onTap: () => _open(const CameraScreen()),
                  ),
                  ActionTile(
                    title: 'Gallery',
                    icon: Icons.photo_library,
                    onTap: () => _open(const GalleryScreen()),
                  ),
                  ActionTile(
                    title: 'Accelerometer',
                    icon: Icons.speed,
                    onTap: () => _open(const AccelerometerScreen()),
                  ),
                  ActionTile(
                    title: 'Gyroscope',
                    icon: Icons.threed_rotation,
                    onTap: () => _open(const GyroscopeScreen()),
                  ),
                  ActionTile(
                    title: 'Compass',
                    icon: Icons.explore,
                    onTap: () => _open(const CompassScreen()),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Card(
                child: ListTile(
                  leading: Icon(Icons.history),
                  title: Text('Recent Activity'),
                  subtitle: Text('No Activity Available'),
                ),
              ),
              ListenableBuilder(
                listenable: DeviceData.instance,
                builder: (context, _) {
                  final items = DeviceData.instance.activity.take(5).toList();
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.history),
                      title: const Text('Recent Activity'),
                      subtitle: Text(
                        items.isEmpty
                            ? 'No Activity Available'
                            : items.join('\n'),
                      ),
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
