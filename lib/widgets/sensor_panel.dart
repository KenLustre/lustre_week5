import 'package:flutter/material.dart';

import '../models/sensor_reading.dart';
import '../utils/time_format.dart';

class SensorPanel extends StatelessWidget {
  final String unit;
  final SensorState state;
  final bool active;

  const SensorPanel({
    super.key,
    required this.unit,
    required this.state,
    required this.active,
  });

  String _f(double? v) => v == null ? '--' : v.toStringAsFixed(2);

  String _delta(double? a, double? b) {
    if (a == null || b == null) return '--';
    final d = a - b;
    return '${d >= 0 ? '+' : ''}${d.toStringAsFixed(2)}';
  }

  @override
  Widget build(BuildContext context) {
    final cur = state.latest;
    final prev = state.previous;
    const bold = TextStyle(fontWeight: FontWeight.bold);

    return Column(
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.circle,
                      size: 12,
                      color: active ? Colors.green : Colors.grey,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      active ? 'LIVE' : 'No data (sensor unavailable?)',
                      style: bold,
                    ),
                  ],
                ),
                const Divider(),
                Text('Current ($unit)', style: bold),
                Text('X: ${_f(cur?.x)}'),
                Text('Y: ${_f(cur?.y)}'),
                Text('Z: ${_f(cur?.z)}'),
                const SizedBox(height: 8),
                const Text('Previous', style: bold),
                Text(
                  'X: ${_f(prev?.x)}   Y: ${_f(prev?.y)}   Z: ${_f(prev?.z)}',
                ),
                const SizedBox(height: 8),
                const Text('Change (current - previous)', style: bold),
                Text(
                  'X: ${_delta(cur?.x, prev?.x)}   '
                  'Y: ${_delta(cur?.y, prev?.y)}   '
                  'Z: ${_delta(cur?.z, prev?.z)}',
                ),
              ],
            ),
          ),
        ),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Highest values (absolute)', style: bold),
                Text('X: ${state.peakX.toStringAsFixed(2)}'),
                Text('Y: ${state.peakY.toStringAsFixed(2)}'),
                Text('Z: ${state.peakZ.toStringAsFixed(2)}'),
              ],
            ),
          ),
        ),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Movement history (${state.log.length} saved)',
                  style: bold,
                ),
                const SizedBox(height: 4),
                if (state.log.isEmpty) const Text('No readings yet'),
                ...state.log
                    .take(10)
                    .map(
                      (r) => Text(
                        '${formatTime(r.time)}  '
                        'X ${r.x.toStringAsFixed(2)}  '
                        'Y ${r.y.toStringAsFixed(2)}  '
                        'Z ${r.z.toStringAsFixed(2)}',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
