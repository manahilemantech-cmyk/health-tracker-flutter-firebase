
import 'dart:async';
import 'package:flutter/material.dart';

class ActiveWorkoutScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onCompleteWorkout;
  final String workoutName;

  const ActiveWorkoutScreen({
    super.key,
    required this.onBack,
    required this.onCompleteWorkout,
    this.workoutName = 'Full Body Strength',
  });

  @override
  State<ActiveWorkoutScreen> createState() => _ActiveWorkoutScreenState();
}

class _ActiveWorkoutScreenState extends State<ActiveWorkoutScreen> {
  static const orange = Color(0xFFFF663B);
  static const dark = Color(0xFF263344);
  static const muted = Color(0xFF7C8796);
  static const background = Color(0xFFFFF1E9);

  static const imageBase =
      'https://raw.githubusercontent.com/yuhonas/free-exercise-db/main/exercises/';

  late final List<_Exercise> exercises;

  int currentIndex = 0;
  int remainingSeconds = 0;
  bool isPlaying = true;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    exercises = _createExercises(widget.workoutName);
    remainingSeconds = exercises.first.duration;
    _startTimer();
  }

  List<_Exercise> _createExercises(String name) {
    if (name == 'Outdoor Walking') {
      return const [
        _Exercise(
          'Gentle warm-up',
          '5 MIN',
          300,
          'https://images.unsplash.com/photo-1476480862126-209bfaa8edc8?w=900&fit=crop',
          'Walk slowly and relax your shoulders.',
        ),
        _Exercise(
          'Comfortable walking',
          '10 MIN',
          600,
          'https://images.unsplash.com/photo-1476480862126-209bfaa8edc8?w=900&fit=crop',
          'Walk at a comfortable, steady pace.',
        ),
        _Exercise(
          'Brisk walking',
          '10 MIN',
          600,
          'https://images.unsplash.com/photo-1476480862126-209bfaa8edc8?w=900&fit=crop',
          'Increase your pace while maintaining good posture.',
        ),
        _Exercise(
          'Cool-down walk',
          '5 MIN',
          300,
          'https://images.unsplash.com/photo-1476480862126-209bfaa8edc8?w=900&fit=crop',
          'Slow your pace gradually and breathe normally.',
        ),
      ];
    }

    if (name == 'Morning Mobility') {
      return const [
        _Exercise(
          'Neck rotations',
          '2 MIN',
          120,
          '',
          'Gently turn your head left and right. Avoid forcing your neck.',
        ),
        _Exercise(
          'Shoulder rolls',
          '3 MIN',
          180,
          '',
          'Lift your shoulders and roll them slowly backward and forward.',
        ),
        _Exercise(
          'Standing side stretch',
          '3 MIN',
          180,
          '',
          'Raise one arm overhead and gently lean to the opposite side.',
        ),
        _Exercise(
          'Hip circles',
          '3 MIN',
          180,
          '',
          'Stand with your feet apart and move your hips in slow circles.',
        ),
        _Exercise(
          'Cat-cow stretch',
          '4 MIN',
          240,
          '',
          'On hands and knees, alternate between rounding and gently arching your back.',
        ),
        _Exercise(
          'Deep breathing',
          '3 MIN',
          180,
          '',
          'Inhale slowly through your nose, then exhale gently.',
        ),
      ];
    }

    return const [
      _Exercise(
        'Warm-up flow',
        '3 MIN',
        180,
        '',
        'Prepare your body with gentle marching and arm movements.',
      ),
      _Exercise(
        'Bodyweight squats',
        '12 REPS · 3 SETS',
        180,
        '${imageBase}Chair_Squat/0.jpg',
        'Stand with feet shoulder-width apart. Bend your knees, lower your hips, and stand up.',
      ),
      _Exercise(
        'Standing reach',
        '10 REPS · 2 SETS',
        180,
        '',
        'Stand tall and reach both arms overhead before lowering them.',
      ),
      _Exercise(
        'Glute bridge',
        '12 REPS · 3 SETS',
        240,
        '',
        'Lie on your back with knees bent. Lift your hips, then lower slowly.',
      ),
      _Exercise(
        'Wall push-ups',
        '10 REPS · 3 SETS',
        240,
        '',
        'Place both hands against a wall. Bend your elbows and push back.',
      ),
      _Exercise(
        'Reverse lunges',
        '10 REPS · 2 SETS',
        240,
        '',
        'Step one foot backward, lower into a lunge, and return to standing.',
      ),
      _Exercise(
        'Standing plank',
        '30 SEC · 2 SETS',
        120,
        '',
        'Support yourself against a stable wall and keep your body straight.',
      ),
      _Exercise(
        'Cool-down stretch',
        '3 MIN',
        180,
        '',
        'Stretch gently and allow your breathing to return to normal.',
      ),
    ];
  }

  void _startTimer() {
    timer?.cancel();

    if (!isPlaying || remainingSeconds <= 0) return;

    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;

      if (remainingSeconds > 1) {
        setState(() => remainingSeconds--);
      } else if (currentIndex < exercises.length - 1) {
        _nextExercise();
      } else {
        timer?.cancel();
        setState(() {
          remainingSeconds = 0;
          isPlaying = false;
        });
      }
    });
  }

  void _toggleTimer() {
    setState(() {
      if (remainingSeconds == 0) {
        remainingSeconds = exercises[currentIndex].duration;
      }
      isPlaying = !isPlaying;
    });

    if (isPlaying) {
      _startTimer();
    } else {
      timer?.cancel();
    }
  }

  void _nextExercise() {
    if (currentIndex == exercises.length - 1) {
      _completeWorkout();
      return;
    }

    setState(() {
      currentIndex++;
      remainingSeconds = exercises[currentIndex].duration;
    });

    _startTimer();
  }

  void _previousExercise() {
    if (currentIndex == 0) return;

    setState(() {
      currentIndex--;
      remainingSeconds = exercises[currentIndex].duration;
    });

    _startTimer();
  }

  void _completeWorkout() {
    timer?.cancel();
    widget.onCompleteWorkout();
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final remainder = seconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${remainder.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final exercise = exercises[currentIndex];

    final progress =
    (1 - remainingSeconds / exercise.duration).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
              child: Row(
                children: [
                  Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      onTap: widget.onBack,
                      borderRadius: BorderRadius.circular(12),
                      child: const SizedBox(
                        height: 44,
                        width: 44,
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          size: 18,
                          color: dark,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        const Text(
                          'ACTIVE WORKOUT',
                          style: TextStyle(
                            color: orange,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.3,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'EXERCISE ${currentIndex + 1} OF ${exercises.length}',
                          style: const TextStyle(
                            color: dark,
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 44),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 10,
              ),
              child: Row(
                children: List.generate(
                  exercises.length,
                      (index) => Expanded(
                    child: Container(
                      height: 5,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                        color: index <= currentIndex
                            ? orange
                            : const Color(0xFFFFD5C4),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 16,
                  ),
                  child: Column(
                    children: [
                      _exerciseImage(exercise),
                      const SizedBox(height: 24),
                      Text(
                        widget.workoutName.toUpperCase(),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: orange,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.3,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        exercise.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: dark,
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        exercise.subtitle,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: muted,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          exercise.instructions,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: dark,
                            fontSize: 13,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 18),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'TIME REMAINING',
                    style: TextStyle(
                      color: muted,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _formatTime(remainingSeconds),
                    style: const TextStyle(
                      color: dark,
                      fontSize: 46,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 7,
                      backgroundColor: const Color(0xFFFFE9DF),
                      valueColor:
                      const AlwaysStoppedAnimation<Color>(orange),
                    ),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _controlButton(
                        Icons.skip_previous_rounded,
                        _previousExercise,
                        false,
                      ),
                      const SizedBox(width: 22),
                      _controlButton(
                        isPlaying
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        _toggleTimer,
                        true,
                      ),
                      const SizedBox(width: 22),
                      _controlButton(
                        Icons.skip_next_rounded,
                        _nextExercise,
                        false,
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: _completeWorkout,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: orange,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: const Text(
                        'Complete workout',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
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

  Widget _exerciseImage(_Exercise exercise) {
    return Container(
      width: 260,
      height: 260,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE2D3),
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFFFFD1BB),
          width: 2,
        ),
      ),
      child: ClipOval(
        child: exercise.imageUrl.isEmpty
            ? _imageFallback(exercise)
            : Image.network(
          exercise.imageUrl,
          key: ValueKey(exercise.imageUrl),
          width: 244,
          height: 244,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;

            return const Center(
              child: CircularProgressIndicator(
                color: orange,
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return _imageFallback(exercise);
          },
        ),
      ),
    );
  }

  Widget _imageFallback(_Exercise exercise) {
    return Container(
      color: const Color(0xFFFFE9DD),
      padding: const EdgeInsets.all(22),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.accessibility_new_rounded,
            size: 48,
            color: orange,
          ),
          const SizedBox(height: 12),
          Text(
            exercise.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: dark,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Follow the movement instructions below',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: muted,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _controlButton(
      IconData icon,
      VoidCallback onPressed,
      bool primary,
      ) {
    return Material(
      color: primary ? orange : const Color(0xFFFFF0E8),
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: primary ? 72 : 56,
          height: primary ? 72 : 56,
          child: Icon(
            icon,
            color: primary ? Colors.white : orange,
            size: primary ? 36 : 28,
          ),
        ),
      ),
    );
  }
}

class _Exercise {
  final String title;
  final String subtitle;
  final int duration;
  final String imageUrl;
  final String instructions;

  const _Exercise(
      this.title,
      this.subtitle,
      this.duration,
      this.imageUrl,
      this.instructions,
      );
}
