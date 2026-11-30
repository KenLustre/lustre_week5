import 'package:flutter/material.dart';

import '../services/app_data.dart';
import '../widgets/sync_status_card.dart';

class OnlineDirectoryScreen extends StatelessWidget {
  const OnlineDirectoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = AppData.instance;

    return Scaffold(
      appBar: AppBar(title: const Text('Online Directory')),
      floatingActionButton: FloatingActionButton(
        onPressed: data.fetchUsers,
        child: const Icon(Icons.sync),
      ),
      body: ListenableBuilder(
        listenable: data,
        builder: (context, _) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                child: SyncStatusCard(data: data),
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: data.fetchUsers,
                  child: data.onlineUsers.isEmpty
                      ? ListView(
                          children: const [
                            SizedBox(height: 120),
                            Center(child: Text('No users retrieved yet')),
                          ],
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: data.onlineUsers.length,
                          itemBuilder: (context, index) {
                            final u = data.onlineUsers[index];
                            return Card(
                              child: ListTile(
                                leading: CircleAvatar(child: Text(u.name[0])),
                                title: Text(u.name),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(u.email),
                                    Text(u.phone),
                                    Text(u.company),
                                  ],
                                ),
                                isThreeLine: true,
                              ),
                            );
                          },
                        ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
