
import 'dart:math' as math;
import 'package:flutter/material.dart';

class HomeDashboardScreen extends StatefulWidget {
  final VoidCallback onOpenSteps;
  final VoidCallback onOpenCalories;
  final VoidCallback onOpenWater;
  final VoidCallback onOpenSleep;
  final VoidCallback onOpenHeartRate;
  final VoidCallback onOpenNotifications;
  final ValueChanged<int> onSelectTab;

  const HomeDashboardScreen({
    super.key,
    required this.onOpenSteps,
    required this.onOpenCalories,
    required this.onOpenWater,
    required this.onOpenSleep,
    required this.onOpenHeartRate,
    required this.onOpenNotifications,
    required this.onSelectTab,
  });

  @override
  State<HomeDashboardScreen> createState() =>
      _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen>
    with TickerProviderStateMixin {
  static const Color orange = Color(0xFFFF663B);
  static const Color navy = Color(0xFF263344);
  static const Color muted = Color(0xFF7C8796);
  static const Color background = Color(0xFFFFFAF7);
  static const Color peach = Color(0xFFFFE6DA);
  static const Color border = Color(0xFFF3E5DE);

  late final AnimationController _introController;
  late final AnimationController _pulseController;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;

  int _selectedTip = 0;

  final List<Map<String, String>> _tips = [
    {
      'title': 'Stay hydrated',
      'description':
      'Small sips throughout the day help you build a healthy routine.',
    },
    {
      'title': 'Keep moving',
      'description':
      'A short walk is a simple way to add more movement to your day.',
    },
    {
      'title': 'Make time to rest',
      'description':
      'A consistent bedtime can support better sleep habits.',
    },
  ];

  @override
  void initState() {
    super.initState();

    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);

    _fadeAnimation = CurvedAnimation(
      parent: _introController,
      curve: const Interval(
        0.0,
        0.85,
        curve: Curves.easeOut,
      ),
    );

    _scaleAnimation = Tween<double>(
      begin: 0.75,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _introController,
        curve: Curves.elasticOut,
      ),
    );

    _introController.forward();
  }

  @override
  void dispose() {
    _introController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  String get _greeting {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return 'Good Morning!';
    } else if (hour < 17) {
      return 'Good Afternoon!';
    } else {
      return 'Good Evening!';
    }
  }

  IconData get _greetingIcon {
    return DateTime.now().hour < 17
        ? Icons.wb_sunny_rounded
        : Icons.nightlight_round;
  }

  String get _today {
    final now = DateTime.now();

    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];

    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return '${days[now.weekday - 1]}, '
        '${now.day} ${months[now.month - 1]}';
  }

  Widget _header() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'HEALTH TRACKER',
                style: TextStyle(
                  color: orange,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Flexible(
                    child: Text(
                      _greeting,
                      style: const TextStyle(
                        color: navy,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    _greetingIcon,
                    color: orange,
                    size: 25,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                _today,
                style: const TextStyle(
                  color: muted,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        Material(
          color: Colors.white,
          shape: const CircleBorder(),
          child: InkWell(
            onTap: widget.onOpenNotifications,
            customBorder: const CircleBorder(),
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: border),
              ),
              child: const Icon(
                Icons.notifications_none_rounded,
                color: navy,
                size: 24,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _wellnessCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(21),
      decoration: BoxDecoration(
        color: const Color(0xFF58413B),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: orange.withValues(alpha: 0.12),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "TODAY'S WELLNESS",
                  style: TextStyle(
                    color: Color(0xFFFFC3AE),
                    fontSize: 10,
                    letterSpacing: 1.4,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  "You're making\nprogress!",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    height: 1.25,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 11),
                const Text(
                  'Keep showing up for your health, one day at a time.',
                  style: TextStyle(
                    color: Color(0xFFFFE5DA),
                    fontSize: 11,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF70534A),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.auto_awesome_rounded,
                        color: Color(0xFFFFC3AE),
                        size: 14,
                      ),
                      SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          'Keep it going!',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          AnimatedBuilder(
            animation: _introController,
            builder: (context, child) {
              return SizedBox(
                width: 122,
                height: 122,
                child: CustomPaint(
                  painter: _WellnessRingPainter(
                    progress: 0.82 *
                        Curves.easeOutCubic.transform(
                          _introController.value,
                        ),
                    trackColor: const Color(0xFF806157),
                    progressColor: const Color(0xFFFFA17F),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${(82 * _introController.value).round()}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 31,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const Text(
                          '/ 100',
                          style: TextStyle(
                            color: Color(0xFFFFE5DA),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _sectionHeading(
      String title,
      String subtitle,
      ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: navy,
            fontSize: 19,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          subtitle,
          style: const TextStyle(
            color: muted,
            fontSize: 11,
          ),
        ),
      ],
    );
  }

  Widget _cloverLeaf({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    required Color iconColor,
    required BorderRadius borderRadius,
    required VoidCallback onTap,
  }) {
    return Material(
      color: color,
      borderRadius: borderRadius,
      child: InkWell(
        onTap: onTap,
        borderRadius: borderRadius,
        splashColor: orange.withValues(alpha: 0.12),
        child: Padding(
          padding: const EdgeInsets.all(9),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: iconColor,
                size: 25,
              ),
              const SizedBox(height: 6),
              Text(
                title,
                style: const TextStyle(
                  color: navy,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: navy,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _clover() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double size = math.min(
          math.max(
            0.0,
            constraints.maxWidth - 12.0,
          ),
          320.0,
        );

        final double leafSize = size * 0.44;
        final double gap = size * 0.018;
        final double total = leafSize * 2 + gap;
        final double start = (size - total) / 2;

        return Center(
          child: SizedBox(
            width: size,
            height: size + 18,
            child: AnimatedBuilder(
              animation: Listenable.merge([
                _introController,
                _pulseController,
              ]),
              builder: (context, child) {
                final double pulse =
                    1.0 + _pulseController.value * 0.025;

                return Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      top: start,
                      left: start,
                      width: leafSize,
                      height: leafSize,
                      child: Transform.scale(
                        scale: _scaleAnimation.value,
                        child: _cloverLeaf(
                          title: 'Water',
                          value: '1.5 L',
                          icon: Icons.water_drop_rounded,
                          color: const Color(0xFFFFE6DA),
                          iconColor: const Color(0xFFE76D45),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(65),
                            topRight: Radius.circular(65),
                            bottomLeft: Radius.circular(65),
                            bottomRight: Radius.circular(12),
                          ),
                          onTap: widget.onOpenWater,
                        ),
                      ),
                    ),
                    Positioned(
                      top: start,
                      right: start,
                      width: leafSize,
                      height: leafSize,
                      child: Transform.scale(
                        scale: _scaleAnimation.value,
                        child: _cloverLeaf(
                          title: 'Sleep',
                          value: '7h 30m',
                          icon: Icons.nightlight_round,
                          color: const Color(0xFFFFF0E7),
                          iconColor: const Color(0xFFB96A50),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(65),
                            topRight: Radius.circular(65),
                            bottomLeft: Radius.circular(12),
                            bottomRight: Radius.circular(65),
                          ),
                          onTap: widget.onOpenSleep,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: start + 18,
                      left: start,
                      width: leafSize,
                      height: leafSize,
                      child: Transform.scale(
                        scale: _scaleAnimation.value,
                        child: _cloverLeaf(
                          title: 'Steps',
                          value: '7,800',
                          icon: Icons.directions_walk_rounded,
                          color: const Color(0xFFFFDCCB),
                          iconColor: const Color(0xFFDA754F),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(65),
                            topRight: Radius.circular(12),
                            bottomLeft: Radius.circular(65),
                            bottomRight: Radius.circular(65),
                          ),
                          onTap: widget.onOpenSteps,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: start + 18,
                      right: start,
                      width: leafSize,
                      height: leafSize,
                      child: Transform.scale(
                        scale: _scaleAnimation.value,
                        child: _cloverLeaf(
                          title: 'Calories',
                          value: '1,110',
                          icon: Icons.local_fire_department_rounded,
                          color: const Color(0xFFFFCDB7),
                          iconColor: orange,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(12),
                            topRight: Radius.circular(65),
                            bottomLeft: Radius.circular(65),
                            bottomRight: Radius.circular(65),
                          ),
                          onTap: widget.onOpenCalories,
                        ),
                      ),
                    ),
                    Transform.scale(
                      scale: pulse,
                      child: Container(
                        width: 51,
                        height: 51,
                        decoration: BoxDecoration(
                          color: orange,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white,
                            width: 5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: orange.withValues(
                                alpha: 0.25,
                              ),
                              blurRadius: 15,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.favorite_rounded,
                          color: Colors.white,
                          size: 23,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _bloomCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        14,
        20,
        14,
        15,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: border),
      ),
      child: Column(
        children: [
          const Text(
            'YOUR DAILY BLOOM',
            style: TextStyle(
              color: orange,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Four steps to a healthier you',
            style: TextStyle(
              color: muted,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 12),
          _clover(),
          const SizedBox(height: 5),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.touch_app_outlined,
                size: 15,
                color: muted,
              ),
              SizedBox(width: 6),
              Text(
                'Tap a leaf to explore your progress',
                style: TextStyle(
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

  Widget _quickAction({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color tint,
    required Color accent,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(17),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(17),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: border),
          ),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: tint,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  icon,
                  color: accent,
                  size: 23,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: navy,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: muted,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                color: Color(0xFFB9A49B),
                size: 14,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _heartRateCard() {
    return Material(
      color: const Color(0xFFFFF0EB),
      borderRadius: BorderRadius.circular(19),
      child: InkWell(
        onTap: widget.onOpenHeartRate,
        borderRadius: BorderRadius.circular(19),
        child: Padding(
          padding: const EdgeInsets.all(17),
          child: Row(
            children: [
              AnimatedBuilder(
                animation: _pulseController,
                builder: (context, child) {
                  return Transform.scale(
                    scale:
                    1.0 + _pulseController.value * 0.12,
                    child: child,
                  );
                },
                child: const Icon(
                  Icons.favorite_rounded,
                  color: orange,
                  size: 33,
                ),
              ),
              const SizedBox(width: 15),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Heart Rate',
                      style: TextStyle(
                        color: navy,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Check your heart health',
                      style: TextStyle(
                        color: muted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_rounded,
                color: orange,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _healthyTipCard() {
    final tip = _tips[_selectedTip];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0E8),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.lightbulb_outline_rounded,
                color: Color(0xFFD96743),
                size: 21,
              ),
              const SizedBox(width: 9),
              const Expanded(
                child: Text(
                  'A LITTLE HEALTHY REMINDER',
                  style: TextStyle(
                    color: Color(0xFFD96743),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  setState(() {
                    _selectedTip =
                        (_selectedTip + 1) % _tips.length;
                  });
                },
                icon: const Icon(
                  Icons.refresh_rounded,
                  color: Color(0xFFD96743),
                ),
                tooltip: 'Next health tip',
              ),
            ],
          ),
          const SizedBox(height: 10),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Column(
              key: ValueKey(_selectedTip),
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tip['title']!,
                  style: const TextStyle(
                    color: navy,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  tip['description']!,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 11,
                    height: 1.6,
                  ),
                ),
              ],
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
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            18,
            18,
            18,
            30,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 550,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _header(),
                  const SizedBox(height: 23),
                  _wellnessCard(),
                  const SizedBox(height: 27),
                  _sectionHeading(
                    'Your Daily Bloom',
                    'A beautiful view of your daily essentials',
                  ),
                  const SizedBox(height: 14),
                  _bloomCard(),
                  const SizedBox(height: 26),
                  _sectionHeading(
                    'Your next healthy move',
                    'Small actions make a difference',
                  ),
                  const SizedBox(height: 14),
                  _quickAction(
                    title: 'Track your activity',
                    subtitle:
                    'Explore steps and daily movement',
                    icon: Icons.directions_walk_rounded,
                    tint: peach,
                    accent: const Color(0xFFE57750),
                    onTap: widget.onOpenSteps,
                  ),
                  const SizedBox(height: 11),
                  _quickAction(
                    title: 'Log your water',
                    subtitle:
                    'Keep up with your hydration',
                    icon: Icons.water_drop_outlined,
                    tint: const Color(0xFFFFEDE5),
                    accent: const Color(0xFFE76D45),
                    onTap: widget.onOpenWater,
                  ),
                  const SizedBox(height: 23),
                  _heartRateCard(),
                  const SizedBox(height: 25),
                  _sectionHeading(
                    'Wellness inspiration',
                    'A simple reminder for today',
                  ),
                  const SizedBox(height: 13),
                  _healthyTipCard(),
                  const SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        widget.onSelectTab(1);
                      },
                      icon: const Icon(
                        Icons.grid_view_rounded,
                      ),
                      label: const Text(
                        'Explore All Health Trackers',
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: orange,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          vertical: 17,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(15),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WellnessRingPainter extends CustomPainter {
  final double progress;
  final Color trackColor;
  final Color progressColor;

  const _WellnessRingPainter({
    required this.progress,
    required this.trackColor,
    required this.progressColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    final double radius =
        math.min(size.width, size.height) / 2.0 - 9.0;

    final rect = Rect.fromCircle(
      center: center,
      radius: radius,
    );

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;

    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      rect,
      0.0,
      2.0 * math.pi,
      false,
      trackPaint,
    );

    canvas.drawArc(
      rect,
      -math.pi / 2.0,
      2.0 * math.pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(
      covariant _WellnessRingPainter oldDelegate,
      ) {
    return oldDelegate.progress != progress ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.progressColor != progressColor;
  }
}
