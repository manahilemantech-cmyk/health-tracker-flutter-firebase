
import 'package:flutter/material.dart';
import '../models/glucose_data.dart';

class GlucoseAnalyticsScreen extends StatefulWidget {
  final VoidCallback onBack;

  const GlucoseAnalyticsScreen({
    super.key,
    required this.onBack,
  });

  @override
  State<GlucoseAnalyticsScreen> createState() =>
      _GlucoseAnalyticsScreenState();
}

class _GlucoseAnalyticsScreenState extends State<GlucoseAnalyticsScreen> {
  static const Color orange = Color(0xFFFF663B);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7C8796);
  static const Color background = Color(0xFFF6F7F9);

  String selectedPeriod = 'All';

  List<GlucoseReading> _filterReadings(
      List<GlucoseReading> readings,
      ) {
    if (selectedPeriod == 'All') {
      return List<GlucoseReading>.from(readings);
    }

    final now = DateTime.now();
    final days = selectedPeriod == '7 Days' ? 7 : 30;

    final cutoff = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(Duration(days: days - 1));

    return readings.where((reading) {
      return !reading.date.isBefore(cutoff);
    }).toList();
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  String _formatTime(DateTime date) {
    final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
    final minute = date.minute.toString().padLeft(2, '0');
    final period = date.hour >= 12 ? 'PM' : 'AM';

    return '$hour:$minute $period';
  }

  Widget _metricCard(
      String title,
      String value,
      IconData icon,
      Color color,
      ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 21),
            const SizedBox(height: 11),
            Text(
              value,
              style: const TextStyle(
                color: dark,
                fontSize: 20,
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

  Widget _periodButton(String period) {
    final selected = selectedPeriod == period;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(right: 7),
        child: InkWell(
          onTap: () {
            setState(() {
              selectedPeriod = period;
            });
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: selected ? orange : Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              period,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: selected ? Colors.white : muted,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _historyTile(GlucoseReading reading) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 13,
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF1EA),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.bloodtype_outlined,
              color: orange,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${reading.value} mg/dL',
                  style: const TextStyle(
                    color: dark,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  reading.type,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                _formatDate(reading.date),
                style: const TextStyle(
                  color: dark,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _formatTime(reading.date),
                style: const TextStyle(
                  color: muted,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<GlucoseReading>>(
      valueListenable: GlucoseData.readings,
      builder: (context, allReadings, child) {
        final history = _filterReadings(allReadings);

        history.sort((a, b) => b.date.compareTo(a.date));

        final values = history.map((e) => e.value).toList();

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

        final chartValues = history.reversed
            .map((e) => e.value)
            .toList();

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
                            'GLUCOSE INSIGHTS',
                            style: TextStyle(
                              color: muted,
                              fontSize: 10,
                              letterSpacing: 1.4,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Glucose history',
                            style: TextStyle(
                              color: dark,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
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
                        Icons.analytics_outlined,
                        color: orange,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(19),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFFF8055),
                        Color(0xFFFF663B),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.insights_rounded,
                            color: Colors.white,
                          ),
                          SizedBox(width: 9),
                          Text(
                            'Your glucose overview',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '${allReadings.length} recorded readings',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 7),
                      const Text(
                        'Review your measurements and understand how your glucose readings change over time.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 21),
                Row(
                  children: [
                    _periodButton('7 Days'),
                    _periodButton('30 Days'),
                    _periodButton('All'),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    _metricCard(
                      'Average',
                      values.isEmpty ? '--' : '$average',
                      Icons.show_chart_rounded,
                      orange,
                    ),
                    const SizedBox(width: 10),
                    _metricCard(
                      'Lowest',
                      values.isEmpty ? '--' : '$lowest',
                      Icons.south_rounded,
                      const Color(0xFF2FA88D),
                    ),
                    const SizedBox(width: 10),
                    _metricCard(
                      'Highest',
                      values.isEmpty ? '--' : '$highest',
                      Icons.north_rounded,
                      const Color(0xFF8D79D2),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Values shown in mg/dL',
                  style: TextStyle(
                    color: muted,
                    fontSize: 10,
                  ),
                ),
                const SizedBox(height: 23),
                const Text(
                  'Glucose trend',
                  style: TextStyle(
                    color: dark,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 13),
                Container(
                  height: 215,
                  padding: const EdgeInsets.all(17),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(19),
                  ),
                  child: chartValues.isEmpty
                      ? const Center(
                    child: Text(
                      'No readings in this period',
                      style: TextStyle(color: muted),
                    ),
                  )
                      : CustomPaint(
                    painter: _GlucoseHistoryPainter(
                      chartValues,
                    ),
                    child: const SizedBox.expand(),
                  ),
                ),
                const SizedBox(height: 23),
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Reading history',
                      style: TextStyle(
                        color: dark,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '${history.length} entries',
                      style: const TextStyle(
                        color: orange,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 13),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: history.isEmpty
                      ? const Padding(
                    padding: EdgeInsets.all(25),
                    child: Center(
                      child: Text(
                        'No glucose readings found.',
                        style: TextStyle(color: muted),
                      ),
                    ),
                  )
                      : Column(
                    children: [
                      for (int i = 0;
                      i < history.length;
                      i++) ...[
                        _historyTile(history[i]),
                        if (i != history.length - 1)
                          const Divider(
                            height: 1,
                            indent: 15,
                            endIndent: 15,
                          ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'These charts show recorded values only. '
                      'Glucose readings should be interpreted '
                      'with their meal timing and clinical context.',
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

class _GlucoseHistoryPainter extends CustomPainter {
  final List<int> values;

  _GlucoseHistoryPainter(this.values);

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty || size.isEmpty) return;

    final gridPaint = Paint()
      ..color = const Color(0xFFF0F1F3)
      ..strokeWidth = 1;

    for (int i = 0; i < 4; i++) {
      final y = 12 + i * (size.height - 24) / 3;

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

      final y = 12 +
          (1 - (values[i] - minValue) / range) *
              (size.height - 24);

      points.add(Offset(x, y));
    }

    if (points.length > 1) {
      final path = Path()
        ..moveTo(points.first.dx, points.first.dy);

      for (int i = 1; i < points.length; i++) {
        final previous = points[i - 1];
        final current = points[i];
        final middle = (previous.dx + current.dx) / 2;

        path.cubicTo(
          middle,
          previous.dy,
          middle,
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
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke,
      );
    }

    for (final point in points) {
      canvas.drawCircle(
        point,
        4,
        Paint()..color = const Color(0xFFFF663B),
      );
    }
  }

  @override
  bool shouldRepaint(
      covariant _GlucoseHistoryPainter oldDelegate,
      ) {
    return oldDelegate.values.toString() != values.toString();
  }
}
