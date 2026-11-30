import 'dart:io';

import 'package:flutter/material.dart';

import '../services/device_data.dart';
import '../widgets/photo_tile.dart';

class CameraScreen extends StatelessWidget {
  const CameraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = DeviceData.instance;

    return Scaffold(
      appBar: AppBar(title: const Text('Camera')),
      body: ListenableBuilder(
        listenable: data,
        builder: (context, _) {
          final shots = data.cameraPhotos;
          final latest = shots.isEmpty ? null : shots.first;

          return ListView(
            padding: const EdgeInsets.all(12),
            children: [
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Take Photo'),
                  onPressed: () async {
                    final msg = await data.takePhoto();
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(msg)));
                  },
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Latest Photo',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              if (latest == null)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: Text('No photo yet')),
                  ),
                )
              else ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    File(latest.path),
                    height: 300,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 4),
                Text('Captured: ${latest.timeText}'),
              ],
              const SizedBox(height: 16),
              Text(
                'Photo History (${shots.length})',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              ...shots.map(
                (p) => PhotoTile(photo: p, onDelete: () => data.removePhoto(p)),
              ),
            ],
          );
        },
      ),
    );
  }
}
