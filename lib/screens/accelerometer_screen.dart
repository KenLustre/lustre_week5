import 'package:flutter/material.dart';

import '../services/device_data.dart';
import '../widgets/sensor_panel.dart';

class AccelerometerScreen extends StatefulWidget {
  const AccelerometerScreen({super.key});

  @override
  State<AccelerometerScreen> createState() => _AccelerometerScreenState();
}

class _AccelerometerScreenState extends State<AccelerometerScreen> {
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
        title: const Text('Accelerometer'),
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
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(12),
          children: [
            SensorPanel(unit: 'm/s²', state: data.accel, active: data.accelOk),
          ],
        ),
      ),
    );
  }
}
