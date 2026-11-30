import 'package:flutter/material.dart';

import '../services/student_storage.dart';
import '../utils/app_theme.dart';
import '../widgets/app_card.dart';
import '../widgets/primary_button.dart';
import '../widgets/summary_tile.dart';

class StorageConfirmationScreen extends StatelessWidget {
  final ExportResult result;

  const StorageConfirmationScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Storage Confirmation')),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: [
                const SizedBox(height: 8),
                const Icon(
                  Icons.check_circle_outline,
                  size: 64,
                  color: AppColors.red,
                ),
                const SizedBox(height: 12),
                const Center(
                  child: Text(
                    'Saved Successfully',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.black,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const SummaryTile(
                  label: 'SharedPreferences',
                  value: 'Saved: student_name, student_id, program',
                ),
                const SizedBox(height: 12),
                const SummaryTile(
                  label: 'Exported file',
                  value: StudentStorage.fileName,
                ),
                const SizedBox(height: 12),
                SummaryTile(
                  label: 'Internal storage path',
                  value: result.internalPath,
                ),
                const SizedBox(height: 12),
                SummaryTile(
                  label: 'External app folder copy',
                  value:
                      result.externalPath ?? 'Not available on this platform',
                ),
                const SizedBox(height: 12),
                AppCard(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'File content',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.secondaryText,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          result.content,
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 13,
                            height: 1.4,
                            color: AppColors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                PrimaryButton(
                  label: 'Back to Dashboard',
                  onPressed: () =>
                      Navigator.popUntil(context, (route) => route.isFirst),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
