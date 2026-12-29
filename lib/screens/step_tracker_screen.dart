
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/step_data.dart';

class StepTrackerScreen extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onOpenAnalytics;

  const StepTrackerScreen({
    super.key,
    required this.onBack,
    required this.onOpenAnalytics,
  });

  static const Color orange = Color(0xFFFF6538);
  static const Color dark = Color(0xFF263344);
  static const Color secondaryText = Color(0xFF7B8798);

  Future<void> _showAddStepsDialog(BuildContext context) async {
    final amount = await showDialog<int>(
      context: context,
      builder: (context) => const _AddStepsDialog(),
    );

    if (!context.mounted || amount == null) return;

    StepData.addSteps(amount);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${StepData.formatSteps(amount)} steps added successfully',
        ),
      ),
    );
  }

  Widget _trendBar(
      String day,
      double height, {
        bool selected = false,
      }) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            width: 22,
            height: height,
            decoration: BoxDecoration(
              color: selected
                  ? orange
                  : const Color(0xFFF0F1F3),
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            day,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statItem(String value, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w800,
            color: dark,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: secondaryText,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: StepData.steps,
      builder: (context, steps, child) {
        final progress = StepData.progress;
        final percentage = (steps / StepData.goal * 100).round();

        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: onBack,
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
                          'MONDAY, 12 MAY',
                          style: TextStyle(
                            fontSize: 10,
                            letterSpacing: 2,
                            color: secondaryText,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          "Today's steps",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: dark,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.notifications_none_rounded,
                    color: dark,
                    size: 24,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                height: 225,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF4EF),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const Positioned(
                      top: 20,
                      left: 20,
                      child: Icon(
                        Icons.directions_walk_rounded,
                        color: orange,
                        size: 22,
                      ),
                    ),
                    SizedBox(
                      width: 175,
                      height: 175,
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 11,
                        strokeCap: StrokeCap.round,
                        backgroundColor: const Color(0xFFECEEF0),
                        valueColor:
                        const AlwaysStoppedAnimation<Color>(orange),
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          StepData.formatSteps(steps),
                          style: const TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.w800,
                            color: dark,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'of ${StepData.formatSteps(StepData.goal)} steps',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '$percentage% completed',
                          style: const TextStyle(
                            fontSize: 11,
                            color: orange,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _statItem('5.8 km', 'Distance'),
                  _statItem('322 kcal', 'Burned'),
                  _statItem('64 min', 'Active'),
                ],
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Your trend',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: dark,
                    ),
                  ),
                  InkWell(
                    onTap: onOpenAnalytics,
                    borderRadius: BorderRadius.circular(8),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 7,
                      ),
                      child: Text(
                        '7 days',
                        style: TextStyle(
                          fontSize: 12,
                          color: orange,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                height: 165,
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _trendBar('M', 55),
                    _trendBar('T', 75),
                    _trendBar('W', 45),
                    _trendBar('T', 90),
                    _trendBar('F', 80),
                    _trendBar('S', 100, selected: true),
                    _trendBar('S', 70),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: () => _showAddStepsDialog(context),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Add steps'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AddStepsDialog extends StatefulWidget {
  const _AddStepsDialog();

  @override
  State<_AddStepsDialog> createState() => _AddStepsDialogState();
}

class _AddStepsDialogState extends State<_AddStepsDialog> {
  final TextEditingController _controller = TextEditingController();
  String? _error;

  void _save() {
    final value = int.tryParse(_controller.text.trim());

    if (value == null || value <= 0) {
      setState(() {
        _error = 'Enter a valid number of steps';
      });
      return;
    }

    Navigator.pop(context, value);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add steps'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
        ],
        onChanged: (_) {
          if (_error != null) {
            setState(() {
              _error = null;
            });
          }
        },
        onSubmitted: (_) => _save(),
        decoration: InputDecoration(
          hintText: 'Enter number of steps',
          errorText: _error,
          border: const OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _save,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF6538),
            foregroundColor: Colors.white,
          ),
          child: const Text('Add'),
        ),
      ],
    );
  }
}
