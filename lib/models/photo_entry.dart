import '../utils/time_format.dart';

class PhotoEntry {
  final String path;
  final String name;
  final int sizeBytes;
  final DateTime timestamp;
  final String source; // 'Camera' or 'Gallery'

  PhotoEntry({
    required this.path,
    required this.name,
    required this.sizeBytes,
    required this.timestamp,
    required this.source,
  });

  String get sizeText {
    if (sizeBytes < 1024) return '$sizeBytes B';
    if (sizeBytes < 1024 * 1024) {
      return '${(sizeBytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(sizeBytes / (1024 * 1024)).toStringAsFixed(2)} MB';
  }

  String get timeText {
    final t = timestamp;
    final m = t.month.toString().padLeft(2, '0');
    final d = t.day.toString().padLeft(2, '0');
    return '${t.year}-$m-$d ${formatTime(t)}';
  }

  Map<String, dynamic> toJson() => {
    'path': path,
    'name': name,
    'sizeBytes': sizeBytes,
    'timestamp': timestamp.toIso8601String(),
    'source': source,
  };

  factory PhotoEntry.fromJson(Map<String, dynamic> json) => PhotoEntry(
    path: json['path'] as String,
    name: json['name'] as String,
    sizeBytes: (json['sizeBytes'] as num).toInt(),
    timestamp: DateTime.parse(json['timestamp'] as String),
    source: json['source'] as String,
  );
}
