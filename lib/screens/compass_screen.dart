import 'dart:math';

import 'package:flutter/material.dart';

import '../services/device_data.dart';
import '../utils/time_format.dart';
import '../widgets/sensor_panel.dart';

class CompassScreen extends StatefulWidget {
  const CompassScreen({super.key});

  @override
  State<CompassScreen> createState() => _CompassScreenState();
}

class _CompassScreenState extends State<CompassScreen> {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Compass'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            tooltip: 'Clear sensor logs',
            onPressed: data.clearSensorData,
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: data,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.all(12),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Transform.rotate(
                        angle: -data.heading * pi / 180,
                        child: const Icon(Icons.navigation, size: 100),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        data.direction,
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text('Heading: ${data.heading.toStringAsFixed(1)}°'),
                      const SizedBox(height: 4),
                      const Text(
                        'Hold the phone flat for an accurate reading',
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
              SensorPanel(
                unit: 'µT',
                state: data.compass,
                active: data.compassOk,
              ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Direction history (${data.directionLog.length} changes)',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      if (data.directionLog.isEmpty) const Text('No data yet'),
                      ...data.directionLog
                          .take(10)
                          .map(
                            (d) => Text(
                              '${formatTime(d.time)}  ${d.direction}  '
                              '(${d.heading.toStringAsFixed(0)}°)',
                              style: const TextStyle(fontSize: 12),
                            ),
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
