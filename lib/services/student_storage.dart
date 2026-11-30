import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/student_record.dart';

class ExportResult {
  final String internalPath;
  final String? externalPath;
  final String content;

  const ExportResult({
    required this.internalPath,
    required this.externalPath,
    required this.content,
  });
}

class StudentStorage {
  static const fileName = 'student_info.txt';

  static const _kName = 'student_name';
  static const _kId = 'student_id';
  static const _kProgram = 'program';

  // Exercise 5: save Student Name, Student ID, Program
  static Future<void> saveToPreferences(StudentRecord s) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kName, s.name);
    await prefs.setString(_kId, s.studentId);
    await prefs.setString(_kProgram, s.program);
  }

  // Exercise 5: retrieve after app restart
  static Future<SavedStudent?> loadFromPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString(_kName);
    debugPrint('Loaded student_name: $name');
    if (name == null) return null;
    return SavedStudent(
      name: name,
      studentId: prefs.getString(_kId) ?? '',
      program: prefs.getString(_kProgram) ?? '',
    );
  }

  // Part 6 + Exercise 6: write student_info.txt
  static Future<ExportResult> exportToFile(StudentRecord s) async {
    final text = s.toFileText();

    // Internal (private) app storage
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/$fileName');
    await file.writeAsString(text);

    // Copy in the app's external folder (easier to reach on Android)
    String? externalPath;
    try {
      final ext = await getExternalStorageDirectory();
      if (ext != null) {
        final copy = File('${ext.path}/$fileName');
        await copy.writeAsString(text);
        externalPath = copy.path;
      }
    } catch (_) {
      externalPath = null;
    }

    debugPrint('Saved file: ${file.path}');
    return ExportResult(
      internalPath: file.path,
      externalPath: externalPath,
      content: text,
    );
  }
}
