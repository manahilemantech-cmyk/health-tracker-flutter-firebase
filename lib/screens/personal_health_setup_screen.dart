
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/firestore_service.dart';
import '../services/health_data_sync.dart';
import 'main_navigation_screen.dart';

class PersonalHealthSetupScreen extends StatefulWidget {
  const PersonalHealthSetupScreen({super.key});

  @override
  State<PersonalHealthSetupScreen> createState() =>
      _PersonalHealthSetupScreenState();
}

class _PersonalHealthSetupScreenState
    extends State<PersonalHealthSetupScreen> {
  static const Color orange = Color(0xFFFF6938);
  static const Color darkText = Color(0xFF263344);
  static const Color secondaryText = Color(0xFF687587);
  static const Color border = Color(0xFFE4E8EE);

  final _formKey = GlobalKey<FormState>();

  final _ageController = TextEditingController(text: '22');
  final _heightController = TextEditingController(text: '165');
  final _weightController = TextEditingController(text: '62');

  String _activityLevel = 'Moderately active';

  final List<String> _goals = [
    'Stay active',
    'Eat mindfully',
    'Sleep better',
    'Build strength',
    'Manage weight',
  ];

  final Set<String> _selectedGoals = {
    'Stay active',
    'Eat mindfully',
    'Sleep better',
  };

  @override
  void dispose() {
    _ageController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  bool _isSaving = false;

  Future<void> _finishSetup() async {
    if (!_formKey.currentState!.validate() || _isSaving) return;

    setState(() => _isSaving = true);
    try {
      await FirestoreService.instance.saveOnboardingSetup(
        age: int.parse(_ageController.text.trim()),
        heightCm: double.parse(_heightController.text.trim()),
        weightKg: double.parse(_weightController.text.trim()),
        activityLevel: _activityLevel,
        focusGoals: _selectedGoals.toList(),
      );
      HealthDataSync.instance.startListening();

      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => const MainNavigationScreen(),
        ),
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not save profile: $e'),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Widget _buildLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.7,
        color: secondaryText,
      ),
    );
  }

  Widget _buildInput({
    required TextEditingController controller,
    required String hint,
    required String suffix,
    required int maxValue,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
      ],
      style: const TextStyle(
        fontSize: 13,
        color: darkText,
      ),
      validator: (value) {
        final number = int.tryParse(value ?? '');

        if (number == null || number <= 0 || number > maxValue) {
          return 'Invalid $hint';
        }

        return null;
      },
      decoration: InputDecoration(
        suffixText: suffix,
        suffixStyle: const TextStyle(
          fontSize: 11,
          color: secondaryText,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 15,
        ),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(
            color: orange,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 20,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Profile setup',
                      style: TextStyle(
                        fontSize: 11,
                        color: secondaryText,
                      ),
                    ),
                    Text(
                      '3 of 4',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: secondaryText,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: const LinearProgressIndicator(
                    value: 0.75,
                    minHeight: 4,
                    backgroundColor: Color(0xFFE0E3E8),
                    valueColor: AlwaysStoppedAnimation<Color>(orange),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'A little about you',
                  style: TextStyle(
                    fontSize: 29,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.8,
                    color: darkText,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'This helps personalize your goals. '
                      'You can update these details anytime.',
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.5,
                    color: secondaryText,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel('AGE'),
                          const SizedBox(height: 8),
                          _buildInput(
                            controller: _ageController,
                            hint: 'age',
                            suffix: 'yrs',
                            maxValue: 120,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel('HEIGHT'),
                          const SizedBox(height: 8),
                          _buildInput(
                            controller: _heightController,
                            hint: 'height',
                            suffix: 'cm',
                            maxValue: 250,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel('WEIGHT'),
                          const SizedBox(height: 8),
                          _buildInput(
                            controller: _weightController,
                            hint: 'weight',
                            suffix: 'kg',
                            maxValue: 500,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel('ACTIVITY LEVEL'),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<String>(
                            initialValue: _activityLevel,
                            isExpanded: true,
                            icon: const Icon(
                              Icons.chevron_right,
                              size: 18,
                              color: darkText,
                            ),
                            style: const TextStyle(
                              fontSize: 11,
                              color: darkText,
                            ),
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 15,
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(13),
                                borderSide: const BorderSide(color: border),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(13),
                                borderSide: const BorderSide(color: border),
                              ),
                            ),
                            items: const [
                              DropdownMenuItem(
                                value: 'Sedentary',
                                child: Text('Sedentary'),
                              ),
                              DropdownMenuItem(
                                value: 'Lightly active',
                                child: Text('Lightly active'),
                              ),
                              DropdownMenuItem(
                                value: 'Moderately active',
                                child: Text('Moderately active'),
                              ),
                              DropdownMenuItem(
                                value: 'Very active',
                                child: Text('Very active'),
                              ),
                            ],
                            onChanged: (value) {
                              if (value != null) {
                                setState(() {
                                  _activityLevel = value;
                                });
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const Text(
                  'What matters most?',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: darkText,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _goals.map((goal) {
                    final selected = _selectedGoals.contains(goal);

                    return ChoiceChip(
                      label: Text(goal),
                      selected: selected,
                      showCheckmark: false,
                      labelStyle: TextStyle(
                        fontSize: 11,
                        fontWeight: selected
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: darkText,
                      ),
                      selectedColor: const Color(0xFFFFF1EB),
                      backgroundColor: Colors.white,
                      side: BorderSide(
                        color: selected ? orange : border,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      onSelected: (value) {
                        setState(() {
                          if (value) {
                            _selectedGoals.add(goal);
                          } else {
                            _selectedGoals.remove(goal);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: _isSaving ? null : _finishSetup,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: orange,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: _isSaving
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text(
                            'Finish setup',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
