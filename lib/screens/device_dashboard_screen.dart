import 'dart:io';

import 'package:flutter/material.dart';

import '../models/sensor_reading.dart';
import '../services/device_data.dart';

class DeviceDashboardScreen extends StatefulWidget {
  const DeviceDashboardScreen({super.key});

  @override
  State<DeviceDashboardScreen> createState() => _DeviceDashboardScreenState();
}

class _DeviceDashboardScreenState extends State<DeviceDashboardScreen> {
  final data = DeviceData.instance;

  @override
  void initState() {
    super.initState();
    data.startSensors();
  }

  @override
  void dispose() {
    data.stopSensors();
    super.dispose();
  }

  Future<void> _run(Future<String> Function() action) async {
    final msg = await action();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  String _f(double? v) => v == null ? '--' : v.toStringAsFixed(2);

  Widget _xyzCard(String title, IconData icon, SensorReading? r) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('X: ${_f(r?.x)}'),
                Text('Y: ${_f(r?.y)}'),
                Text('Z: ${_f(r?.z)}'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _statusRow(String label, bool ok, {String on = 'Active'}) {
    return Row(
      children: [
        Icon(
          ok ? Icons.check_circle : Icons.cancel,
          size: 16,
          color: ok ? Colors.green : Colors.grey,
        ),
        const SizedBox(width: 6),
        Text('$label: ${ok ? on : 'No data'}'),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Device Dashboard')),
      body: ListenableBuilder(
        listenable: data,
        builder: (context, _) {
          final latest = data.latestPhoto;

          return ListView(
            padding: const EdgeInsets.all(12),
            children: [
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.camera_alt),
                      label: const Text('Take Photo'),
                      onPressed: () => _run(data.takePhoto),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.photo_library),
                      label: const Text('Select Photo'),
                      onPressed: () => _run(data.pickFromGallery),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Latest Image',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              if (latest == null)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: Text('No image yet')),
                  ),
                )
              else ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    File(latest.path),
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 4),
                Text('${latest.source} • ${latest.timeText}'),
              ],
              const SizedBox(height: 12),
              _xyzCard(
                'Movement Data (Accelerometer)',
                Icons.speed,
                data.accel.latest,
              ),
              _xyzCard('Gyroscope', Icons.threed_rotation, data.gyro.latest),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.explore),
                  title: const Text('Compass'),
                  subtitle: Text(
                    'Direction: ${data.direction} '
                    '(${data.heading.toStringAsFixed(0)}°)',
                  ),
                ),
              ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Sensor Status',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      _statusRow('Camera', true, on: 'Ready'),
                      _statusRow('Accelerometer', data.accelOk),
                      _statusRow('Gyroscope', data.gyroOk),
                      _statusRow('Compass', data.compassOk),
                    ],
                  ),
                ),
              ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Sensor Statistics',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text('Photos in history: ${data.photos.length}'),
                      Text('Accelerometer log: ${data.accel.log.length}'),
                      Text('Gyroscope log: ${data.gyro.log.length}'),
                      Text('Direction changes: ${data.directionLog.length}'),
                      Text(
                        'Accel peaks  X ${data.accel.peakX.toStringAsFixed(2)}  '
                        'Y ${data.accel.peakY.toStringAsFixed(2)}  '
                        'Z ${data.accel.peakZ.toStringAsFixed(2)}',
                      ),
                      Text(
                        'Gyro peaks  X ${data.gyro.peakX.toStringAsFixed(2)}  '
                        'Y ${data.gyro.peakY.toStringAsFixed(2)}  '
                        'Z ${data.gyro.peakZ.toStringAsFixed(2)}',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
