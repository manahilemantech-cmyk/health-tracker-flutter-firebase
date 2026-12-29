import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class HeartRateTrackerScreen extends StatefulWidget {
  final VoidCallback onBack;

  const HeartRateTrackerScreen({
    super.key,
    required this.onBack,
  });

  @override
  State<HeartRateTrackerScreen> createState() =>
      _HeartRateTrackerScreenState();
}

class _HeartRateTrackerScreenState extends State<HeartRateTrackerScreen> {
  static const orange = Color(0xFFFF663B);
  static const dark = Color(0xFF263344);
  static const muted = Color(0xFF7C8796);
  static const background = Color(0xFFF6F7F9);

  final List<int> readings = [74, 78, 75, 80, 76, 73, 72];

  int get latest => readings.last;

  int get average =>
      (readings.reduce((a, b) => a + b) / readings.length).round();

  int get lowest => readings.reduce((a, b) => a < b ? a : b);

  int get highest => readings.reduce((a, b) => a > b ? a : b);

  Future<void> _addReading() async {
    final result = await showDialog<int>(
      context: context,
      builder: (context) => const _ReadingDialog(),
    );

    if (!mounted || result == null) return;

    setState(() {
      readings.removeAt(0);
      readings.add(result);
    });

    if (AuthService.instance.isSignedIn) {
      FirestoreService.instance.addHeartRate(result).catchError((_) {});
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Heart rate saved to Firebase!'),
        backgroundColor: orange,
      ),
    );
  }

  Widget _metric(String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: dark,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: muted,
            ),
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
                          fontSize: 10,
                          letterSpacing: 1.4,
                          color: muted,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Heart rate',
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
            ),
            const SizedBox(height: 24),
            Container(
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
                      Icons.favorite_rounded,
                      color: orange,
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'LATEST HEART RATE',
                    style: TextStyle(
                      color: muted,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '$latest',
                        style: const TextStyle(
                          color: dark,
                          fontSize: 53,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.only(
                          bottom: 12,
                          left: 6,
                        ),
                        child: Text(
                          'BPM',
                          style: TextStyle(
                            color: muted,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Sample / manually entered reading',
                    style: TextStyle(
                      color: muted,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 17),
            Container(
              padding: const EdgeInsets.symmetric(
                vertical: 19,
                horizontal: 8,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  _metric('Average', '$average BPM'),
                  Container(
                    width: 1,
                    height: 35,
                    color: const Color(0xFFE8EAEE),
                  ),
                  _metric('Lowest', '$lowest BPM'),
                  Container(
                    width: 1,
                    height: 35,
                    color: const Color(0xFFE8EAEE),
                  ),
                  _metric('Highest', '$highest BPM'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Heart rate trend',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: dark,
                  ),
                ),
                Text(
                  '7 readings',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: orange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 13),
            Container(
              height: 195,
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 13),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: CustomPaint(
                      painter: _HeartChartPainter(
                        List<int>.from(readings),
                      ),
                      child: const SizedBox.expand(),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Mon',
                        style: TextStyle(fontSize: 10, color: muted),
                      ),
                      Text(
                        'Wed',
                        style: TextStyle(fontSize: 10, color: muted),
                      ),
                      Text(
                        'Fri',
                        style: TextStyle(fontSize: 10, color: muted),
                      ),
                      Text(
                        'Sun',
                        style: TextStyle(fontSize: 10, color: muted),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Recent readings',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  for (
                  int i = readings.length - 1;
                  i >= readings.length - 3;
                  i--
                  ) ...[
                    ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xFFFFF1EA),
                        child: Icon(
                          Icons.favorite_border_rounded,
                          color: orange,
                          size: 19,
                        ),
                      ),
                      title: Text(
                        '${readings[i]} BPM',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: dark,
                        ),
                      ),
                      subtitle: Text(
                        i == readings.length - 1
                            ? 'Latest reading'
                            : 'Previous reading',
                        style: const TextStyle(
                          fontSize: 11,
                          color: muted,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.check_circle_outline_rounded,
                        color: orange,
                        size: 19,
                      ),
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
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _addReading,
                icon: const Icon(Icons.add_rounded),
                label: const Text(
                  'Add heart rate reading',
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
            const SizedBox(height: 14),
            const Text(
              'Demo values only. This screen does not measure '
                  'your pulse or provide a medical diagnosis.',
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

class _ReadingDialog extends StatefulWidget {
  const _ReadingDialog();

  @override
  State<_ReadingDialog> createState() => _ReadingDialogState();
}

class _ReadingDialogState extends State<_ReadingDialog> {
  final controller = TextEditingController();
  String? error;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _save() {
    final bpm = int.tryParse(controller.text.trim());

    if (bpm == null || bpm < 30 || bpm > 220) {
      setState(() {
        error = 'Enter a BPM value between 30 and 220.';
      });
      return;
    }

    Navigator.of(context).pop(bpm);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      title: const Text('Add heart rate'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: controller,
            autofocus: true,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Heart rate',
              suffixText: 'BPM',
              border: OutlineInputBorder(),
            ),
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

class _HeartChartPainter extends CustomPainter {
  final List<int> values;

  _HeartChartPainter(this.values);

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2 || size.isEmpty) return;

    final low = values.reduce((a, b) => a < b ? a : b);
    final high = values.reduce((a, b) => a > b ? a : b);

    final range = (high - low)
        .toDouble()
        .clamp(1.0, double.infinity);

    final points = <Offset>[];

    for (int i = 0; i < values.length; i++) {
      final x = 8 +
          i * (size.width - 16) / (values.length - 1);

      final y = 15 +
          (1 - (values[i] - low) / range) *
              (size.height - 30);

      points.add(Offset(x, y));
    }

    for (int i = 0; i < 3; i++) {
      final y = 15 + i * (size.height - 30) / 2;

      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        Paint()
          ..color = const Color(0xFFF0F1F3)
          ..strokeWidth = 1,
      );
    }

    final path = Path()
      ..moveTo(points.first.dx, points.first.dy);

    for (int i = 1; i < points.length; i++) {
      final previous = points[i - 1];
      final current = points[i];
      final mid = (previous.dx + current.dx) / 2;

      path.cubicTo(
        mid,
        previous.dy,
        mid,
        current.dy,
        current.dx,
        current.dy,
      );
    }

    canvas.drawPath(
      path,
      Paint()
        ..color = const Color(0xFFFF663B)
        ..strokeWidth = 3
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    canvas.drawCircle(
      points.last,
      5,
      Paint()..color = Colors.white,
    );

    canvas.drawCircle(
      points.last,
      4,
      Paint()..color = const Color(0xFFFF663B),
    );
  }

  @override
  bool shouldRepaint(covariant _HeartChartPainter oldDelegate) {
    return oldDelegate.values.toString() != values.toString();
  }
}