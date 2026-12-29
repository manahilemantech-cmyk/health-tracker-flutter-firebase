
import 'package:flutter/material.dart';
import '../models/step_data.dart';

class WalkingAnalyticsScreen extends StatelessWidget {
  final VoidCallback onBack;

  const WalkingAnalyticsScreen({
    super.key,
    required this.onBack,
  });

  static const Color orange = Color(0xFFFF6538);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7B8798);
  static const Color background = Color(0xFFF5F6F8);

  Widget _stat(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: dark,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              color: muted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _detail(
      IconData icon,
      String title,
      String subtitle,
      String value,
      ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 13,
        vertical: 13,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF1EA),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: orange,
              size: 19,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: dark,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11,
                    color: muted,
                  ),
                ),
              ],
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 10,
              color: muted,
            ),
          ),
          const SizedBox(width: 7),
          const Icon(
            Icons.chevron_right_rounded,
            color: dark,
            size: 18,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: StepData.steps,
      builder: (context, steps, child) {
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
                      onTap: onBack,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 17,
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
                            'YOUR MOVEMENT',
                            style: TextStyle(
                              fontSize: 10,
                              letterSpacing: 1.8,
                              color: muted,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Walking analytics',
                            style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                              color: dark,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.notifications_none_rounded,
                        color: dark,
                        size: 23,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Container(
                  width: double.infinity,
                  height: 190,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF4EF),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        top: 18,
                        left: 18,
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFFEEE5),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.directions_walk_rounded,
                            color: orange,
                            size: 19,
                          ),
                        ),
                      ),
                      const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '7,943',
                              style: TextStyle(
                                fontSize: 39,
                                fontWeight: FontWeight.w800,
                                color: dark,
                                letterSpacing: -1,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'daily average',
                              style: TextStyle(
                                fontSize: 12,
                                color: muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 19),
                Row(
                  children: [
                    _stat('55,602', 'This week'),
                    Container(
                      height: 38,
                      width: 1,
                      color: const Color(0xFFE5E8ED),
                    ),
                    _stat('0%', 'vs baseline'),
                    Container(
                      height: 38,
                      width: 1,
                      color: const Color(0xFFE5E8ED),
                    ),
                    _stat('6 days', 'Streak'),
                  ],
                ),
                const SizedBox(height: 28),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Your trend',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: dark,
                      ),
                    ),
                    Text(
                      '7 days',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: orange,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  height: 158,
                  padding: const EdgeInsets.fromLTRB(14, 16, 14, 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: CustomPaint(
                          painter: _WalkingTrendPainter(),
                          child: const SizedBox.expand(),
                        ),
                      ),
                      const SizedBox(height: 7),
                      const Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Mon',
                            style: TextStyle(
                              fontSize: 10,
                              color: muted,
                            ),
                          ),
                          Text(
                            'Wed',
                            style: TextStyle(
                              fontSize: 10,
                              color: muted,
                            ),
                          ),
                          Text(
                            'Fri',
                            style: TextStyle(
                              fontSize: 10,
                              color: muted,
                            ),
                          ),
                          Text(
                            'Sun',
                            style: TextStyle(
                              fontSize: 10,
                              color: muted,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 23),
                const Text(
                  'Details',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: dark,
                  ),
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Column(
                    children: [
                      _detail(
                        Icons.directions_walk_rounded,
                        'Best day',
                        'Sunday',
                        '11,260 steps',
                      ),
                      const Divider(
                        height: 1,
                        indent: 60,
                        color: Color(0xFFF0F1F3),
                      ),
                      _detail(
                        Icons.directions_walk_rounded,
                        'Monthly average',
                        '7,650',
                        'steps / day',
                      ),
                    ],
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

class _WalkingTrendPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final points = [
      Offset(0, size.height * 0.79),
      Offset(size.width * 0.19, size.height * 0.45),
      Offset(size.width * 0.38, size.height * 0.70),
      Offset(size.width * 0.58, size.height * 0.30),
      Offset(size.width * 0.76, size.height * 0.48),
      Offset(size.width, size.height * 0.17),
    ];

    final path = Path()..moveTo(points[0].dx, points[0].dy);

    for (int i = 0; i < points.length - 1; i++) {
      final current = points[i];
      final next = points[i + 1];
      final midpoint = (current.dx + next.dx) / 2;

      path.cubicTo(
        midpoint,
        current.dy,
        midpoint,
        next.dy,
        next.dx,
        next.dy,
      );
    }

    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFFB8757C).withValues(alpha: 0.18),
          const Color(0xFFB8757C).withValues(alpha: 0.01),
        ],
      ).createShader(
        Rect.fromLTWH(0, 0, size.width, size.height),
      );

    canvas.drawPath(fillPath, fillPaint);

    final linePaint = Paint()
      ..color = const Color(0xFFB8757C)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(path, linePaint);

    final marker = Offset(
      size.width * 0.76,
      size.height * 0.48,
    );

    canvas.drawCircle(
      marker,
      5,
      Paint()..color = const Color(0xFFB8757C),
    );

    canvas.drawCircle(
      marker,
      2.8,
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
