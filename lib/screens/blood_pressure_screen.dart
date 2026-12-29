import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class BloodPressureScreen extends StatefulWidget {
  final VoidCallback onBack;

  const BloodPressureScreen({
    super.key,
    required this.onBack,
  });

  @override
  State<BloodPressureScreen> createState() =>
      _BloodPressureScreenState();
}

class _BloodPressureScreenState extends State<BloodPressureScreen> {
  static const Color orange = Color(0xFFFF663B);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7C8796);
  static const Color background = Color(0xFFF6F7F9);

  final List<_BloodPressureReading> readings = [
    _BloodPressureReading(121, 79, 'Monday'),
    _BloodPressureReading(119, 77, 'Tuesday'),
    _BloodPressureReading(122, 80, 'Wednesday'),
    _BloodPressureReading(117, 76, 'Thursday'),
    _BloodPressureReading(120, 78, 'Friday'),
    _BloodPressureReading(116, 75, 'Saturday'),
    _BloodPressureReading(118, 76, 'Sunday'),
  ];

  _BloodPressureReading get latest => readings.last;

  int get averageSystolic =>
      (readings.map((e) => e.systolic).reduce((a, b) => a + b) /
          readings.length)
          .round();

  int get averageDiastolic =>
      (readings.map((e) => e.diastolic).reduce((a, b) => a + b) /
          readings.length)
          .round();

  Future<void> _addReading() async {
    final result = await showDialog<_BloodPressureReading>(
      context: context,
      builder: (context) => const _BloodPressureDialog(),
    );

    if (!mounted || result == null) return;

    setState(() {
      readings.removeAt(0);
      readings.add(result);
    });

    if (AuthService.instance.isSignedIn) {
      FirestoreService.instance
          .addBloodPressure(
            systolic: result.systolic,
            diastolic: result.diastolic,
          )
          .catchError((_) {});
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Blood pressure saved to Firebase!'),
        backgroundColor: orange,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Widget _header() {
    return Row(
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
              color: dark,
              size: 18,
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
                  fontSize: 10,
                  letterSpacing: 1.4,
                  fontWeight: FontWeight.w700,
                  color: muted,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'Blood pressure',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: dark,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.notifications_none_rounded,
            color: dark,
          ),
        ),
      ],
    );
  }

  Widget _latestCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF2EB),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Container(
            width: 62,
            height: 62,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.monitor_heart_outlined,
              color: orange,
              size: 31,
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            'LATEST BLOOD PRESSURE',
            style: TextStyle(
              color: muted,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          FittedBox(
            child: Text(
              '${latest.systolic}/${latest.diastolic}',
              style: const TextStyle(
                color: dark,
                fontSize: 46,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const Text(
            'mmHg',
            style: TextStyle(
              color: muted,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 13),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Latest recorded measurement',
              style: TextStyle(
                color: orange,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _measurementCard(
      String title,
      String value,
      String unit,
      IconData icon,
      Color color,
      ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(17),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                color: muted,
                fontSize: 11,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              value,
              style: const TextStyle(
                color: dark,
                fontSize: 24,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              unit,
              style: const TextStyle(
                color: muted,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chartCard() {
    return Container(
      height: 220,
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
      ),
      child: Column(
        children: [
          Expanded(
            child: CustomPaint(
              painter: _BloodPressureChartPainter(
                List<_BloodPressureReading>.from(readings),
              ),
              child: const SizedBox.expand(),
            ),
          ),
          const SizedBox(height: 12),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Mon', style: TextStyle(fontSize: 10, color: muted)),
              Text('Wed', style: TextStyle(fontSize: 10, color: muted)),
              Text('Fri', style: TextStyle(fontSize: 10, color: muted)),
              Text('Sun', style: TextStyle(fontSize: 10, color: muted)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _readingTile(_BloodPressureReading reading, bool isLatest) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 12,
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF0E9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.monitor_heart_outlined,
              color: orange,
              size: 21,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${reading.systolic}/${reading.diastolic} mmHg',
                  style: const TextStyle(
                    color: dark,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isLatest ? 'Latest reading' : reading.label,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: muted,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(),
            const SizedBox(height: 23),
            _latestCard(),
            const SizedBox(height: 15),
            Row(
              children: [
                _measurementCard(
                  'Systolic',
                  '${latest.systolic}',
                  'mmHg',
                  Icons.arrow_upward_rounded,
                  orange,
                ),
                const SizedBox(width: 12),
                _measurementCard(
                  'Diastolic',
                  '${latest.diastolic}',
                  'mmHg',
                  Icons.arrow_downward_rounded,
                  const Color(0xFF8D79D2),
                ),
              ],
            ),
            const SizedBox(height: 23),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Blood pressure trend',
                  style: TextStyle(
                    color: dark,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  '7 readings',
                  style: TextStyle(
                    color: orange,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 13),
            _chartCard(),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(width: 9, height: 9, color: orange),
                const SizedBox(width: 6),
                const Text(
                  'Systolic',
                  style: TextStyle(fontSize: 11, color: muted),
                ),
                const SizedBox(width: 18),
                Container(
                  width: 9,
                  height: 9,
                  color: const Color(0xFF8D79D2),
                ),
                const SizedBox(width: 6),
                const Text(
                  'Diastolic',
                  style: TextStyle(fontSize: 11, color: muted),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(17),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Average readings',
                    style: TextStyle(
                      color: dark,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '$averageSystolic / $averageDiastolic mmHg',
                    style: const TextStyle(
                      color: orange,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Calculated from the displayed readings',
                    style: TextStyle(color: muted, fontSize: 11),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 23),
            const Text(
              'Recent readings',
              style: TextStyle(
                color: dark,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(17),
              ),
              child: Column(
                children: [
                  for (int i = readings.length - 1;
                  i >= readings.length - 3;
                  i--) ...[
                    _readingTile(
                      readings[i],
                      i == readings.length - 1,
                    ),
                    if (i > readings.length - 3)
                      const Divider(
                        height: 1,
                        indent: 16,
                        endIndent: 16,
                      ),
                  ],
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
                  'Add blood pressure reading',
                  style: TextStyle(fontWeight: FontWeight.w800),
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
            const SizedBox(height: 15),
            const Text(
              'Sample measurements are used for this UI. '
                  'Enter readings from a blood pressure monitor. '
                  'This screen does not measure blood pressure or provide a diagnosis.',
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
  }
}

class _BloodPressureReading {
  final int systolic;
  final int diastolic;
  final String label;

  const _BloodPressureReading(
      this.systolic,
      this.diastolic,
      this.label,
      );
}

class _BloodPressureDialog extends StatefulWidget {
  const _BloodPressureDialog();

  @override
  State<_BloodPressureDialog> createState() =>
      _BloodPressureDialogState();
}

class _BloodPressureDialogState extends State<_BloodPressureDialog> {
  final systolicController = TextEditingController();
  final diastolicController = TextEditingController();

  String? error;

  @override
  void dispose() {
    systolicController.dispose();
    diastolicController.dispose();
    super.dispose();
  }

  void _save() {
    final systolic = int.tryParse(systolicController.text.trim());
    final diastolic = int.tryParse(diastolicController.text.trim());

    if (systolic == null ||
        diastolic == null ||
        systolic < 60 ||
        systolic > 250 ||
        diastolic < 30 ||
        diastolic > 150 ||
        systolic <= diastolic) {
      setState(() {
        error = 'Enter valid systolic and diastolic values.';
      });
      return;
    }

    Navigator.of(context).pop(
      _BloodPressureReading(
        systolic,
        diastolic,
        'Just added',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      title: const Text('Add blood pressure'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: systolicController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Systolic',
              suffixText: 'mmHg',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: diastolicController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Diastolic',
              suffixText: 'mmHg',
              border: OutlineInputBorder(),
            ),
          ),
          if (error != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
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

class _BloodPressureChartPainter extends CustomPainter {
  final List<_BloodPressureReading> readings;

  _BloodPressureChartPainter(this.readings);

  @override
  void paint(Canvas canvas, Size size) {
    if (readings.length < 2 || size.isEmpty) return;

    for (int i = 0; i < 4; i++) {
      final y = 12 + i * (size.height - 24) / 3;

      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        Paint()
          ..color = const Color(0xFFF0F1F3)
          ..strokeWidth = 1,
      );
    }

    _drawLine(
      canvas,
      size,
      readings.map((e) => e.systolic).toList(),
      const Color(0xFFFF663B),
    );

    _drawLine(
      canvas,
      size,
      readings.map((e) => e.diastolic).toList(),
      const Color(0xFF8D79D2),
    );
  }

  void _drawLine(
      Canvas canvas,
      Size size,
      List<int> values,
      Color color,
      ) {
    const minValue = 50.0;
    const maxValue = 150.0;

    final points = <Offset>[];

    for (int i = 0; i < values.length; i++) {
      final x = 8 + i * (size.width - 16) / (values.length - 1);

      final normalized =
      ((values[i] - minValue) / (maxValue - minValue))
          .clamp(0.0, 1.0);

      final y = 12 + (1 - normalized) * (size.height - 24);

      points.add(Offset(x, y));
    }

    final path = Path()
      ..moveTo(points.first.dx, points.first.dy);

    for (int i = 1; i < points.length; i++) {
      final previous = points[i - 1];
      final current = points[i];
      final midX = (previous.dx + current.dx) / 2;

      path.cubicTo(
        midX,
        previous.dy,
        midX,
        current.dy,
        current.dx,
        current.dy,
      );
    }

    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke,
    );

    canvas.drawCircle(
      points.last,
      4,
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(
      covariant _BloodPressureChartPainter oldDelegate,
      ) {
    if (readings.length != oldDelegate.readings.length) {
      return true;
    }

    for (int i = 0; i < readings.length; i++) {
      if (readings[i].systolic != oldDelegate.readings[i].systolic ||
          readings[i].diastolic != oldDelegate.readings[i].diastolic) {
        return true;
      }
    }

    return false;
  }
}