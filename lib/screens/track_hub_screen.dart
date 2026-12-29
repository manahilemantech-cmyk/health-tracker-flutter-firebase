
import 'package:flutter/material.dart';

class TrackHubScreen extends StatelessWidget {
  final VoidCallback onOpenSteps;
  final VoidCallback onOpenCalories;
  final VoidCallback onOpenWater;
  final VoidCallback onOpenSleep;
  final VoidCallback onOpenWorkouts;
  final VoidCallback onOpenWeight;
  final VoidCallback onOpenBMI;
  final VoidCallback onOpenVitals;
  final VoidCallback onOpenHeartRate;
  final VoidCallback onOpenBloodPressure;
  final VoidCallback onOpenBloodGlucose;
  final VoidCallback onOpenBloodOxygen;
  final VoidCallback onOpenTemperature;
  final VoidCallback onOpenMedicine;
  final VoidCallback onOpenMood;
  final VoidCallback onOpenSymptoms;

  const TrackHubScreen({
    super.key,
    required this.onOpenSteps,
    required this.onOpenCalories,
    required this.onOpenWater,
    required this.onOpenSleep,
    required this.onOpenWorkouts,
    required this.onOpenWeight,
    required this.onOpenBMI,
    required this.onOpenVitals,
    required this.onOpenHeartRate,
    required this.onOpenBloodPressure,
    required this.onOpenBloodGlucose,
    required this.onOpenBloodOxygen,
    required this.onOpenTemperature,
    required this.onOpenMedicine,
    required this.onOpenMood,
    required this.onOpenSymptoms,
  });

  static const Color orange = Color(0xFFFF663B);
  static const Color navy = Color(0xFF263344);
  static const Color muted = Color(0xFF7C8796);
  static const Color background = Color(0xFFFFFAF7);
  static const Color lightPeach = Color(0xFFFFE8DC);
  static const Color softPeach = Color(0xFFFFF3ED);
  static const Color borderColor = Color(0xFFF3E5DE);

  Widget _dailyTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color accent,
    required Color tint,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(19),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(19),
        child: Container(
          constraints: const BoxConstraints(minHeight: 150),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(19),
            border: Border.all(
              color: borderColor,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 43,
                height: 43,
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
              const SizedBox(height: 17),
              Text(
                title,
                style: const TextStyle(
                  color: navy,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(
                  color: muted,
                  fontSize: 10,
                ),
              ),
              const Spacer(),
              Align(
                alignment: Alignment.centerRight,
                child: Icon(
                  Icons.arrow_outward_rounded,
                  color: accent,
                  size: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _healthRow({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
    bool last = false,
  }) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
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
                    color: softPeach,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: orange,
                    size: 21,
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
                      const SizedBox(height: 4),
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
                  Icons.chevron_right_rounded,
                  color: Color(0xFFB9A49B),
                  size: 21,
                ),
              ],
            ),
          ),
        ),
        if (!last)
          const Divider(
            height: 1,
            indent: 70,
            endIndent: 15,
            color: borderColor,
          ),
      ],
    );
  }

  Widget _sectionTitle(
      String title, {
        String? subtitle,
      }) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 23,
        bottom: 13,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: navy,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(
                color: muted,
                fontSize: 11,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _group(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: borderColor,
        ),
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _hero() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: lightPeach,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFFFFD8C6),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'DAILY WELLNESS',
                  style: TextStyle(
                    color: orange,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.3,
                  ),
                ),
                const SizedBox(height: 9),
                const Text(
                  'Your health,\none place.',
                  style: TextStyle(
                    color: navy,
                    fontSize: 23,
                    height: 1.2,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Choose what you want to track today.',
                  style: TextStyle(
                    color: Color(0xFF70534A),
                    fontSize: 11,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 15),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: const Text(
                    '16 health trackers',
                    style: TextStyle(
                      color: orange,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 86,
            height: 86,
            decoration: const BoxDecoration(
              color: softPeach,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.monitor_heart_outlined,
              color: orange,
              size: 48,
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
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          18,
          17,
          18,
          28,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 550,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'YOUR WELLNESS SPACE',
                  style: TextStyle(
                    color: muted,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.4,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Health Tracker',
                  style: TextStyle(
                    color: navy,
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 19),
                _hero(),
                _sectionTitle(
                  'Daily essentials',
                  subtitle: 'Build healthy habits every day',
                ),
                GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.06,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    _dailyTile(
                      title: 'Hydration',
                      subtitle: 'Daily water intake',
                      icon: Icons.water_drop_outlined,
                      accent: const Color(0xFFE76D45),
                      tint: const Color(0xFFFFE6DA),
                      onTap: onOpenWater,
                    ),
                    _dailyTile(
                      title: 'Sleep',
                      subtitle: 'Rest and recovery',
                      icon: Icons.nightlight_round,
                      accent: const Color(0xFFB96A50),
                      tint: const Color(0xFFFFF0E7),
                      onTap: onOpenSleep,
                    ),
                    _dailyTile(
                      title: 'Workouts',
                      subtitle: 'Fitness activities',
                      icon: Icons.fitness_center_rounded,
                      accent: orange,
                      tint: const Color(0xFFFFE8DC),
                      onTap: onOpenWorkouts,
                    ),
                    _dailyTile(
                      title: 'Weight',
                      subtitle: 'Body progress',
                      icon: Icons.monitor_weight_outlined,
                      accent: const Color(0xFFDA754F),
                      tint: const Color(0xFFFFF3ED),
                      onTap: onOpenWeight,
                    ),
                  ],
                ),
                _sectionTitle(
                  'Activity & nutrition',
                  subtitle: 'Understand your daily progress',
                ),
                _group([
                  _healthRow(
                    title: 'Step Tracker',
                    subtitle: 'Walking and daily movement',
                    icon: Icons.directions_walk_rounded,
                    onTap: onOpenSteps,
                  ),
                  _healthRow(
                    title: 'Calories & Food',
                    subtitle: 'Nutrition and energy intake',
                    icon: Icons.local_fire_department_outlined,
                    onTap: onOpenCalories,
                    last: true,
                  ),
                ]),
                _sectionTitle(
                  'Body & vital signs',
                  subtitle: 'Keep your health measurements together',
                ),
                _group([
                  _healthRow(
                    title: 'Vitals Dashboard',
                    subtitle: 'All your vital signs',
                    icon: Icons.monitor_heart_outlined,
                    onTap: onOpenVitals,
                  ),
                  _healthRow(
                    title: 'BMI Calculator',
                    subtitle: 'Body mass index',
                    icon: Icons.calculate_outlined,
                    onTap: onOpenBMI,
                  ),
                  _healthRow(
                    title: 'Heart Rate',
                    subtitle: 'Monitor your pulse',
                    icon: Icons.favorite_border_rounded,
                    onTap: onOpenHeartRate,
                  ),
                  _healthRow(
                    title: 'Blood Pressure',
                    subtitle: 'Systolic and diastolic readings',
                    icon: Icons.speed_rounded,
                    onTap: onOpenBloodPressure,
                  ),
                  _healthRow(
                    title: 'Blood Glucose',
                    subtitle: 'Track your glucose readings',
                    icon: Icons.bloodtype_outlined,
                    onTap: onOpenBloodGlucose,
                  ),
                  _healthRow(
                    title: 'Blood Oxygen',
                    subtitle: 'Monitor SpO2 levels',
                    icon: Icons.air_rounded,
                    onTap: onOpenBloodOxygen,
                  ),
                  _healthRow(
                    title: 'Body Temperature',
                    subtitle: 'Temperature history',
                    icon: Icons.thermostat_rounded,
                    onTap: onOpenTemperature,
                    last: true,
                  ),
                ]),
                _sectionTitle(
                  'Personal wellbeing',
                  subtitle: 'Care for your everyday health',
                ),
                _group([
                  _healthRow(
                    title: 'Medicine',
                    subtitle: 'Medication and reminders',
                    icon: Icons.medication_outlined,
                    onTap: onOpenMedicine,
                  ),
                  _healthRow(
                    title: 'Mood Tracker',
                    subtitle: 'Record how you feel',
                    icon: Icons.sentiment_satisfied_alt_outlined,
                    onTap: onOpenMood,
                  ),
                  _healthRow(
                    title: 'Symptom Tracker',
                    subtitle: 'Log your symptoms',
                    icon: Icons.healing_outlined,
                    onTap: onOpenSymptoms,
                    last: true,
                  ),
                ]),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
