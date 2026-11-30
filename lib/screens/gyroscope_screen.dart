import 'package:flutter/material.dart';

import '../services/device_data.dart';
import '../widgets/sensor_panel.dart';

class GyroscopeScreen extends StatefulWidget {
  const GyroscopeScreen({super.key});

  @override
  State<GyroscopeScreen> createState() => _GyroscopeScreenState();
}

class _GyroscopeScreenState extends State<GyroscopeScreen> {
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
        title: const Text('Gyroscope'),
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
            SensorPanel(unit: 'rad/s', state: data.gyro, active: data.gyroOk),
          ],
        ),
      ),
    );
  }
}
