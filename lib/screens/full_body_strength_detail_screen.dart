
import 'package:flutter/material.dart';

class FullBodyStrengthDetailScreen extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onStartWorkout;

  const FullBodyStrengthDetailScreen({
    super.key,
    required this.onBack,
    required this.onStartWorkout,
  });

  static const Color orange = Color(0xFFFF663B);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7C8796);
  static const Color background = Color(0xFFF6F7F9);

  static const List<_Exercise> exercises = [
    _Exercise(
      title: 'Warm-up flow',
      duration: '3 min',
      icon: Icons.directions_run,
      description:
      'Begin with marching in place, shoulder circles, '
          'and gentle full-body movements.',
    ),
    _Exercise(
      title: 'Bodyweight squats',
      duration: '3 × 12',
      icon: Icons.fitness_center,
      description:
      'Stand with your feet shoulder-width apart. '
          'Lower your hips slowly and return to standing.',
    ),
    _Exercise(
      title: 'Standing reach',
      duration: '2 × 10',
      icon: Icons.accessibility_new,
      description:
      'Reach your arms overhead while keeping '
          'your back straight and core engaged.',
    ),
    _Exercise(
      title: 'Glute bridge',
      duration: '3 × 12',
      icon: Icons.airline_seat_flat,
      description:
      'Lie on your back, bend your knees, '
          'and lift your hips while squeezing your glutes.',
    ),
    _Exercise(
      title: 'Wall push-ups',
      duration: '3 × 10',
      icon: Icons.front_hand,
      description:
      'Place your hands on a wall and slowly '
          'bend your elbows to bring your chest closer.',
    ),
    _Exercise(
      title: 'Reverse lunges',
      duration: '2 × 10',
      icon: Icons.directions_walk,
      description:
      'Step backward, lower your body with control, '
          'and return to the starting position.',
    ),
    _Exercise(
      title: 'Standing plank',
      duration: '2 × 30 sec',
      icon: Icons.accessibility,
      description:
      'Keep your body stable, tighten your core, '
          'and maintain a controlled breathing rhythm.',
    ),
    _Exercise(
      title: 'Cool-down stretch',
      duration: '3 min',
      icon: Icons.self_improvement,
      description:
      'Finish with slow breathing and gentle '
          'stretches to relax your muscles.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHero(),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        20, 24, 20, 28,
                      ),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'BEGINNER FRIENDLY',
                            style: TextStyle(
                              color: orange,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.3,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Full Body Strength',
                            style: TextStyle(
                              color: dark,
                              fontSize: 27,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Build strength and improve fitness '
                                'with a balanced full-body workout '
                                'you can complete at home.',
                            style: TextStyle(
                              color: muted,
                              fontSize: 13,
                              height: 1.6,
                            ),
                          ),
                          const SizedBox(height: 22),
                          _buildStats(),
                          const SizedBox(height: 26),
                          _buildExerciseList(context),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _buildStartButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildHero() {
    return SizedBox(
      height: 230,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=900&fit=crop',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: const Color(0xFFFFE9DD),
                child: const Icon(
                  Icons.fitness_center,
                  color: orange,
                  size: 80,
                ),
              );
            },
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.35),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          Positioned(
            top: 16,
            left: 18,
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              child: InkWell(
                onTap: onBack,
                borderRadius: BorderRadius.circular(12),
                child: const SizedBox(
                  width: 42,
                  height: 42,
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    color: dark,
                    size: 18,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStats() {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 20,
        horizontal: 6,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Row(
        children: [
          Expanded(
            child: _WorkoutStat(
              icon: Icons.schedule,
              value: '28 min',
              label: 'DURATION',
            ),
          ),
          Expanded(
            child: _WorkoutStat(
              icon: Icons.signal_cellular_alt,
              value: 'Beginner',
              label: 'LEVEL',
            ),
          ),
          Expanded(
            child: _WorkoutStat(
              icon: Icons.local_fire_department,
              value: '184 kcal',
              label: 'CALORIES',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseList(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Exercises',
                style: TextStyle(
                  color: dark,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                '8 exercises',
                style: TextStyle(
                  color: muted,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          for (int i = 0; i < exercises.length; i++) ...[
            _buildExerciseTile(
              context,
              exercises[i],
              i + 1,
            ),
            if (i < exercises.length - 1)
              const Divider(
                color: Color(0xFFF0F1F3),
                height: 14,
              ),
          ],
        ],
      ),
    );
  }

  Widget _buildExerciseTile(
      BuildContext context,
      _Exercise exercise,
      int index,
      ) {
    return InkWell(
      onTap: () => _showExerciseDetails(
        context,
        exercise,
      ),
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFFFFF0E8),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                exercise.icon,
                color: orange,
                size: 23,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    exercise.title,
                    style: const TextStyle(
                      color: dark,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    exercise.duration,
                    style: const TextStyle(
                      color: muted,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              index.toString().padLeft(2, '0'),
              style: const TextStyle(
                color: muted,
                fontSize: 11,
              ),
            ),
            const SizedBox(width: 6),
            const Icon(
              Icons.chevron_right,
              color: muted,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  void _showExerciseDetails(
      BuildContext context,
      _Exercise exercise,
      ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Container(
                  width: 55,
                  height: 55,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF0E8),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(
                    exercise.icon,
                    color: orange,
                    size: 28,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  exercise.title,
                  style: const TextStyle(
                    color: dark,
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  exercise.duration,
                  style: const TextStyle(
                    color: orange,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  exercise.description,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 14,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStartButton() {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        20, 12, 20, 18,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: Color(0xFFF0F1F3),
          ),
        ),
      ),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton.icon(
          onPressed: onStartWorkout,
          icon: const Icon(
            Icons.play_arrow_rounded,
            size: 23,
          ),
          label: const Text(
            'Start workout',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: orange,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
        ),
      ),
    );
  }
}

class _WorkoutStat extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _WorkoutStat({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(
          icon,
          color: FullBodyStrengthDetailScreen.orange,
          size: 22,
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: FullBodyStrengthDetailScreen.dark,
            fontSize: 13,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: const TextStyle(
            color: FullBodyStrengthDetailScreen.muted,
            fontSize: 9,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}

class _Exercise {
  final String title;
  final String duration;
  final IconData icon;
  final String description;

  const _Exercise({
    required this.title,
    required this.duration,
    required this.icon,
    required this.description,
  });
}
