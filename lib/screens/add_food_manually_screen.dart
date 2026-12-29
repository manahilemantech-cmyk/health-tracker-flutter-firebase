
import 'package:flutter/material.dart';
import '../models/health_models.dart';
import '../services/ai_service.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class AddFoodManuallyScreen extends StatefulWidget {
  final VoidCallback onBack;

  const AddFoodManuallyScreen({
    super.key,
    required this.onBack,
  });

  @override
  State<AddFoodManuallyScreen> createState() =>
      _AddFoodManuallyScreenState();
}

class _AddFoodManuallyScreenState
    extends State<AddFoodManuallyScreen> {
  static const Color orange = Color(0xFFFF6538);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7B8798);
  static const Color background = Color(0xFFF5F6F8);

  final TextEditingController _searchController =
  TextEditingController();

  final TextEditingController _foodController =
  TextEditingController(
    text: 'Grilled chicken rice bowl',
  );

  final TextEditingController _servingController =
  TextEditingController(text: '1 bowl');

  final TextEditingController _caloriesController =
  TextEditingController(text: '510');

  final TextEditingController _proteinController =
  TextEditingController(text: '32');

  final TextEditingController _carbsController =
  TextEditingController(text: '56');

  final TextEditingController _fatController =
  TextEditingController(text: '16');

  final TextEditingController _fiberController =
  TextEditingController(text: '6');

  String _selectedMeal = 'Lunch';

  final List<String> _meals = [
    'Breakfast',
    'Lunch',
    'Dinner',
    'Snack',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    _foodController.dispose();
    _servingController.dispose();
    _caloriesController.dispose();
    _proteinController.dispose();
    _carbsController.dispose();
    _fatController.dispose();
    _fiberController.dispose();
    super.dispose();
  }

  Widget _field({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.3,
            color: muted,
          ),
        ),
        const SizedBox(height: 7),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          style: const TextStyle(
            color: dark,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 15,
            ),
            suffixIcon: const Icon(
              Icons.chevron_right_rounded,
              color: muted,
              size: 19,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(13),
              borderSide: const BorderSide(
                color: Color(0xFFE9EBEF),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(13),
              borderSide: const BorderSide(
                color: orange,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _mealSelector() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F1F3),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        children: _meals.map((meal) {
          final bool selected = _selectedMeal == meal;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedMeal = meal;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(
                  vertical: 11,
                ),
                decoration: BoxDecoration(
                  color: selected
                      ? Colors.white
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: selected
                      ? [
                    BoxShadow(
                      color: Colors.black.withValues(
                        alpha: 0.05,
                      ),
                      blurRadius: 7,
                      offset: const Offset(0, 2),
                    ),
                  ]
                      : [],
                ),
                child: Text(
                  meal,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: selected ? dark : muted,
                    fontSize: 11,
                    fontWeight: selected
                        ? FontWeight.w800
                        : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  bool _estimating = false;
  bool _saving = false;
  String _mealSource = 'manual';

  Future<void> _estimateWithAi() async {
    final query = _searchController.text.trim().isNotEmpty
        ? _searchController.text.trim()
        : _foodController.text.trim();
    if (query.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Type a meal name first (e.g., "2 eggs and brown toast")'),
        ),
      );
      return;
    }

    setState(() => _estimating = true);
    try {
      final result = await AiService.instance.estimateNutritionFromText(query);
      if (!mounted) return;
      setState(() {
        _foodController.text = result.foodName;
        _servingController.text = result.servingSize;
        _caloriesController.text = '${result.calories}';
        _proteinController.text = '${result.proteinG.round()}';
        _carbsController.text = '${result.carbsG.round()}';
        _fatController.text = '${result.fatG.round()}';
        _fiberController.text = '${result.fiberG.round()}';
        _mealSource = 'ai_text';
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.healthNote.isNotEmpty
                ? 'AI filled nutrition! ${result.healthNote}'
                : 'Nutrition estimated by Gemini AI!',
          ),
          backgroundColor: orange,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      if (mounted) setState(() => _estimating = false);
    }
  }

  Future<void> _addFood() async {
    if (_foodController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a food name'),
        ),
      );
      return;
    }
    if (_saving) return;

    setState(() => _saving = true);
    try {
      final now = DateTime.now();
      if (AuthService.instance.isSignedIn) {
        await FirestoreService.instance.addMeal(
          MealEntry(
            id: '',
            name: _foodController.text.trim(),
            category: _selectedMeal,
            servingSize: _servingController.text.trim().isEmpty
                ? '1 serving'
                : _servingController.text.trim(),
            calories: int.tryParse(_caloriesController.text.trim()) ?? 0,
            proteinG: double.tryParse(_proteinController.text.trim()) ?? 0,
            carbsG: double.tryParse(_carbsController.text.trim()) ?? 0,
            fatG: double.tryParse(_fatController.text.trim()) ?? 0,
            fiberG: double.tryParse(_fiberController.text.trim()) ?? 0,
            source: _mealSource,
            dateKey: dateKeyFromDate(now),
            timestamp: now,
          ),
        );
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Saved to ${_selectedMeal.toLowerCase()}!',
          ),
          backgroundColor: orange,
          duration: const Duration(seconds: 2),
        ),
      );
      widget.onBack();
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

  @override
  Widget build(BuildContext context) {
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
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        'MANUAL ENTRY',
                        style: TextStyle(
                          color: muted,
                          fontSize: 10,
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Add food',
                        style: TextStyle(
                          color: dark,
                          fontSize: 21,
                          fontWeight: FontWeight.w800,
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
                    size: 23,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Describe meal for AI estimate (e.g. 2 eggs & toast)',
                hintStyle: const TextStyle(
                  color: muted,
                  fontSize: 12,
                ),
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: muted,
                  size: 20,
                ),
                suffixIcon: TextButton.icon(
                  onPressed: _estimating ? null : _estimateWithAi,
                  icon: _estimating
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: orange,
                          ),
                        )
                      : const Icon(
                          Icons.auto_awesome_rounded,
                          size: 16,
                          color: orange,
                        ),
                  label: const Text(
                    'AI Fill',
                    style: TextStyle(
                      color: orange,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 15,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: Color(0xFFE9EBEF),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: orange,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 21),
            const Text(
              'Meal',
              style: TextStyle(
                color: dark,
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 10),
            _mealSelector(),
            const SizedBox(height: 20),
            _field(
              label: 'Food name',
              controller: _foodController,
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: _field(
                    label: 'Serving size',
                    controller: _servingController,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _field(
                    label: 'Calories',
                    controller: _caloriesController,
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: _field(
                    label: 'Protein',
                    controller: _proteinController,
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _field(
                    label: 'Carbohydrates',
                    controller: _carbsController,
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: _field(
                    label: 'Fat',
                    controller: _fatController,
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _field(
                    label: 'Fiber',
                    controller: _fiberController,
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _addFood,
                style: ElevatedButton.styleFrom(
                  backgroundColor: orange,
                  foregroundColor: Colors.white,
                  elevation: 3,
                  shadowColor: orange.withValues(alpha: 0.2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  'Add to ${_selectedMeal.toLowerCase()}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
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
