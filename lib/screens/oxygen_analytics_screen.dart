
import 'package:flutter/material.dart';

class OxygenAnalyticsScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onOpenTracker;

  const OxygenAnalyticsScreen({
    super.key,
    required this.onBack,
    required this.onOpenTracker,
  });

  @override
  State<OxygenAnalyticsScreen> createState() =>
      _OxygenAnalyticsScreenState();
}

class _OxygenAnalyticsScreenState extends State<OxygenAnalyticsScreen> {
  static const orange = Color(0xFFFF663B);
  static const dark = Color(0xFF263344);
  static const muted = Color(0xFF7B8798);
  static const background = Color(0xFFF6F7F9);
  static const peach = Color(0xFFFFF2EC);

  String period = '7 days';

  final weekly = [97.0, 98.0, 96.0, 98.0, 97.0, 99.0, 98.0];
  final monthly = [
    97.0, 96.0, 98.0, 97.0, 98.0,
    99.0, 97.0, 98.0, 96.0, 98.0,
    97.0, 99.0, 98.0, 97.0,
  ];

  List<double> get values =>
      period == '7 days' ? weekly : monthly;

  Widget statistic(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 8,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Icon(icon, color: orange, size: 21),
            const SizedBox(height: 9),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              title,
              style: const TextStyle(
                fontSize: 11,
                color: muted,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final average =
        values.reduce((a, b) => a + b) / values.length;

    final minimum = values.reduce((a, b) => a < b ? a : b);
    final maximum = values.reduce((a, b) => a > b ? a : b);

    return ColoredBox(
      color: background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: widget.onBack,
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                ),
                const Expanded(
                  child: Text(
                    'Oxygen Analytics',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                      color: dark,
                    ),
                  ),
                ),
                const Icon(Icons.insights_rounded, color: orange),
              ],
            ),
            const SizedBox(height: 22),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: peach,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.air_rounded,
                    color: orange,
                    size: 35,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'AVERAGE BLOOD OXYGEN',
                    style: TextStyle(
                      fontSize: 11,
                      color: orange,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '${average.toStringAsFixed(1)}%',
                    style: const TextStyle(
                      fontSize: 43,
                      fontWeight: FontWeight.w900,
                      color: dark,
                    ),
                  ),
                  const Text(
                    'Illustrative SpO₂ data',
                    style: TextStyle(color: muted, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 19),
            Row(
              children: [
                statistic(
                  'Average',
                  '${average.toStringAsFixed(1)}%',
                  Icons.favorite_outline,
                ),
                const SizedBox(width: 10),
                statistic(
                  'Minimum',
                  '${minimum.toStringAsFixed(0)}%',
                  Icons.south_rounded,
                ),
                const SizedBox(width: 10),
                statistic(
                  'Maximum',
                  '${maximum.toStringAsFixed(0)}%',
                  Icons.north_rounded,
                ),
              ],
            ),
            const SizedBox(height: 27),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Oxygen trend',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: dark,
                    ),
                  ),
                ),
                DropdownButton<String>(
                  value: period,
                  underline: const SizedBox(),
                  dropdownColor: Colors.white,
                  items: ['7 days', '30 days'].map((item) {
                    return DropdownMenuItem(
                      value: item,
                      child: Text(
                        item,
                        style: const TextStyle(
                          color: orange,
                          fontSize: 12,
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => period = value);
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 180,
                    child: CustomPaint(
                      size: const Size(double.infinity, 180),
                      painter: OxygenChartPainter(values),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: (period == '7 days'
                        ? ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
                        : ['Week 1', 'Week 2', 'Week 3', 'Week 4'])
                        .map(
                          (day) => Text(
                        day,
                        style: const TextStyle(
                          color: muted,
                          fontSize: 10,
                        ),
                      ),
                    )
                        .toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Recent trend values',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: values.reversed.take(5).toList().asMap().entries.map(
                      (entry) {
                    return ListTile(
                      leading: const Icon(
                        Icons.air_rounded,
                        color: orange,
                      ),
                      title: Text('Reading ${entry.key + 1}'),
                      trailing: Text(
                        '${entry.value.toStringAsFixed(0)}%',
                        style: const TextStyle(
                          color: dark,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    );
                  },
                ).toList(),
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: widget.onOpenTracker,
                icon: const Icon(Icons.add_rounded),
                label: const Text('Open Oxygen Tracker'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Charts use sample values and are not yet connected to manually saved readings.',
              style: TextStyle(fontSize: 11, color: muted),
            ),
          ],
        ),
      ),
    );
  }
}

class OxygenChartPainter extends CustomPainter {
  final List<double> values;

  OxygenChartPainter(this.values);

  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = const Color(0xFFF0F1F3)
      ..strokeWidth = 1;

    for (int i = 1; i <= 4; i++) {
      final y = size.height * i / 4;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        grid,
      );
    }

    if (values.isEmpty) return;

    final path = Path();

    for (int i = 0; i < values.length; i++) {
      final x = values.length == 1
          ? size.width / 2
          : size.width * i / (values.length - 1);

      final normalized =
      ((values[i] - 90) / 10).clamp(0.0, 1.0);

      final y = size.height -
          normalized * (size.height - 25) -
          12;

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }

      canvas.drawCircle(
        Offset(x, y),
        3,
        Paint()..color = const Color(0xFFFF663B),
      );
    }

    canvas.drawPath(
      path,
      Paint()
        ..color = const Color(0xFFFF663B)
        ..strokeWidth = 2.5
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant OxygenChartPainter oldDelegate) {
    return oldDelegate.values != values;
  }
}
