import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/photo_entry.dart';
import '../models/sensor_reading.dart';
import '../utils/time_format.dart';

class DeviceData extends ChangeNotifier {
  DeviceData._();
  static final DeviceData instance = DeviceData._();

  static const _photosKey = 'photos';
  static const _sensorsKey = 'sensors';
  static const _activityKey = 'activity';

  final ImagePicker _picker = ImagePicker();

  // ---------- Photos ----------
  final List<PhotoEntry> photos = []; // newest first
  final List<String> activity = [];

  List<PhotoEntry> get cameraPhotos =>
      photos.where((p) => p.source == 'Camera').toList();
  List<PhotoEntry> get galleryPhotos =>
      photos.where((p) => p.source == 'Gallery').toList();
  PhotoEntry? get latestPhoto => photos.isEmpty ? null : photos.first;

  // ---------- Sensors ----------
  final SensorState accel = SensorState();
  final SensorState gyro = SensorState();
  final SensorState compass = SensorState();
  bool accelOk = false;
  bool gyroOk = false;
  bool compassOk = false;

  double heading = 0;
  String direction = '--';
  final List<DirectionLog> directionLog = [];

  int _users = 0;
  StreamSubscription<dynamic>? _accelSub;
  StreamSubscription<dynamic>? _gyroSub;
  StreamSubscription<dynamic>? _magSub;

  // ---------- Load / save ----------
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();

    photos.clear();
    final p = prefs.getString(_photosKey);
    if (p != null) {
      for (final e in jsonDecode(p) as List<dynamic>) {
        final photo = PhotoEntry.fromJson(e as Map<String, dynamic>);
        if (File(photo.path).existsSync()) photos.add(photo);
      }
    }

    final s = prefs.getString(_sensorsKey);
    if (s != null) {
      final m = jsonDecode(s) as Map<String, dynamic>;
      accel.loadFrom(m['accel']);
      gyro.loadFrom(m['gyro']);
      compass.loadFrom(m['compass']);
      directionLog
        ..clear()
        ..addAll(
          ((m['directions'] as List<dynamic>?) ?? []).map(
            (e) => DirectionLog.fromJson(e as Map<String, dynamic>),
          ),
        );
    }

    activity
      ..clear()
      ..addAll(prefs.getStringList(_activityKey) ?? []);

    notifyListeners();
  }

  Future<void> _savePhotos() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_photosKey, jsonEncode(photos));
  }

  Future<void> saveSensorData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _sensorsKey,
      jsonEncode({
        'accel': accel.toJson(),
        'gyro': gyro.toJson(),
        'compass': compass.toJson(),
        'directions': directionLog.map((e) => e.toJson()).toList(),
      }),
    );
  }

  Future<void> _saveActivity() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_activityKey, activity);
  }

  void _addActivity(String text) {
    activity.insert(0, '${formatTime(DateTime.now())} - $text');
    if (activity.length > 30) activity.removeLast();
    unawaited(_saveActivity());
  }

  // ---------- Camera and gallery ----------
  Future<String> takePhoto() async {
    try {
      final file = await _picker.pickImage(source: ImageSource.camera);
      if (file == null) return 'Cancelled';
      await _addPhoto(file, 'Camera');
      return 'Photo saved';
    } catch (e) {
      return 'Camera error: $e';
    }
  }

  Future<String> pickFromGallery() async {
    try {
      final file = await _picker.pickImage(source: ImageSource.gallery);
      if (file == null) return 'Cancelled';
      await _addPhoto(file, 'Gallery');
      return 'Image added to history';
    } catch (e) {
      return 'Gallery error: $e';
    }
  }

  Future<void> _addPhoto(XFile file, String source) async {
    // copy into app storage so the image survives restarts
    final dir = await getApplicationDocumentsDirectory();
    final ext = file.name.contains('.') ? file.name.split('.').last : 'jpg';
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final saved = await File(file.path)
        .copy('${dir.path}/${source.toLowerCase()}_$stamp.$ext');

    photos.insert(
      0,
      PhotoEntry(
        path: saved.path,
        name: file.name,
        sizeBytes: await saved.length(),
        timestamp: DateTime.now(),
        source: source,
      ),
    );
    await _savePhotos();
    _addActivity('$source: ${file.name}');
    notifyListeners();
  }

  Future<void> removePhoto(PhotoEntry photo) async {
    photos.remove(photo);
    try {
      final f = File(photo.path);
      if (await f.exists()) await f.delete();
    } catch (_) {}
    await _savePhotos();
    _addActivity('Removed ${photo.name}');
    notifyListeners();
  }

  // ---------- Sensors ----------
  void startSensors() {
    _users++;
    if (_users > 1) return;

    _accelSub = accelerometerEventStream().listen((e) {
      accelOk = true;
      accel.update(e.x, e.y, e.z);
      notifyListeners();
    }, onError: (_) {});

    _gyroSub = gyroscopeEventStream().listen((e) {
      gyroOk = true;
      gyro.update(e.x, e.y, e.z);
      notifyListeners();
    }, onError: (_) {});

    _magSub = magnetometerEventStream().listen((e) {
      compassOk = true;
      compass.update(e.x, e.y, e.z);
      _updateHeading(e.x, e.y);
      notifyListeners();
    }, onError: (_) {});

    _addActivity('Sensor monitoring started');
  }

  void stopSensors() {
    if (_users == 0) return;
    _users--;
    if (_users > 0) return;

    _accelSub?.cancel();
    _gyroSub?.cancel();
    _magSub?.cancel();
    accelOk = false;
    gyroOk = false;
    compassOk = false;

    unawaited(saveSensorData());
    _addActivity('Sensor monitoring stopped');
  }

  // Heading in degrees clockwise from North (phone held flat)
  void _updateHeading(double x, double y) {
    var h = atan2(-x, y) * 180 / pi;
    if (h < 0) h += 360;
    heading = h;

    const dirs = ['N', 'NE', 'E', 'SE', 'S', 'SW', 'W', 'NW'];
    final d = dirs[((h + 22.5) ~/ 45) % 8];

    if (d != direction) {
      direction = d;
      directionLog.insert(
        0,
        DirectionLog(direction: d, heading: h, time: DateTime.now()),
      );
      if (directionLog.length > 50) directionLog.removeLast();
    }
  }

  Future<void> clearSensorData() async {
    accel.reset();
    gyro.reset();
    compass.reset();
    directionLog.clear();
    direction = '--';
    await saveSensorData();
    _addActivity('Sensor logs cleared');
    notifyListeners();
  }
}
