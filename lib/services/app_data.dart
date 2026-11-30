import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/online_user.dart';
import '../models/student.dart';

enum SyncStatus { idle, syncing, success, failed, offline }

class AppData extends ChangeNotifier {
  AppData._();
  static final AppData instance = AppData._();

  static const String _apiUrl = 'https://jsonplaceholder.typicode.com/users';
  static const String _storageKey = 'students';

  final List<Student> students = [];
  List<OnlineUser> onlineUsers = [];
  SyncStatus syncStatus = SyncStatus.idle;
  DateTime? lastUpdated;
  Timer? _timer;

  // ---------- Dashboard statistics ----------
  int get totalStudents => students.length;

  double get averageGrade {
    if (students.isEmpty) return 0;
    final total = students.fold<double>(0, (sum, s) => sum + s.grade);
    return total / students.length;
  }

  double get highestGrade {
    if (students.isEmpty) return 0;
    return students.map((s) => s.grade).reduce(max);
  }

  Student? get topPerformer {
    if (students.isEmpty) return null;
    return students.reduce((a, b) => a.grade >= b.grade ? a : b);
  }

  // ---------- Local storage ----------
  Future<void> loadStudents() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_storageKey);
    students.clear();
    if (data != null) {
      final list = jsonDecode(data) as List<dynamic>;
      students.addAll(
        list.map((e) => Student.fromJson(e as Map<String, dynamic>)),
      );
    }
    notifyListeners();
  }

  Future<void> _saveStudents() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, jsonEncode(students));
  }

  // ---------- CRUD ----------
  bool idExists(String id, {String? exceptId}) {
    return students.any((s) => s.id == id && s.id != exceptId);
  }

  Future<void> addStudent(Student student) async {
    students.add(student);
    await _saveStudents();
    notifyListeners();
  }

  Future<void> updateStudent(String oldId, Student updated) async {
    final index = students.indexWhere((s) => s.id == oldId);
    if (index != -1) {
      students[index] = updated;
      await _saveStudents();
      notifyListeners();
    }
  }

  Future<void> deleteStudent(String id) async {
    students.removeWhere((s) => s.id == id);
    await _saveStudents();
    notifyListeners();
  }

  Future<void> resetStudents() async {
    students.clear();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
    notifyListeners();
  }

  // Dashboard refresh: reload saved records and recalculate stats
  Future<void> refreshDashboard() async {
    await loadStudents();
  }

  // ---------- API ----------
  Future<void> fetchUsers() async {
    syncStatus = SyncStatus.syncing;
    notifyListeners();

    try {
      final response = await http
          .get(Uri.parse(_apiUrl))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final list = jsonDecode(response.body) as List<dynamic>;
        onlineUsers = list
            .map((e) => OnlineUser.fromJson(e as Map<String, dynamic>))
            .toList();
        lastUpdated = DateTime.now();
        syncStatus = SyncStatus.success;
      } else {
        syncStatus = SyncStatus.failed;
      }
    } on SocketException {
      syncStatus = SyncStatus.offline;
    } on TimeoutException {
      syncStatus = SyncStatus.offline;
    } catch (_) {
      syncStatus = SyncStatus.failed;
    }

    notifyListeners();
  }

  // Auto refresh every 15 seconds
  void startAutoSync() {
    fetchUsers();
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 15), (_) => fetchUsers());
  }
}
