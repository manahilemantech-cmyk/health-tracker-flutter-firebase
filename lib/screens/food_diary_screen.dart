import 'package:flutter/material.dart';
import '../models/health_models.dart';
import '../services/firestore_service.dart';

class FoodDiaryScreen extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback? onSearchFood;
  final VoidCallback? onScanMeal;
  final VoidCallback? onEditMeals;

  const FoodDiaryScreen({
    super.key,
    required this.onBack,
    this.onSearchFood,
    this.onScanMeal,
    this.onEditMeals,
  });

  static const Color orange = Color(0xFFFF6538);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7B8798);
  static const Color background = Color(0xFFF5F6F8);
  static const int dailyCalorieGoal = 2000;

  IconData _iconForCategory(String category) {
    switch (category.toLowerCase()) {
      case 'breakfast':
        return Icons.breakfast_dining_outlined;
      case 'lunch':
        return Icons.rice_bowl_outlined;
      case 'dinner':
        return Icons.dinner_dining_outlined;
      default:
        return Icons.apple_outlined;
    }
  }

  Widget _macro(String name, String amount, Color color) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            name,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              amount,
              style: const TextStyle(fontSize: 10, color: muted),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _mealCard(BuildContext context, MealEntry meal) {
    return Dismissible(
      key: Key(meal.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.redAccent,
          borderRadius: BorderRadius.circular(17),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      onDismissed: (_) {
        FirestoreService.instance.deleteMeal(meal.id);
      },
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        child: InkWell(
          onTap: onEditMeals,
          borderRadius: BorderRadius.circular(17),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 13),
            child: Row(
              children: [
                Container(
                  width: 47,
                  height: 47,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF1EA),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(
                    _iconForCategory(meal.category),
                    color: orange,
                    size: 23,
                  ),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            meal.category.toUpperCase(),
                            style: const TextStyle(
                              color: muted,
                              fontSize: 9,
                              letterSpacing: 1.4,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          if (meal.source.startsWith('ai')) ...[
                            const SizedBox(width: 6),
                            const Icon(
                              Icons.auto_awesome_rounded,
                              size: 11,
                              color: orange,
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        meal.name,
                        style: const TextStyle(
                          color: dark,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${meal.calories} kcal • ${meal.servingSize}',
                        style: const TextStyle(color: muted, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.delete_outline_rounded,
                    color: muted,
                    size: 19,
                  ),
                  onPressed: () {
                    FirestoreService.instance.deleteMeal(meal.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${meal.name} removed'),
                        backgroundColor: orange,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: background,
      child: StreamBuilder<List<MealEntry>>(
        stream: FirestoreService.instance.streamMealsForDate(DateTime.now()),
        builder: (context, snapshot) {
          final meals = snapshot.data ?? const [];
          int totalCalories = 0;
          double totalProtein = 0;
          double totalCarbs = 0;
          double totalFat = 0;

          for (final m in meals) {
            totalCalories += m.calories;
            totalProtein += m.proteinG;
            totalCarbs += m.carbsG;
            totalFat += m.fatG;
          }

          final remaining = (dailyCalorieGoal - totalCalories).clamp(0, dailyCalorieGoal);
          final progress = (totalCalories / dailyCalorieGoal).clamp(0.0, 1.0);

          return SingleChildScrollView(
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
                        onTap: onBack,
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
                            'TODAY',
                            style: TextStyle(
                              color: muted,
                              fontSize: 10,
                              letterSpacing: 1.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Food diary',
                            style: TextStyle(
                              color: dark,
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 19,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF4EF),
                    borderRadius: BorderRadius.circular(19),
                    border: Border.all(color: const Color(0xFFFFEAE1)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'CONSUMED',
                              style: TextStyle(
                                color: muted,
                                fontSize: 10,
                                letterSpacing: 1.4,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              '$totalCalories',
                              style: const TextStyle(
                                color: dark,
                                fontSize: 34,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              'of 2,000 kcal',
                              style: TextStyle(color: muted, fontSize: 11),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 98,
                        height: 98,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: 91,
                              height: 91,
                              child: CircularProgressIndicator(
                                value: progress,
                                strokeWidth: 8,
                                backgroundColor: const Color(0xFFE9EDF1),
                                valueColor:
                                    const AlwaysStoppedAnimation<Color>(orange),
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '$remaining',
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                    color: dark,
                                  ),
                                ),
                                const Text(
                                  'remaining',
                                  style: TextStyle(fontSize: 10, color: muted),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    _macro(
                      'P',
                      '${totalProtein.round()}g / 82g',
                      const Color(0xFFBA7893),
                    ),
                    Container(
                      width: 1,
                      height: 17,
                      color: const Color(0xFFE3E6EA),
                    ),
                    _macro(
                      'C',
                      '${totalCarbs.round()}g / 220g',
                      const Color(0xFFB88A69),
                    ),
                    Container(
                      width: 1,
                      height: 17,
                      color: const Color(0xFFE3E6EA),
                    ),
                    _macro('F', '${totalFat.round()}g / 65g', orange),
                  ],
                ),
                const SizedBox(height: 29),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Meals (${meals.length})',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: dark,
                      ),
                    ),
                    TextButton(
                      onPressed: onEditMeals,
                      child: const Text(
                        'Add manual',
                        style: TextStyle(
                          color: orange,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (meals.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: const Column(
                      children: [
                        Icon(
                          Icons.restaurant_menu_rounded,
                          color: muted,
                          size: 36,
                        ),
                        SizedBox(height: 10),
                        Text(
                          'No meals logged today yet',
                          style: TextStyle(
                            color: dark,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Tap "Scan meal" for AI nutrition analysis or add manually.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: muted, fontSize: 12),
                        ),
                      ],
                    ),
                  )
                else
                  ...meals.map(
                    (meal) => Padding(
                      padding: const EdgeInsets.only(bottom: 9),
                      child: _mealCard(context, meal),
                    ),
                  ),
                const SizedBox(height: 23),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: onSearchFood,
                        icon: const Icon(Icons.search_rounded, size: 19),
                        label: const Text('Add food'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: dark,
                          minimumSize: const Size(0, 51),
                          side: const BorderSide(color: Color(0xFFE1E4E8)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: onScanMeal,
                        icon: const Icon(Icons.camera_alt_outlined, size: 19),
                        label: const Text('Scan meal'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: orange,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(0, 51),
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
