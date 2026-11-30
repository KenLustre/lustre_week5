import 'package:flutter/material.dart';

import '../services/app_data.dart';
import '../utils/time_format.dart';

class SyncStatusCard extends StatelessWidget {
  final AppData data;

  const SyncStatusCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final (icon, color, label) = switch (data.syncStatus) {
      SyncStatus.success => (
        Icons.check_circle,
        Colors.green,
        'Sync Successful',
      ),
      SyncStatus.failed => (Icons.error, Colors.red, 'Sync Failed'),
      SyncStatus.offline => (Icons.cloud_off, Colors.grey, 'Offline'),
      SyncStatus.syncing => (Icons.sync, Colors.blue, 'Syncing...'),
      SyncStatus.idle => (Icons.sync, Colors.grey, 'Waiting for sync'),
    };

    final isOnline = data.syncStatus != SyncStatus.offline;
    final lastText = data.lastUpdated == null
        ? '--'
        : formatTime(data.lastUpdated!);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const Divider(),
            Text('Online: ${isOnline ? "Yes" : "No"}'),
            Text('Last Updated: $lastText'),
            Text('Users Retrieved: ${data.onlineUsers.length}'),
          ],
        ),
      ),
    );
  }
}
