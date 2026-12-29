
import 'package:flutter/material.dart';

class MonthlyProgressScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onOpenSteps;
  final VoidCallback onOpenNutrition;
  final VoidCallback onOpenWater;
  final VoidCallback onOpenSleep;

  const MonthlyProgressScreen({
    super.key,
    required this.onBack,
    required this.onOpenSteps,
    required this.onOpenNutrition,
    required this.onOpenWater,
    required this.onOpenSleep,
  });

  @override
  State<MonthlyProgressScreen> createState() =>
      _MonthlyProgressScreenState();
}

class _MonthlyProgressScreenState extends State<MonthlyProgressScreen> {
  static const Color orange = Color(0xFFFF663B);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7B8798);
  static const Color background = Color(0xFFF6F7F9);
  static const Color peach = Color(0xFFFFF2EC);

  int selectedMonth = 0;

  final List<String> months = [
    'This month',
    'Last month',
    '2 months ago',
  ];

  final List<int> scores = [84, 79, 75];

  final List<List<double>> trends = [
    [60, 68, 65, 75, 72, 82, 78, 88, 84],
    [58, 62, 70, 67, 75, 72, 80, 76, 79],
    [55, 63, 60, 68, 66, 74, 71, 78, 75],
  ];

  Widget header() {
    return Row(
      children: [
        InkWell(
          onTap: widget.onBack,
          child: Container(
            width: 42,
            height: 42,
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
                'YOUR OVERVIEW',
                style: TextStyle(
                  fontSize: 10,
                  letterSpacing: 1.4,
                  fontWeight: FontWeight.w700,
                  color: muted,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Monthly progress',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                  color: dark,
                ),
              ),
            ],
          ),
        ),
        const Icon(
          Icons.calendar_month_outlined,
          color: orange,
          size: 25,
        ),
      ],
    );
  }

  Widget monthSelector() {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: List.generate(months.length, (index) {
          final selected = selectedMonth == index;

          return Expanded(
            child: InkWell(
              onTap: () {
                setState(() {
                  selectedMonth = index;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: selected
                      ? orange
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Text(
                  months[index],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: selected
                        ? Colors.white
                        : muted,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget scoreCard() {
    final score = scores[selectedMonth];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(23),
      decoration: BoxDecoration(
        color: peach,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Text(
            'MONTHLY CONSISTENCY',
            style: TextStyle(
              color: orange,
              fontSize: 11,
              letterSpacing: 1.3,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 19),
          SizedBox(
            width: 180,
            height: 180,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 168,
                  height: 168,
                  child: CircularProgressIndicator(
                    value: score / 100,
                    strokeWidth: 12,
                    strokeCap: StrokeCap.round,
                    backgroundColor:
                    const Color(0xFFE8EBEF),
                    valueColor:
                    const AlwaysStoppedAnimation<Color>(
                      orange,
                    ),
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$score%',
                      style: const TextStyle(
                        fontSize: 39,
                        fontWeight: FontWeight.w900,
                        color: dark,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'overall consistency',
                      style: TextStyle(
                        fontSize: 11,
                        color: muted,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            'Your healthy habits are improving',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: dark,
            ),
          ),
        ],
      ),
    );
  }

  Widget stat(
      String value,
      String title,
      IconData icon,
      VoidCallback onTap,
      ) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 14,
            horizontal: 3,
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: orange,
                size: 22,
              ),
              const SizedBox(height: 8),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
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
      ),
    );
  }

  Widget statistics() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Row(
        children: [
          stat(
            '55,602',
            'Steps',
            Icons.directions_walk_rounded,
            widget.onOpenSteps,
          ),
          Container(
            width: 1,
            height: 58,
            color: const Color(0xFFE8EAEE),
          ),
          stat(
            '1.8 L',
            'Water',
            Icons.water_drop_outlined,
            widget.onOpenWater,
          ),
          Container(
            width: 1,
            height: 58,
            color: const Color(0xFFE8EAEE),
          ),
          stat(
            '7h 32m',
            'Sleep',
            Icons.nightlight_outlined,
            widget.onOpenSleep,
          ),
        ],
      ),
    );
  }

  Widget trendChart() {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        17, 20, 17, 15,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 155,
            width: double.infinity,
            child: CustomPaint(
              painter: MonthlyTrendPainter(
                values: trends[selectedMonth],
              ),
            ),
          ),
          const SizedBox(height: 14),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Week 1',
                style: TextStyle(fontSize: 10, color: muted),
              ),
              Text(
                'Week 2',
                style: TextStyle(fontSize: 10, color: muted),
              ),
              Text(
                'Week 3',
                style: TextStyle(fontSize: 10, color: muted),
              ),
              Text(
                'Week 4',
                style: TextStyle(fontSize: 10, color: muted),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget detailCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: const Color(0xFFF0F1F3),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: peach,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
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
                    title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: dark,
                    ),
                  ),
                  const SizedBox(height: 5),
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
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: orange,
              ),
            ),
            const SizedBox(width: 5),
            const Icon(
              Icons.chevron_right_rounded,
              color: muted,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          20, 16, 20, 30,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            header(),
            const SizedBox(height: 22),
            monthSelector(),
            const SizedBox(height: 18),
            scoreCard(),
            const SizedBox(height: 18),
            statistics(),
            const SizedBox(height: 26),
            const Text(
              'Your monthly trend',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
            const SizedBox(height: 13),
            trendChart(),
            const SizedBox(height: 25),
            const Text(
              'Details',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
            const SizedBox(height: 13),
            detailCard(
              icon: Icons.directions_walk_rounded,
              title: 'Activity',
              subtitle: 'Movement consistency',
              value: '82% Improving',
              onTap: widget.onOpenSteps,
            ),
            const SizedBox(height: 11),
            detailCard(
              icon: Icons.restaurant_outlined,
              title: 'Nutrition',
              subtitle: 'Healthy eating habits',
              value: '78% Steady',
              onTap: widget.onOpenNutrition,
            ),
            const SizedBox(height: 11),
            detailCard(
              icon: Icons.water_drop_outlined,
              title: 'Hydration',
              subtitle: 'Water intake',
              value: '72%',
              onTap: widget.onOpenWater,
            ),
            const SizedBox(height: 11),
            detailCard(
              icon: Icons.nightlight_outlined,
              title: 'Sleep',
              subtitle: 'Sleep consistency',
              value: '86%',
              onTap: widget.onOpenSleep,
            ),
            const SizedBox(height: 18),
            const Text(
              'Monthly statistics currently use demonstration data.',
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

class MonthlyTrendPainter extends CustomPainter {
  final List<double> values;

  MonthlyTrendPainter({
    required this.values,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;

    final gridPaint = Paint()
      ..color = const Color(0xFFF0F1F3)
      ..strokeWidth = 1;

    for (int i = 1; i <= 4; i++) {
      final y = size.height * i / 4;

      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        gridPaint,
      );
    }

    final points = <Offset>[];

    for (int i = 0; i < values.length; i++) {
      final x = values.length == 1
          ? size.width / 2
          : size.width * i / (values.length - 1);

      final progress =
      (values[i] / 100).clamp(0.0, 1.0);

      final y =
          size.height - progress * (size.height - 20) - 10;

      points.add(Offset(x, y));
    }

    final path = Path()
      ..moveTo(points.first.dx, points.first.dy);

    for (int i = 1; i < points.length; i++) {
      final previous = points[i - 1];
      final current = points[i];
      final middleX = (previous.dx + current.dx) / 2;

      path.cubicTo(
        middleX,
        previous.dy,
        middleX,
        current.dy,
        current.dx,
        current.dy,
      );
    }

    canvas.drawPath(
      path,
      Paint()
        ..color = const Color(0xFFBB7983)
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke,
    );

    canvas.drawCircle(
      points.last,
      4,
      Paint()..color = orangeColor,
    );
  }

  static const Color orangeColor = Color(0xFFFF663B);

  @override
  bool shouldRepaint(
      covariant MonthlyTrendPainter oldDelegate,
      ) {
    return oldDelegate.values != values;
  }
}
