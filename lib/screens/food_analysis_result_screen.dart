import 'dart:io';
import 'package:flutter/material.dart';
import '../models/health_models.dart';
import '../services/ai_service.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class FoodAnalysisResultScreen extends StatefulWidget {
  final String photoPath;
  final VoidCallback onBack;
  final VoidCallback onAddToDiary;

  const FoodAnalysisResultScreen({
    super.key,
    required this.photoPath,
    required this.onBack,
    required this.onAddToDiary,
  });

  @override
  State<FoodAnalysisResultScreen> createState() =>
      _FoodAnalysisResultScreenState();
}

class _FoodAnalysisResultScreenState
    extends State<FoodAnalysisResultScreen> {
  static const Color orange = Color(0xFFFF6538);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7B8798);
  static const Color background = Color(0xFFF5F6F8);

  String _selectedMeal = 'Lunch';
  bool _analyzing = true;
  bool _saving = false;
  String? _error;
  MealAnalysisResult? _result;

  final List<String> _meals = [
    'Breakfast',
    'Lunch',
    'Dinner',
    'Snack',
  ];

  @override
  void initState() {
    super.initState();
    _analyzePhoto();
  }

  Future<void> _analyzePhoto() async {
    setState(() {
      _analyzing = true;
      _error = null;
    });

    try {
      final result = await AiService.instance.analyzeMealPhoto(widget.photoPath);
      if (!mounted) return;
      setState(() {
        _result = result;
        _analyzing = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _analyzing = false;
      });
    }
  }

  Future<void> _showApiKeyDialog() async {
    final existing = await AiService.instance.getApiKey();
    if (!mounted) return;
    final controller = TextEditingController(text: existing);

    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('Gemini API Key'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Enter your Google AI Studio Gemini API key to enable meal photo scanning and AI insights.',
              style: TextStyle(fontSize: 12, color: muted),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              obscureText: true,
              decoration: const InputDecoration(
                hintText: 'AIza...',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: orange,
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              await AiService.instance.setRuntimeApiKey(controller.text);
              if (dialogContext.mounted) Navigator.pop(dialogContext, true);
            },
            child: const Text('Save & Retry'),
          ),
        ],
      ),
    );

    if (saved == true && mounted) {
      _analyzePhoto();
    }
  }

  Future<void> _saveToDiary() async {
    final result = _result;
    if (result == null || _saving) return;

    setState(() => _saving = true);
    try {
      final now = DateTime.now();
      if (AuthService.instance.isSignedIn) {
        await FirestoreService.instance.addMeal(
          MealEntry(
            id: '',
            name: result.foodName,
            category: _selectedMeal,
            servingSize: result.servingSize,
            calories: result.calories,
            proteinG: result.proteinG,
            carbsG: result.carbsG,
            fatG: result.fatG,
            fiberG: result.fiberG,
            sugarG: result.sugarG,
            source: 'ai_scan',
            dateKey: dateKeyFromDate(now),
            timestamp: now,
            healthNote: result.healthNote,
          ),
        );
      }
      if (!mounted) return;
      widget.onAddToDiary();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not save meal: $e'),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Widget _nutritionCard({
    required String title,
    required String amount,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 17, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 23),
            const SizedBox(height: 10),
            Text(
              amount,
              style: const TextStyle(
                color: dark,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              title,
              style: const TextStyle(color: muted, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String title, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Row(
        children: [
          Icon(icon, size: 20, color: orange),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: dark,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: muted,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _mealSelector() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFEDEFF2),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        children: _meals.map((meal) {
          final selected = _selectedMeal == meal;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedMeal = meal),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: selected ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  meal,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: selected ? dark : muted,
                    fontSize: 11,
                    fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final result = _result;

    return ColoredBox(
      color: background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Material(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    onTap: widget.onBack,
                    borderRadius: BorderRadius.circular(12),
                    child: const SizedBox(
                      width: 40,
                      height: 40,
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: dark,
                        size: 17,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'AI MEAL SCAN',
                        style: TextStyle(
                          color: muted,
                          fontSize: 10,
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Food analysis',
                        style: TextStyle(
                          color: dark,
                          fontSize: 21,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Configure AI Key',
                  onPressed: _showApiKeyDialog,
                  icon: const Icon(Icons.key_rounded, color: dark),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                height: 210,
                width: double.infinity,
                child: Image.file(
                  File(widget.photoPath),
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: const Color(0xFFFFEDE5),
                      child: const Icon(
                        Icons.restaurant_rounded,
                        color: orange,
                        size: 55,
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 18),
            if (_analyzing)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Column(
                  children: [
                    CircularProgressIndicator(color: orange),
                    SizedBox(height: 16),
                    Text(
                      'Analyzing meal with Gemini AI...',
                      style: TextStyle(
                        color: dark,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Estimating calories, protein, carbs, and fats',
                      style: TextStyle(color: muted, fontSize: 12),
                    ),
                  ],
                ),
              )
            else if (_error != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF4EF),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFFFD6C7)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.auto_awesome_outlined, color: orange),
                        SizedBox(width: 8),
                        Text(
                          'AI analysis unavailable',
                          style: TextStyle(
                            color: dark,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _error!,
                      style: const TextStyle(color: muted, fontSize: 12, height: 1.4),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _showApiKeyDialog,
                            child: const Text('Add API Key'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _analyzePhoto,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: orange,
                              foregroundColor: Colors.white,
                            ),
                            child: const Text('Retry'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              )
            else if (result != null) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF4EF),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.auto_awesome_rounded, color: orange, size: 23),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            result.foodName,
                            style: const TextStyle(
                              color: dark,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            result.healthNote.isNotEmpty
                                ? result.healthNote
                                : 'Gemini AI estimate • ${result.confidence} confidence',
                            style: const TextStyle(color: muted, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 21),
              const Text(
                'Estimated calories',
                style: TextStyle(color: muted, fontSize: 12),
              ),
              const SizedBox(height: 5),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${result.calories}',
                    style: const TextStyle(
                      color: dark,
                      fontSize: 39,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 6, bottom: 9),
                    child: Text(
                      'kcal',
                      style: TextStyle(color: muted, fontSize: 14),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 17),
              Row(
                children: [
                  _nutritionCard(
                    title: 'Protein',
                    amount: '${result.proteinG.round()} g',
                    icon: Icons.fitness_center_rounded,
                    color: const Color(0xFFB87794),
                  ),
                  const SizedBox(width: 10),
                  _nutritionCard(
                    title: 'Carbs',
                    amount: '${result.carbsG.round()} g',
                    icon: Icons.grain_rounded,
                    color: const Color(0xFFC49A6C),
                  ),
                  const SizedBox(width: 10),
                  _nutritionCard(
                    title: 'Fat',
                    amount: '${result.fatG.round()} g',
                    icon: Icons.water_drop_outlined,
                    color: orange,
                  ),
                ],
              ),
              const SizedBox(height: 25),
              const Text(
                'Nutrition details',
                style: TextStyle(
                  color: dark,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(17),
                ),
                child: Column(
                  children: [
                    _detailRow(
                      'Serving size',
                      result.servingSize,
                      Icons.restaurant_outlined,
                    ),
                    const Divider(height: 1, color: Color(0xFFF0F1F3)),
                    _detailRow(
                      'Fiber',
                      '${result.fiberG.round()} g',
                      Icons.eco_outlined,
                    ),
                    const Divider(height: 1, color: Color(0xFFF0F1F3)),
                    _detailRow(
                      'Sugar',
                      '${result.sugarG.round()} g',
                      Icons.local_cafe_outlined,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Add to meal',
                style: TextStyle(
                  color: dark,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              _mealSelector(),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: _saving ? null : _saveToDiary,
                  icon: _saving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.add_rounded),
                  label: Text(
                    'Add to ${_selectedMeal.toLowerCase()}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orange,
                    foregroundColor: Colors.white,
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
