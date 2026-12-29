
import 'package:flutter/material.dart';

class WorkoutDashboardScreen extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onStartWorkout;
  final VoidCallback onOpenHistory;

  const WorkoutDashboardScreen({
    super.key,
    required this.onBack,
    required this.onStartWorkout,
    required this.onOpenHistory,
  });

  static const Color orange = Color(0xFFFF6538);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7B8798);
  static const Color background = Color(0xFFF5F6F8);

  Widget _header() {
    return Row(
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
                'THIS WEEK',
                style: TextStyle(
                  fontSize: 10,
                  letterSpacing: 1.6,
                  color: muted,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'Workouts',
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
      width: double.infinity,
      height: 215,
      decoration: BoxDecoration(
        color: const Color(0xFFFFF4EE),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFFFFEAE0),
        ),
      ),
      child: Stack(
        children: [
          const Positioned(
            top: 18,
            left: 20,
            child: Icon(
              Icons.fitness_center_rounded,
              size: 22,
              color: orange,
            ),
          ),
          Center(
            child: SizedBox(
              width: 174,
              height: 174,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const SizedBox(
                    width: 174,
                    height: 174,
                    child: CircularProgressIndicator(
                      value: 0.5,
                      strokeWidth: 10,
                      strokeCap: StrokeCap.round,
                      backgroundColor: Color(0xFFE9EDF1),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        orange,
                      ),
                    ),
                  ),
                  const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '2',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          color: dark,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'of 4 workouts',
                        style: TextStyle(
                          fontSize: 12,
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

  Widget _statItem(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: dark,
            ),
          ),
          const SizedBox(height: 3),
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
      padding: const EdgeInsets.symmetric(
        vertical: 20,
      ),
      child: Row(
        children: [
          _statItem('66 min', 'Duration'),
          Container(
            height: 32,
            width: 1,
            color: const Color(0xFFE5E7EB),
          ),
          _statItem('306 kcal', 'Burned'),
          Container(
            height: 32,
            width: 1,
            color: const Color(0xFFE5E7EB),
          ),
          _statItem('8 days', 'Streak'),
        ],
      ),
    );
  }

  Widget _workoutItem({
    required String date,
    required String workout,
    required String details,
  }) {
    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: onOpenHistory,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 13,
            vertical: 14,
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1EA),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(
                  Icons.fitness_center_rounded,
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
                      date,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: dark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      workout,
                      style: const TextStyle(
                        fontSize: 11,
                        color: muted,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                details,
                style: const TextStyle(
                  fontSize: 10,
                  color: muted,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.chevron_right_rounded,
                color: muted,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _details() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Details',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
            TextButton.icon(
              onPressed: onOpenHistory,
              icon: const Icon(
                Icons.history_rounded,
                size: 18,
              ),
              label: const Text(
                'View History',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
              style: TextButton.styleFrom(
                foregroundColor: orange,
                padding: const EdgeInsets.symmetric(
                  horizontal: 6,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 13),
        ClipRRect(
          borderRadius: BorderRadius.circular(17),
          child: Column(
            children: [
              _workoutItem(
                date: '10 May',
                workout: 'Outdoor walk',
                details: '42 min · 210 kcal',
              ),
              const Divider(
                height: 1,
                color: Color(0xFFF0F1F3),
              ),
              _workoutItem(
                date: '8 May',
                workout: 'Evening yoga',
                details: '24 min · 96 kcal',
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          20,
          16,
          20,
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
            _details(),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: onStartWorkout,
                icon: const Icon(
                  Icons.add_rounded,
                  size: 21,
                ),
                label: const Text(
                  'Start a workout',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: orange,
                  foregroundColor: Colors.white,
                  elevation: 3,
                  shadowColor: orange.withValues(alpha: 0.2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
