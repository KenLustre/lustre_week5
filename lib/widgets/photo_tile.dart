import 'dart:io';

import 'package:flutter/material.dart';

import '../models/photo_entry.dart';

class PhotoTile extends StatelessWidget {
  final PhotoEntry photo;
  final VoidCallback onDelete;

  const PhotoTile({super.key, required this.photo, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.file(
            File(photo.path),
            width: 56,
            height: 56,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) =>
                const Icon(Icons.broken_image, size: 40),
          ),
        ),
        title: Text(photo.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text('${photo.timeText}\nSize: ${photo.sizeText}'),
        isThreeLine: true,
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          tooltip: 'Remove',
          onPressed: onDelete,
        ),
      ),
    );
  }
}
