import 'package:flutter/material.dart';

import '../services/app_data.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void _message(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _confirmReset(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset Database'),
        content: const Text('This will delete ALL student records. Continue?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );

    if (ok == true) {
      await AppData.instance.resetStudents();
      if (!context.mounted) return;
      _message(context, 'Database reset');
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = AppData.instance;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.refresh),
            title: const Text('Refresh Dashboard'),
            subtitle: const Text('Recalculate statistics from saved records'),
            onTap: () async {
              await data.refreshDashboard();
              if (!context.mounted) return;
              _message(context, 'Dashboard refreshed');
            },
          ),
          ListTile(
            leading: const Icon(Icons.sync),
            title: const Text('Sync Data'),
            subtitle: const Text('Retrieve online users from the API'),
            onTap: () async {
              await data.fetchUsers();
              if (!context.mounted) return;
              _message(
                context,
                data.syncStatus == SyncStatus.success
                    ? 'Sync successful'
                    : data.syncStatus == SyncStatus.offline
                    ? 'Offline'
                    : 'Sync failed',
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.delete_forever, color: Colors.red),
            title: const Text('Reset Database'),
            subtitle: const Text('Delete all student records'),
            onTap: () => _confirmReset(context),
          ),
        ],
      ),
    );
  }
}
