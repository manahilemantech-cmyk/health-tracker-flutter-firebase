
import 'package:flutter/material.dart';

class HealthAnalyticsScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onOpenSteps;
  final VoidCallback onOpenWater;
  final VoidCallback onOpenSleep;
  final VoidCallback onOpenNutrition;
  final VoidCallback onOpenWeeklyReport;
  final VoidCallback onOpenMonthlyProgress;
  final VoidCallback onOpenWalkingAnalytics;
  final VoidCallback onOpenCalorieAnalytics;
  final VoidCallback onOpenSleepAnalytics;
  final VoidCallback onOpenGlucoseAnalytics;
  final VoidCallback onOpenOxygenAnalytics;
  final VoidCallback onOpenTemperatureAnalytics;

  const HealthAnalyticsScreen({
    super.key,
    required this.onBack,
    required this.onOpenSteps,
    required this.onOpenWater,
    required this.onOpenSleep,
    required this.onOpenNutrition,
    required this.onOpenWeeklyReport,
    required this.onOpenMonthlyProgress,
    required this.onOpenWalkingAnalytics,
    required this.onOpenCalorieAnalytics,
    required this.onOpenSleepAnalytics,
    required this.onOpenGlucoseAnalytics,
    required this.onOpenOxygenAnalytics,
    required this.onOpenTemperatureAnalytics,
  });

  @override
  State<HealthAnalyticsScreen> createState() =>
      _HealthAnalyticsScreenState();
}

class _HealthAnalyticsScreenState
    extends State<HealthAnalyticsScreen> {
  static const orange = Color(0xFFFF663B);
  static const dark = Color(0xFF263344);
  static const muted = Color(0xFF7B8798);
  static const background = Color(0xFFF6F7F9);
  static const peach = Color(0xFFFFF2EC);

  String selectedPeriod = '7 days';

  final weeklyScores = <double>[
    66, 73, 69, 81, 86, 78, 91
  ];

  final monthlyScores = <double>[
    64, 69, 72, 70, 77, 75, 82,
    79, 85, 81, 88, 84, 91, 82
  ];

  List<double> get currentScores =>
      selectedPeriod == '7 days'
          ? weeklyScores
          : monthlyScores;

  Widget analyticsTab(
      String title,
      IconData icon,
      VoidCallback onTap, {
        bool selected = false,
      }) {
    return Padding(
      padding: const EdgeInsets.only(right: 9),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(13),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: selected ? orange : Colors.white,
            borderRadius: BorderRadius.circular(13),
            border: Border.all(
              color: selected
                  ? orange
                  : const Color(0xFFE9EBEF),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 16,
                color: selected ? Colors.white : orange,
              ),
              const SizedBox(width: 7),
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: selected ? Colors.white : dark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildAnalyticsNavigation() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Text(
              'Explore analytics',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
            Spacer(),
            Icon(
              Icons.swipe_rounded,
              color: orange,
              size: 18,
            ),
            SizedBox(width: 5),
            Text(
              'Swipe',
              style: TextStyle(
                fontSize: 11,
                color: muted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 47,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              analyticsTab(
                'Overview',
                Icons.dashboard_outlined,
                    () {},
                selected: true,
              ),
              analyticsTab(
                'Weekly',
                Icons.date_range_rounded,
                widget.onOpenWeeklyReport,
              ),
              analyticsTab(
                'Monthly',
                Icons.calendar_month_outlined,
                widget.onOpenMonthlyProgress,
              ),
              analyticsTab(
                'Walking',
                Icons.directions_walk_rounded,
                widget.onOpenWalkingAnalytics,
              ),
              analyticsTab(
                'Calories',
                Icons.local_fire_department_outlined,
                widget.onOpenCalorieAnalytics,
              ),
              analyticsTab(
                'Nutrition',
                Icons.restaurant_outlined,
                widget.onOpenNutrition,
              ),
              analyticsTab(
                'Sleep',
                Icons.nightlight_outlined,
                widget.onOpenSleepAnalytics,
              ),
              analyticsTab(
                'Glucose',
                Icons.bloodtype_outlined,
                widget.onOpenGlucoseAnalytics,
              ),
              analyticsTab(
                'Oxygen',
                Icons.air_rounded,
                widget.onOpenOxygenAnalytics,
              ),
              analyticsTab(
                'Temperature',
                Icons.thermostat_rounded,
                widget.onOpenTemperatureAnalytics,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildScoreCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: peach,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFFFE6DA),
        ),
      ),
      child: Column(
        children: [
          const Text(
            'YOUR WELLNESS SCORE',
            style: TextStyle(
              fontSize: 11,
              letterSpacing: 1.2,
              fontWeight: FontWeight.w800,
              color: orange,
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
                    value: 0.82,
                    strokeWidth: 12,
                    strokeCap: StrokeCap.round,
                    backgroundColor:
                    const Color(0xFFFFDCCB),
                    valueColor:
                    const AlwaysStoppedAnimation<Color>(
                      orange,
                    ),
                  ),
                ),
                const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '82',
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w900,
                        color: dark,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'out of 100',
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
          const SizedBox(height: 16),
          const Text(
            'Your health is looking good',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: dark,
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'Keep tracking your daily habits to maintain your progress.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              color: muted,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget statItem(
      String value,
      String label,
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
              Icon(icon, color: orange, size: 22),
              const SizedBox(height: 9),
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
                label,
                style: const TextStyle(
                  fontSize: 11,
                  color: muted,
                ),
              ),
              const SizedBox(height: 5),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 10,
                color: orange,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildStats() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Row(
        children: [
          statItem(
            '55,602',
            'Steps',
            Icons.directions_walk_rounded,
            widget.onOpenSteps,
          ),
          Container(
            width: 1,
            height: 65,
            color: const Color(0xFFE8EAEE),
          ),
          statItem(
            '1.8 L',
            'Water',
            Icons.water_drop_outlined,
            widget.onOpenWater,
          ),
          Container(
            width: 1,
            height: 65,
            color: const Color(0xFFE8EAEE),
          ),
          statItem(
            '7h 32m',
            'Sleep',
            Icons.nightlight_outlined,
            widget.onOpenSleep,
          ),
        ],
      ),
    );
  }

  Widget buildTrendChart() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 150,
            width: double.infinity,
            child: CustomPaint(
              painter: HealthOverviewTrendPainter(
                values: currentScores,
              ),
            ),
          ),
          const SizedBox(height: 13),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: (selectedPeriod == '7 days'
                ? ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
                : ['Week 1', 'Week 2', 'Week 3', 'Week 4'])
                .map(
                  (label) => Text(
                label,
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
    );
  }

  Widget detailTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required String value,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.all(14),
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
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: muted,
                ),
              ),
              const SizedBox(width: 5),
              const Icon(
                Icons.chevron_right_rounded,
                color: orange,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: widget.onBack,
                  icon: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                  ),
                ),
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
                        'Health analytics',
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
                  Icons.insights_rounded,
                  color: orange,
                  size: 25,
                ),
              ],
            ),
            const SizedBox(height: 23),
            buildAnalyticsNavigation(),
            const SizedBox(height: 23),
            buildScoreCard(),
            const SizedBox(height: 18),
            buildStats(),
            const SizedBox(height: 26),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Your health trend',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: dark,
                    ),
                  ),
                ),
                DropdownButton<String>(
                  value: selectedPeriod,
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
                      setState(() => selectedPeriod = value);
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: 14),
            buildTrendChart(),
            const SizedBox(height: 25),
            const Text(
              'Health details',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
            const SizedBox(height: 13),
            detailTile(
              icon: Icons.directions_walk_rounded,
              title: 'Movement',
              subtitle: 'Steps walked',
              value: '55,602 steps',
              onTap: widget.onOpenSteps,
            ),
            detailTile(
              icon: Icons.restaurant_outlined,
              title: 'Nutrition',
              subtitle: 'Healthy eating habits',
              value: '5 goals met',
              onTap: widget.onOpenNutrition,
            ),
            detailTile(
              icon: Icons.water_drop_outlined,
              title: 'Hydration',
              subtitle: 'Daily water intake',
              value: '1.8 L',
              onTap: widget.onOpenWater,
            ),
            detailTile(
              icon: Icons.nightlight_outlined,
              title: 'Sleep',
              subtitle: 'Average sleep duration',
              value: '7h 32m',
              onTap: widget.onOpenSleep,
            ),
            const SizedBox(height: 13),
            const Text(
              'Analytics values currently use demonstration data.',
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

class HealthOverviewTrendPainter extends CustomPainter {
  final List<double> values;

  HealthOverviewTrendPainter({
    required this.values,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;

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
      Paint()..color = const Color(0xFFFF663B),
    );
  }

  @override
  bool shouldRepaint(
      covariant HealthOverviewTrendPainter oldDelegate,
      ) {
    return oldDelegate.values != values;
  }
}
