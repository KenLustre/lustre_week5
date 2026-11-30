import 'dart:io';

import 'package:flutter/material.dart';

import '../services/device_data.dart';
import '../widgets/photo_tile.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = DeviceData.instance;

    return Scaffold(
      appBar: AppBar(title: const Text('Gallery')),
      body: ListenableBuilder(
        listenable: data,
        builder: (context, _) {
          final picked = data.galleryPhotos;
          final latest = picked.isEmpty ? null : picked.first;

          return ListView(
            padding: const EdgeInsets.all(12),
            children: [
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Select Image'),
                  onPressed: () async {
                    final msg = await data.pickFromGallery();
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(msg)));
                  },
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Selected Image',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              if (latest == null)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: Text('No image selected')),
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
                Text('Name: ${latest.name}'),
                Text('Size: ${latest.sizeText}'),
              ],
              const SizedBox(height: 16),
              Text(
                'Last 3 Selected (total in history: ${picked.length})',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              ...picked
                  .take(3)
                  .map(
                    (p) => PhotoTile(
                      photo: p,
                      onDelete: () => data.removePhoto(p),
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}
