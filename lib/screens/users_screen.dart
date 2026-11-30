import 'package:flutter/material.dart';

import '../services/api_service.dart';
import '../utils/app_theme.dart';
import '../widgets/dashboard_grid.dart';
import '../widgets/kpi_card.dart';
import '../widgets/section_title.dart';
import '../widgets/user_card.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  late Future<List<dynamic>> _future;

  @override
  void initState() {
    super.initState();
    _future = ApiService.getUsers();
  }

  void _reload() {
    setState(() {
      _future = ApiService.getUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LPU Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _reload,
          ),
        ],
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.red),
            );
          }

          if (snapshot.hasError) {
            return _ErrorView(message: '${snapshot.error}', onRetry: _reload);
          }

          final users = snapshot.data ?? [];

          // Challenge 4: values computed from the API data
          final companies = users
              .map(
                (u) => (u is Map && u['company'] is Map)
                    ? u['company']['name']
                    : null,
              )
              .where((c) => c != null)
              .toSet()
              .length;
          final emails = users
              .where((u) => u is Map && u['email'] != null)
              .length;
          final phones = users
              .where((u) => u is Map && u['phone'] != null)
              .length;

          return SafeArea(
            top: false,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                  children: [
                    const SectionTitle('Summary'),
                    DashboardGrid(
                      children: [
                        KpiCard(
                          icon: Icons.people_outline,
                          label: 'Total Users',
                          status: '${users.length}',
                        ),
                        KpiCard(
                          icon: Icons.business_outlined,
                          label: 'Total Companies',
                          status: '$companies',
                        ),
                        KpiCard(
                          icon: Icons.mail_outline,
                          label: 'Total Emails',
                          status: '$emails',
                        ),
                        KpiCard(
                          icon: Icons.phone_outlined,
                          label: 'Total Contact Numbers',
                          status: '$phones',
                        ),
                      ],
                    ),
                    const SectionTitle('Users'),
                    for (final u in users) ...[
                      UserCard(user: u),
                      const SizedBox(height: 12),
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.cloud_off_outlined,
              size: 56,
              color: AppColors.red,
            ),
            const SizedBox(height: 12),
            const Text(
              'API Error',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppColors.black,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: AppColors.secondaryText),
            ),
            const SizedBox(height: 16),
            FilledButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}
