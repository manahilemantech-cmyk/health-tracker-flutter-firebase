
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import 'record_sleep_sheet.dart';

class SleepDashboardScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onOpenAnalytics;
  final VoidCallback? onRecordSleep;

  const SleepDashboardScreen({
    super.key,
    required this.onBack,
    required this.onOpenAnalytics,
    this.onRecordSleep,
  });

  @override
  State<SleepDashboardScreen> createState() =>
      _SleepDashboardScreenState();
}

class _SleepDashboardScreenState
    extends State<SleepDashboardScreen> {
  static const Color orange = Color(0xFFFF6538);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7B8798);
  static const Color background = Color(0xFFF5F6F8);
  static const Color peach = Color(0xFFFFF5EF);

  TimeOfDay _bedtime = const TimeOfDay(hour: 23, minute: 8);
  TimeOfDay _wakeUpTime = const TimeOfDay(hour: 6, minute: 40);
  double _duration = 7.53;

  String _formatTime(TimeOfDay time) {
    final hours = time.hour.toString().padLeft(2, '0');
    final minutes = time.minute.toString().padLeft(2, '0');
    return '$hours:$minutes';
  }

  String _formatDuration(double hours) {
    final totalMinutes = (hours * 60).round();
    final h = totalMinutes ~/ 60;
    final m = totalMinutes % 60;
    return '${h}h ${m}m';
  }

  void _openRecordSleep() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return RecordSleepSheet(
          onSave: (bedtime, wakeUpTime, duration) {
            if (!mounted) return;

            setState(() {
              _bedtime = bedtime;
              _wakeUpTime = wakeUpTime;
              _duration = duration;
            });

            if (AuthService.instance.isSignedIn) {
              FirestoreService.instance
                  .addSleepLog(
                    bedtime: _formatTime(bedtime),
                    wakeUpTime: _formatTime(wakeUpTime),
                    durationHours: duration,
                  )
                  .catchError((_) {});
            }

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Sleep recorded to Firebase!'),
                backgroundColor: orange,
              ),
            );
          },
        );
      },
    );
  }

  Widget _header() {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            onPressed: widget.onBack,
            icon: const Icon(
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
                'LAST NIGHT',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.6,
                  color: muted,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'Sleep',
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
          width: 40,
          height: 40,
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

  Widget _progressCard() {
    return Container(
      height: 215,
      width: double.infinity,
      decoration: BoxDecoration(
        color: peach,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFFFFEAE1),
        ),
      ),
      child: Stack(
        children: [
          const Positioned(
            top: 19,
            left: 20,
            child: Icon(
              Icons.nightlight_outlined,
              color: orange,
              size: 22,
            ),
          ),
          Center(
            child: SizedBox(
              height: 174,
              width: 174,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    height: 174,
                    width: 174,
                    child: CircularProgressIndicator(
                      value: (_duration / 8).clamp(0.0, 1.0),
                      strokeWidth: 10,
                      strokeCap: StrokeCap.butt,
                      backgroundColor:
                      const Color(0xFFE9EDF1),
                      valueColor:
                      const AlwaysStoppedAnimation<Color>(
                        orange,
                      ),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _formatDuration(_duration),
                        style: const TextStyle(
                          fontSize: 27,
                          fontWeight: FontWeight.w800,
                          color: dark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'of 8 hour goal',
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
          ),
        ],
      ),
    );
  }

  Widget _stat(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: dark,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              color: muted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statistics() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        children: [
          _stat(_formatTime(_bedtime), 'Bedtime'),
          Container(
            height: 34,
            width: 1,
            color: const Color(0xFFE5E7EB),
          ),
          _stat(_formatTime(_wakeUpTime), 'Wake-up'),
          Container(
            height: 34,
            width: 1,
            color: const Color(0xFFE5E7EB),
          ),
          _stat('87', 'Sleep score'),
        ],
      ),
    );
  }

  Widget _trend() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Your trend',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
            InkWell(
              onTap: widget.onOpenAnalytics,
              child: const Text(
                '7 days',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: orange,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 13),
        Container(
          width: double.infinity,
          height: 146,
          padding: const EdgeInsets.fromLTRB(
            12,
            16,
            12,
            10,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(19),
          ),
          child: Column(
            children: [
              Expanded(
                child: CustomPaint(
                  painter: _SleepTrendPainter(),
                  child: const SizedBox(
                    width: double.infinity,
                  ),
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
                      fontSize: 9,
                      color: muted,
                    ),
                  ),
                  Text(
                    'Wed',
                    style: TextStyle(
                      fontSize: 9,
                      color: muted,
                    ),
                  ),
                  Text(
                    'Fri',
                    style: TextStyle(
                      fontSize: 9,
                      color: muted,
                    ),
                  ),
                  Text(
                    'Sun',
                    style: TextStyle(
                      fontSize: 9,
                      color: muted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _detailRow({
    required String title,
    required String subtitle,
    required String value,
  }) {
    return Container(
      height: 65,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      color: Colors.white,
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3ED),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.nightlight_outlined,
              size: 18,
              color: orange,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: dark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 10,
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
          const SizedBox(width: 8),
          const Icon(
            Icons.chevron_right_rounded,
            size: 19,
            color: muted,
          ),
        ],
      ),
    );
  }

  Widget _details() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Details',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: dark,
          ),
        ),
        const SizedBox(height: 13),
        ClipRRect(
          borderRadius: BorderRadius.circular(17),
          child: Column(
            children: [
              _detailRow(
                title: 'Deep sleep',
                subtitle: '1h 42m',
                value: '23%',
              ),
              const Divider(
                height: 1,
                color: Color(0xFFF0F1F3),
              ),
              _detailRow(
                title: 'Consistency',
                subtitle: 'Very good',
                value: '± 24 min',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _recordSleepButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton.icon(
        onPressed: _openRecordSleep,
        style: ElevatedButton.styleFrom(
          backgroundColor: orange,
          foregroundColor: Colors.white,
          elevation: 2,
          shadowColor: orange.withValues(alpha: 0.20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        icon: const Icon(
          Icons.add_rounded,
          size: 21,
        ),
        label: const Text(
          'Record sleep',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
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
        padding: const EdgeInsets.fromLTRB(
          13,
          16,
          13,
          28,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(),
            const SizedBox(height: 22),
            _progressCard(),
            _statistics(),
            const SizedBox(height: 6),
            _trend(),
            const SizedBox(height: 22),
            _details(),
            const SizedBox(height: 17),
            _recordSleepButton(),
          ],
        ),
      ),
    );
  }
}

class _SleepTrendPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final points = [
      Offset(0, size.height * 0.83),
      Offset(size.width * 0.19, size.height * 0.48),
      Offset(size.width * 0.37, size.height * 0.72),
      Offset(size.width * 0.63, size.height * 0.32),
      Offset(size.width * 0.78, size.height * 0.52),
      Offset(size.width, size.height * 0.18),
    ];

    final path = Path()
      ..moveTo(points[0].dx, points[0].dy)
      ..cubicTo(
        size.width * 0.08,
        size.height * 0.82,
        size.width * 0.10,
        size.height * 0.46,
        points[1].dx,
        points[1].dy,
      )
      ..cubicTo(
        size.width * 0.28,
        size.height * 0.48,
        size.width * 0.27,
        size.height * 0.77,
        points[2].dx,
        points[2].dy,
      )
      ..cubicTo(
        size.width * 0.48,
        size.height * 0.65,
        size.width * 0.48,
        size.height * 0.27,
        points[3].dx,
        points[3].dy,
      )
      ..cubicTo(
        size.width * 0.70,
        size.height * 0.30,
        size.width * 0.70,
        size.height * 0.57,
        points[4].dx,
        points[4].dy,
      )
      ..cubicTo(
        size.width * 0.88,
        size.height * 0.53,
        size.width * 0.93,
        size.height * 0.28,
        points[5].dx,
        points[5].dy,
      );

    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFFB98391).withValues(alpha: 0.20),
          const Color(0xFFB98391).withValues(alpha: 0.01),
        ],
      ).createShader(
        Rect.fromLTWH(
          0,
          0,
          size.width,
          size.height,
        ),
      );

    canvas.drawPath(fillPath, fillPaint);

    final linePaint = Paint()
      ..color = const Color(0xFFB98391)
      ..strokeWidth = 2.2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(path, linePaint);

    final marker = Offset(
      size.width * 0.77,
      size.height * 0.50,
    );

    canvas.drawCircle(
      marker,
      5,
      Paint()..color = Colors.white,
    );

    canvas.drawCircle(
      marker,
      3.4,
      Paint()
        ..color = const Color(0xFFB98391)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
