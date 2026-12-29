
import 'package:flutter/material.dart';
import '../models/glucose_data.dart';

class BloodGlucoseScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onOpenAnalytics;

  const BloodGlucoseScreen({
    super.key,
    required this.onBack,
    required this.onOpenAnalytics,
  });

  @override
  State<BloodGlucoseScreen> createState() =>
      _BloodGlucoseScreenState();
}

class _BloodGlucoseScreenState extends State<BloodGlucoseScreen> {
  static const Color orange = Color(0xFFFF663B);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7C8796);
  static const Color background = Color(0xFFF6F7F9);

  Future<void> _addReading() async {
    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) => const _GlucoseEntryDialog(),
    );

    if (!mounted || result == null) return;

    GlucoseData.addReading(
      result['value'] as int,
      result['type'] as String,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Glucose reading added successfully'),
        backgroundColor: orange,
      ),
    );
  }

  Widget _metric(
      String title,
      String value,
      IconData icon,
      Color color,
      ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 21),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                color: dark,
                fontSize: 21,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              title,
              style: const TextStyle(
                color: muted,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<GlucoseReading>>(
      valueListenable: GlucoseData.readings,
      builder: (context, readings, child) {
        final sorted = List<GlucoseReading>.from(readings)
          ..sort((a, b) => a.date.compareTo(b.date));

        final latest = sorted.isNotEmpty ? sorted.last : null;

        final values = sorted.map((e) => e.value).toList();

        final average = values.isEmpty
            ? 0
            : (values.reduce((a, b) => a + b) /
            values.length)
            .round();

        final lowest = values.isEmpty
            ? 0
            : values.reduce((a, b) => a < b ? a : b);

        final highest = values.isEmpty
            ? 0
            : values.reduce((a, b) => a > b ? a : b);

        return ColoredBox(
          color: background,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: widget.onBack,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 18,
                          color: dark,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'HEALTH MONITORING',
                            style: TextStyle(
                              color: muted,
                              fontSize: 10,
                              letterSpacing: 1.4,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Blood glucose',
                            style: TextStyle(
                              color: dark,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: widget.onOpenAnalytics,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.history_rounded,
                          color: orange,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 23),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(23),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF2EB),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 31,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.bloodtype_outlined,
                          color: orange,
                          size: 32,
                        ),
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        'LATEST GLUCOSE READING',
                        style: TextStyle(
                          color: muted,
                          fontSize: 11,
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        latest == null
                            ? '--'
                            : '${latest.value}',
                        style: const TextStyle(
                          color: dark,
                          fontSize: 52,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Text(
                        'mg/dL',
                        style: TextStyle(
                          color: muted,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 13),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          latest?.type ?? 'No readings',
                          style: const TextStyle(
                            color: orange,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    _metric(
                      'Average',
                      '$average',
                      Icons.show_chart_rounded,
                      orange,
                    ),
                    const SizedBox(width: 10),
                    _metric(
                      'Lowest',
                      '$lowest',
                      Icons.arrow_downward_rounded,
                      const Color(0xFF35A58D),
                    ),
                    const SizedBox(width: 10),
                    _metric(
                      'Highest',
                      '$highest',
                      Icons.arrow_upward_rounded,
                      const Color(0xFF8D79D2),
                    ),
                  ],
                ),
                const SizedBox(height: 23),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Glucose trend',
                      style: TextStyle(
                        color: dark,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    TextButton(
                      onPressed: widget.onOpenAnalytics,
                      child: const Text(
                        'View history',
                        style: TextStyle(
                          color: orange,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  height: 190,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(19),
                  ),
                  child: values.isEmpty
                      ? const Center(
                    child: Text('No readings yet'),
                  )
                      : CustomPaint(
                    painter: _GlucoseMiniChart(
                      values.length > 7
                          ? values.sublist(values.length - 7)
                          : values,
                    ),
                    child: const SizedBox.expand(),
                  ),
                ),
                const SizedBox(height: 23),
                const Text(
                  'Recent readings',
                  style: TextStyle(
                    color: dark,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: sorted.isEmpty
                      ? const Padding(
                    padding: EdgeInsets.all(20),
                    child: Text('No readings yet'),
                  )
                      : Column(
                    children: [
                      for (final reading
                      in sorted.reversed.take(3))
                        ListTile(
                          leading: const CircleAvatar(
                            backgroundColor:
                            Color(0xFFFFF1EA),
                            child: Icon(
                              Icons.bloodtype_outlined,
                              color: orange,
                            ),
                          ),
                          title: Text(
                            '${reading.value} mg/dL',
                            style: const TextStyle(
                              color: dark,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          subtitle: Text(
                            reading.type,
                            style: const TextStyle(
                              color: muted,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 19),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: _addReading,
                    icon: const Icon(Icons.add_rounded),
                    label: const Text(
                      'Add glucose reading',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: orange,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: OutlinedButton.icon(
                    onPressed: widget.onOpenAnalytics,
                    icon: const Icon(Icons.history_rounded),
                    label: const Text(
                      'View all glucose history',
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: orange,
                      side: const BorderSide(color: orange),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Sample data is used for demonstration. '
                      'This screen does not measure blood glucose '
                      'or provide a medical diagnosis.',
                  style: TextStyle(
                    color: muted,
                    fontSize: 11,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _GlucoseEntryDialog extends StatefulWidget {
  const _GlucoseEntryDialog();

  @override
  State<_GlucoseEntryDialog> createState() =>
      _GlucoseEntryDialogState();
}

class _GlucoseEntryDialogState extends State<_GlucoseEntryDialog> {
  final controller = TextEditingController();

  String selectedType = 'Fasting';
  String? error;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _save() {
    final value = int.tryParse(controller.text.trim());

    if (value == null || value < 20 || value > 600) {
      setState(() {
        error = 'Enter a value between 20 and 600 mg/dL.';
      });
      return;
    }

    Navigator.pop(context, {
      'value': value,
      'type': selectedType,
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      title: const Text('Add glucose reading'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Blood glucose',
              suffixText: 'mg/dL',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            value: selectedType,
            decoration: const InputDecoration(
              labelText: 'Measurement type',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(
                value: 'Fasting',
                child: Text('Fasting'),
              ),
              DropdownMenuItem(
                value: 'Before meal',
                child: Text('Before meal'),
              ),
              DropdownMenuItem(
                value: 'After meal',
                child: Text('After meal'),
              ),
              DropdownMenuItem(
                value: 'Random',
                child: Text('Random'),
              ),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  selectedType = value;
                });
              }
            },
          ),
          if (error != null)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                error!,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 12,
                ),
              ),
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _save,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF663B),
            foregroundColor: Colors.white,
          ),
          child: const Text('Save'),
        ),
      ],
    );
  }
}

class _GlucoseMiniChart extends CustomPainter {
  final List<int> values;

  _GlucoseMiniChart(this.values);

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty || size.isEmpty) return;

    final gridPaint = Paint()
      ..color = const Color(0xFFF0F1F3)
      ..strokeWidth = 1;

    for (int i = 0; i < 4; i++) {
      final y = 10 + i * (size.height - 20) / 3;

      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        gridPaint,
      );
    }

    final minValue = values.reduce((a, b) => a < b ? a : b);
    final maxValue = values.reduce((a, b) => a > b ? a : b);

    final range =
    (maxValue - minValue).toDouble().clamp(1.0, 1000.0);

    final points = <Offset>[];

    for (int i = 0; i < values.length; i++) {
      final x = values.length == 1
          ? size.width / 2
          : 10 +
          i * (size.width - 20) / (values.length - 1);

      final y = 10 +
          (1 - (values[i] - minValue) / range) *
              (size.height - 20);

      points.add(Offset(x, y));
    }

    final path = Path()
      ..moveTo(points.first.dx, points.first.dy);

    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }

    canvas.drawPath(
      path,
      Paint()
        ..color = const Color(0xFFFF663B)
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke,
    );

    for (final point in points) {
      canvas.drawCircle(
        point,
        3.5,
        Paint()..color = const Color(0xFFFF663B),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _GlucoseMiniChart oldDelegate) {
    return oldDelegate.values.toString() != values.toString();
  }
}
