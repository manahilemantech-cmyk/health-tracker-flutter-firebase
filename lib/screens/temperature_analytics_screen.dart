
import 'package:flutter/material.dart';

class TemperatureAnalyticsScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onOpenTracker;

  const TemperatureAnalyticsScreen({
    super.key,
    required this.onBack,
    required this.onOpenTracker,
  });

  @override
  State<TemperatureAnalyticsScreen> createState() =>
      _TemperatureAnalyticsScreenState();
}

class _TemperatureAnalyticsScreenState
    extends State<TemperatureAnalyticsScreen> {
  static const orange = Color(0xFFFF663B);
  static const dark = Color(0xFF263344);
  static const muted = Color(0xFF7B8798);
  static const background = Color(0xFFF6F7F9);
  static const peach = Color(0xFFFFF2EC);

  String period = '7 days';
  bool celsius = true;

  final weekly = [
    36.6, 36.8, 36.7, 37.1, 36.8, 36.7, 36.8
  ];

  final monthly = [
    36.5, 36.8, 36.7, 36.9, 37.0, 36.8, 36.6,
    36.7, 36.9, 36.8, 36.6, 36.7, 36.8, 36.9
  ];

  List<double> get values =>
      period == '7 days' ? weekly : monthly;

  String formatValue(double value) {
    final converted = celsius
        ? value
        : value * 9 / 5 + 32;

    return '${converted.toStringAsFixed(1)}${celsius ? '°C' : '°F'}';
  }

  Widget statistic(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 17,
          horizontal: 5,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Icon(icon, color: orange, size: 21),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
            const SizedBox(height: 6),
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
                    'Temperature Analytics',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: dark,
                    ),
                  ),
                ),
                const Icon(
                  Icons.thermostat_rounded,
                  color: orange,
                ),
              ],
            ),
            const SizedBox(height: 22),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: peach,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.thermostat_rounded,
                    color: orange,
                    size: 38,
                  ),
                  const SizedBox(height: 13),
                  const Text(
                    'AVERAGE TEMPERATURE',
                    style: TextStyle(
                      color: orange,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    formatValue(average),
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w900,
                      color: dark,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Illustrative temperature data',
                    style: TextStyle(
                      fontSize: 12,
                      color: muted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                statistic(
                  'Average',
                  formatValue(average),
                  Icons.analytics_outlined,
                ),
                const SizedBox(width: 9),
                statistic(
                  'Minimum',
                  formatValue(minimum),
                  Icons.south_rounded,
                ),
                const SizedBox(width: 9),
                statistic(
                  'Maximum',
                  formatValue(maximum),
                  Icons.north_rounded,
                ),
              ],
            ),
            const SizedBox(height: 25),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Temperature trend',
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
                  items: ['7 days', '30 days'].map((item) {
                    return DropdownMenuItem(
                      value: item,
                      child: Text(
                        item,
                        style: const TextStyle(
                          fontSize: 12,
                          color: orange,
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
                      painter: TemperatureChartPainter(values),
                    ),
                  ),
                  const SizedBox(height: 13),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: (period == '7 days'
                        ? ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
                        : ['Week 1', 'Week 2', 'Week 3', 'Week 4'])
                        .map(
                          (day) => Text(
                        day,
                        style: const TextStyle(
                          fontSize: 10,
                          color: muted,
                        ),
                      ),
                    )
                        .toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Display unit',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: dark,
                    ),
                  ),
                ),
                ChoiceChip(
                  label: const Text('°C'),
                  selected: celsius,
                  onSelected: (_) => setState(() => celsius = true),
                  selectedColor: peach,
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('°F'),
                  selected: !celsius,
                  onSelected: (_) => setState(() => celsius = false),
                  selectedColor: peach,
                ),
              ],
            ),
            const SizedBox(height: 22),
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
                borderRadius: BorderRadius.circular(17),
              ),
              child: Column(
                children: values.reversed.take(5).toList().asMap().entries.map(
                      (entry) {
                    return ListTile(
                      leading: const Icon(
                        Icons.thermostat,
                        color: orange,
                      ),
                      title: Text('Reading ${entry.key + 1}'),
                      trailing: Text(
                        formatValue(entry.value),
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
                label: const Text('Open Temperature Tracker'),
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
              style: TextStyle(
                fontSize: 11,
                color: muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TemperatureChartPainter extends CustomPainter {
  final List<double> values;

  TemperatureChartPainter(this.values);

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
      ((values[i] - 35.5) / 2.5).clamp(0.0, 1.0);

      final y = size.height -
          normalized * (size.height - 24) -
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
  bool shouldRepaint(
      covariant TemperatureChartPainter oldDelegate,
      ) {
    return oldDelegate.values != values;
  }
}
