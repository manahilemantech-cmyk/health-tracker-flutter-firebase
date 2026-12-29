
import 'package:flutter/material.dart';

class QuickAddScreen extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onOpenSteps;
  final VoidCallback onOpenCalories;
  final VoidCallback onOpenWater;
  final VoidCallback onOpenWorkout;
  final VoidCallback onOpenSleep;
  final VoidCallback onOpenHeartRate;
  final VoidCallback onOpenBloodPressure;
  final VoidCallback onOpenMedicine;
  final VoidCallback onOpenMood;

  const QuickAddScreen({
    super.key,
    required this.onBack,
    required this.onOpenSteps,
    required this.onOpenCalories,
    required this.onOpenWater,
    required this.onOpenWorkout,
    required this.onOpenSleep,
    required this.onOpenHeartRate,
    required this.onOpenBloodPressure,
    required this.onOpenMedicine,
    required this.onOpenMood,
  });

  static const Color orange = Color(0xFFFF6538);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7B8798);
  static const Color background = Color(0xFFF5F6F8);

  Widget _quickTile(
      IconData icon,
      String title, {
        VoidCallback? onTap,
      }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 75,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFFF0F1F3),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 33,
                height: 33,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1EA),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(
                  icon,
                  color: orange,
                  size: 18,
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: dark,
                  ),
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                size: 18,
                color: muted,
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
                        'TRACK SOMETHING',
                        style: TextStyle(
                          fontSize: 10,
                          letterSpacing: 1.7,
                          color: muted,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Quick add',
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
            ),
            const SizedBox(height: 24),
            const Text(
              'What would you like to record? Most entries take less than a minute.',
              style: TextStyle(
                fontSize: 12,
                color: muted,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                _quickTile(
                  Icons.restaurant_rounded,
                  'Food',
                  onTap: onOpenCalories,
                ),
                const SizedBox(width: 10),
                _quickTile(
                  Icons.water_drop_outlined,
                  'Water',
                  onTap: onOpenWater,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                _quickTile(
                  Icons.directions_walk_rounded,
                  'Steps',
                  onTap: onOpenSteps,
                ),
                const SizedBox(width: 10),
                _quickTile(
                  Icons.monitor_weight_outlined,
                  'Weight',
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                _quickTile(
                  Icons.nightlight_round,
                  'Sleep',
                  onTap: onOpenSleep,
                ),
                const SizedBox(width: 10),
                _quickTile(
                  Icons.fitness_center_rounded,
                  'Workout',
                  onTap: onOpenWorkout,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                _quickTile(
                  Icons.favorite_border_rounded,
                  'Heart rate',
                  onTap: onOpenHeartRate,
                ),
                const SizedBox(width: 10),
                _quickTile(
                  Icons.bar_chart_rounded,
                  'Blood pressure',
                  onTap: onOpenBloodPressure,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                _quickTile(
                  Icons.medication_outlined,
                  'Medicine',
                  onTap: onOpenMedicine,
                ),
                const SizedBox(width: 10),
                _quickTile(
                  Icons.sentiment_satisfied_alt_outlined,
                  'Mood',
                  onTap: onOpenMood,
                ),
              ],
            ),
            const SizedBox(height: 19),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF8F4),
                borderRadius: BorderRadius.circular(17),
                border: Border.all(
                  color: const Color(0xFFFFEEE5),
                ),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.auto_awesome_outlined,
                    color: orange,
                    size: 23,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Make tracking effortless',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: dark,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Connect a wearable to sync steps, sleep, and heart rate automatically.',
                          style: TextStyle(
                            fontSize: 10,
                            color: muted,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Connect',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: orange,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
