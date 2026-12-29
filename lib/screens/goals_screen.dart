
import 'package:flutter/material.dart';
import '../models/step_data.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class GoalsScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onOpenSteps;
  final VoidCallback onOpenWater;
  final VoidCallback onOpenSleep;
  final VoidCallback onOpenWorkouts;
  final VoidCallback onOpenWeight;
  final VoidCallback? onOpenAchievements;

  const GoalsScreen({
    super.key,
    required this.onBack,
    required this.onOpenSteps,
    required this.onOpenWater,
    required this.onOpenSleep,
    required this.onOpenWorkouts,
    required this.onOpenWeight,
    this.onOpenAchievements,
  });

  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {
  static const orange = Color(0xFFFF663B);
  static const dark = Color(0xFF263344);
  static const grey = Color(0xFF87909C);
  static const background = Color(0xFFF7F8FA);
  static const peach = Color(0xFFFFF1EB);

  double stepGoal = 10000;
  double waterGoal = 2.5;
  double sleepGoal = 8;
  double workoutGoal = 4;
  double weightGoal = 58;

  final double steps = 7842;
  final double water = 1.8;
  final double sleep = 7.53;
  final double workouts = 2;
  final double weight = 62;

  double progress(double value, double target) {
    if (target <= 0) return 0;
    return (value / target).clamp(0.0, 1.0);
  }

  int percent(double value, double target) {
    return (progress(value, target) * 100).round();
  }

  String number(double value) {
    return value.toStringAsFixed(
      value == value.roundToDouble() ? 0 : 1,
    );
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: orange,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> manageGoals() async {
    final result = await showModalBottomSheet<List<double>>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (_) => _ManageGoalsSheet(
        values: [
          stepGoal,
          waterGoal,
          sleepGoal,
          workoutGoal,
          weightGoal,
        ],
      ),
    );

    if (!mounted || result == null) return;

    setState(() {
      stepGoal = result[0];
      waterGoal = result[1];
      sleepGoal = result[2];
      workoutGoal = result[3];
      weightGoal = result[4];
    });
    StepData.goalNotifier.value = stepGoal.round();

    if (AuthService.instance.isSignedIn) {
      await FirestoreService.instance
          .updateGoals({
            'steps': stepGoal,
            'waterL': waterGoal,
            'sleepH': sleepGoal,
            'workoutsPerWeek': workoutGoal,
            'weightKg': weightGoal,
          })
          .catchError((_) {});
    }

    if (!mounted) return;
    showMessage('Goals saved to Firebase!');
  }

  Widget header() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 17),
      child: Row(
        children: [
          GestureDetector(
            onTap: widget.onBack,
            child: Container(
              width: 39,
              height: 39,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.chevron_left_rounded,
                size: 23,
                color: dark,
              ),
            ),
          ),
          const SizedBox(width: 11),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'BUILD YOUR RHYTHM',
                  style: TextStyle(
                    color: grey,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.6,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'My goals',
                  style: TextStyle(
                    color: dark,
                    fontSize: 21,
                    height: 1,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 39,
            height: 39,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                const Icon(
                  Icons.notifications_none_rounded,
                  color: dark,
                  size: 22,
                ),
                Positioned(
                  right: 9,
                  top: 8,
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: orange,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget consistencyCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 19,
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFFFF0E8),
            Color(0xFFFFF8F4),
          ],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFFFE8DC),
        ),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'WEEKLY CONSISTENCY',
                  style: TextStyle(
                    fontSize: 9,
                    letterSpacing: 1.2,
                    color: grey,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  '68%',
                  style: TextStyle(
                    fontSize: 31,
                    fontWeight: FontWeight.w800,
                    color: dark,
                    height: 1,
                  ),
                ),
                SizedBox(height: 7),
                Text(
                  '0 of 5 goals completed.',
                  style: TextStyle(
                    fontSize: 11,
                    color: grey,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 87,
            height: 87,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 82,
                  height: 82,
                  child: CircularProgressIndicator(
                    value: 0.68,
                    strokeWidth: 6,
                    backgroundColor: Colors.white,
                    color: orange,
                    strokeCap: StrokeCap.round,
                  ),
                ),
                const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '0 goals',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: dark,
                      ),
                    ),
                    Text(
                      'completed',
                      style: TextStyle(
                        fontSize: 9,
                        color: grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget goalCard({
    required String title,
    required String subtitle,
    required int percentage,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(15),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 13,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: const Color(0xFFEEF0F2),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 37,
                  height: 37,
                  decoration: BoxDecoration(
                    color: peach,
                    borderRadius: BorderRadius.circular(11),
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
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: const TextStyle(
                                color: dark,
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          Text(
                            '$percentage%',
                            style: const TextStyle(
                              color: dark,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: grey,
                          fontSize: 10,
                        ),
                      ),
                      const SizedBox(height: 9),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(5),
                        child: LinearProgressIndicator(
                          value: (percentage / 100).clamp(0.0, 1.0),
                          minHeight: 4,
                          backgroundColor: const Color(0xFFF0F1F3),
                          valueColor:
                          const AlwaysStoppedAnimation<Color>(
                            orange,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget goalsSection() {
    return Column(
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Active goals',
                style: TextStyle(
                  color: dark,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            TextButton(
              onPressed: manageGoals,
              child: const Text(
                'Edit',
                style: TextStyle(
                  color: orange,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        goalCard(
          title: 'Daily steps',
          subtitle:
          '${steps.toInt()} / ${stepGoal.toInt()} steps',
          percentage: percent(steps, stepGoal),
          icon: Icons.directions_walk_rounded,
          onTap: widget.onOpenSteps,
        ),
        goalCard(
          title: 'Water',
          subtitle: '${number(water)} / ${number(waterGoal)} L',
          percentage: percent(water, waterGoal),
          icon: Icons.water_drop_outlined,
          onTap: widget.onOpenWater,
        ),
        goalCard(
          title: 'Sleep',
          subtitle: '7h 32m / ${number(sleepGoal)}h',
          percentage: percent(sleep, sleepGoal),
          icon: Icons.nightlight_round,
          onTap: widget.onOpenSleep,
        ),
        goalCard(
          title: 'Weekly workouts',
          subtitle:
          '${workouts.toInt()} / ${workoutGoal.toInt()} sessions',
          percentage: percent(workouts, workoutGoal),
          icon: Icons.fitness_center_rounded,
          onTap: widget.onOpenWorkouts,
        ),
        goalCard(
          title: 'Target weight',
          subtitle:
          '${number(weight)} / ${number(weightGoal)} kg',
          percentage: weightGoal == 58
              ? 46
              : percent(weightGoal, weight),
          icon: Icons.monitor_weight_outlined,
          onTap: widget.onOpenWeight,
        ),
      ],
    );
  }

  Widget manageButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton.icon(
        onPressed: manageGoals,
        icon: const Icon(
          Icons.add_rounded,
          size: 19,
        ),
        label: const Text(
          'Manage goals',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w800,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: orange,
          foregroundColor: Colors.white,
          elevation: 2,
          shadowColor: orange.withValues(alpha: 0.25),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(13),
          ),
        ),
      ),
    );
  }

  Widget achievementsButton() {
    return Material(
      color: dark,
      borderRadius: BorderRadius.circular(13),
      child: InkWell(
        onTap: widget.onOpenAchievements ??
                () => showMessage(
              'Streaks & Achievements screen coming next!',
            ),
        borderRadius: BorderRadius.circular(13),
        child: const Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 14,
          ),
          child: Row(
            children: [
              Icon(
                Icons.auto_awesome_rounded,
                color: Colors.white,
                size: 17,
              ),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'View streaks & achievements',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: Colors.white,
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
      child: SafeArea(
        top: false,
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  header(),
                  consistencyCard(),
                  const SizedBox(height: 14),
                  goalsSection(),
                  const SizedBox(height: 7),
                  manageButton(),
                  const SizedBox(height: 10),
                  achievementsButton(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ManageGoalsSheet extends StatefulWidget {
  final List<double> values;

  const _ManageGoalsSheet({
    required this.values,
  });

  @override
  State<_ManageGoalsSheet> createState() =>
      _ManageGoalsSheetState();
}

class _ManageGoalsSheetState extends State<_ManageGoalsSheet> {
  static const orange = Color(0xFFFF663B);
  static const dark = Color(0xFF263344);

  late final List<TextEditingController> controllers;

  final labels = [
    'Daily steps',
    'Water target (L)',
    'Sleep target (hours)',
    'Weekly workouts',
    'Target weight (kg)',
  ];

  @override
  void initState() {
    super.initState();

    controllers = widget.values.map((value) {
      final text = value == value.roundToDouble()
          ? value.toInt().toString()
          : value.toString();
      return TextEditingController(text: text);
    }).toList();
  }

  @override
  void dispose() {
    for (final controller in controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void save() {
    final values = controllers
        .map((controller) =>
        double.tryParse(controller.text.trim()))
        .toList();

    if (values.any((value) => value == null || value <= 0)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter valid goal values.'),
        ),
      );
      return;
    }

    if (values[0]! > 100000 ||
        values[1]! > 20 ||
        values[2]! > 24 ||
        values[3]! > 30 ||
        values[4]! > 500) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter realistic goal values.'),
        ),
      );
      return;
    }

    Navigator.of(context).pop(
      values.cast<double>(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      heightFactor: 0.85,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          18,
          20,
          MediaQuery.of(context).viewInsets.bottom + 20,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE2E4E8),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Manage goals',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: dark,
                ),
              ),
              const SizedBox(height: 7),
              const Text(
                'Set your personal daily and weekly targets.',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 22),
              for (int i = 0; i < labels.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: TextField(
                    controller: controllers[i],
                    keyboardType:
                    const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: labels[i],
                      filled: true,
                      fillColor: const Color(0xFFF7F8FA),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Save goals',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

