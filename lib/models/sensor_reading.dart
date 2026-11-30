class SensorReading {
  final double x;
  final double y;
  final double z;
  final DateTime time;

  SensorReading({
    required this.x,
    required this.y,
    required this.z,
    required this.time,
  });

  Map<String, dynamic> toJson() => {
    'x': x,
    'y': y,
    'z': z,
    'time': time.toIso8601String(),
  };

  factory SensorReading.fromJson(Map<String, dynamic> json) => SensorReading(
    x: (json['x'] as num).toDouble(),
    y: (json['y'] as num).toDouble(),
    z: (json['z'] as num).toDouble(),
    time: DateTime.parse(json['time'] as String),
  );
}

/// Live value, previous value, peak (absolute) values and a log for one sensor.
class SensorState {
  SensorReading? latest;
  SensorReading? previous;
  double peakX = 0;
  double peakY = 0;
  double peakZ = 0;
  final List<SensorReading> log = [];
  DateTime? _lastLog;

  void update(double x, double y, double z) {
    final now = DateTime.now();
    previous = latest;
    latest = SensorReading(x: x, y: y, z: z, time: now);

    if (x.abs() > peakX) peakX = x.abs();
    if (y.abs() > peakY) peakY = y.abs();
    if (z.abs() > peakZ) peakZ = z.abs();

    // one log entry per second
    if (_lastLog == null || now.difference(_lastLog!).inSeconds >= 1) {
      _lastLog = now;
      log.insert(0, latest!);
      if (log.length > 50) log.removeLast();
    }
  }

  void reset() {
    latest = null;
    previous = null;
    peakX = 0;
    peakY = 0;
    peakZ = 0;
    log.clear();
    _lastLog = null;
  }

  Map<String, dynamic> toJson() => {
    'peakX': peakX,
    'peakY': peakY,
    'peakZ': peakZ,
    'log': log.map((e) => e.toJson()).toList(),
  };

  void loadFrom(dynamic json) {
    if (json is! Map<String, dynamic>) return;
    peakX = (json['peakX'] as num?)?.toDouble() ?? 0;
    peakY = (json['peakY'] as num?)?.toDouble() ?? 0;
    peakZ = (json['peakZ'] as num?)?.toDouble() ?? 0;
    log
      ..clear()
      ..addAll(
        ((json['log'] as List<dynamic>?) ?? []).map(
          (e) => SensorReading.fromJson(e as Map<String, dynamic>),
        ),
      );
  }
}

class DirectionLog {
  final String direction;
  final double heading;
  final DateTime time;

  DirectionLog({
    required this.direction,
    required this.heading,
    required this.time,
  });

  Map<String, dynamic> toJson() => {
    'direction': direction,
    'heading': heading,
    'time': time.toIso8601String(),
  };

  factory DirectionLog.fromJson(Map<String, dynamic> json) => DirectionLog(
    direction: json['direction'] as String,
    heading: (json['heading'] as num).toDouble(),
    time: DateTime.parse(json['time'] as String),
  );
}
