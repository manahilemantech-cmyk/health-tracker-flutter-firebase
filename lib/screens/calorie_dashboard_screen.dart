
import 'package:flutter/material.dart';

class CalorieDashboardScreen extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback? onOpenAnalytics;
  final VoidCallback? onAddFood;
  final VoidCallback? onOpenFoodDiary;

  const CalorieDashboardScreen({
    super.key,
    required this.onBack,
    this.onOpenAnalytics,
    this.onAddFood,
    this.onOpenFoodDiary,
  });

  static const Color orange = Color(0xFFFF6538);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7B8798);
  static const Color background = Color(0xFFF5F6F8);

  Widget _stat(String value, String label) {
    return Expanded(
      child: Column(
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
              color: muted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _meal(
      String name,
      String description,
      String calories,
      ) {
    return InkWell(
      onTap: onOpenFoodDiary,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 14,
        ),
        color: Colors.white,
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFFFFF1EA),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.local_fire_department_outlined,
                color: orange,
                size: 19,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: dark,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 11,
                      color: muted,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              calories,
              style: const TextStyle(
                fontSize: 11,
                color: muted,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.chevron_right_rounded,
              size: 19,
              color: dark,
            ),
          ],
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
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        "TODAY'S ENERGY",
                        style: TextStyle(
                          fontSize: 10,
                          letterSpacing: 1.8,
                          color: muted,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Calories',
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
                    size: 23,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            InkWell(
              onTap: onOpenAnalytics,
              borderRadius: BorderRadius.circular(22),
              child: Container(
                height: 205,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF4EF),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const Positioned(
                      left: 19,
                      top: 19,
                      child: Icon(
                        Icons.local_fire_department_outlined,
                        color: orange,
                        size: 23,
                      ),
                    ),
                    const SizedBox(
                      width: 156,
                      height: 156,
                      child: CircularProgressIndicator(
                        value: 0.555,
                        strokeWidth: 11,
                        backgroundColor:
                        Color(0xFFE9EDF1),
                        valueColor:
                        AlwaysStoppedAnimation<Color>(
                          orange,
                        ),
                      ),
                    ),
                    const Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '890',
                          style: TextStyle(
                            fontSize: 31,
                            fontWeight: FontWeight.w800,
                            color: dark,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'kcal remaining',
                          style: TextStyle(
                            fontSize: 11,
                            color: muted,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                _stat('1,110', 'Consumed'),
                Container(
                  height: 38,
                  width: 1,
                  color: const Color(0xFFE4E7EC),
                ),
                _stat('310', 'Burned'),
                Container(
                  height: 38,
                  width: 1,
                  color: const Color(0xFFE4E7EC),
                ),
                _stat('2,000', 'Goal'),
              ],
            ),
            const SizedBox(height: 29),
            const Text(
              "Today's meals",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
            const SizedBox(height: 13),
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Column(
                children: [
                  _meal(
                    'Breakfast',
                    'Oats with berries',
                    '380 kcal',
                  ),
                  const Divider(
                    height: 1,
                    indent: 62,
                    color: Color(0xFFF0F1F3),
                  ),
                  _meal(
                    'Lunch',
                    'Chicken rice bowl',
                    '520 kcal',
                  ),
                  const Divider(
                    height: 1,
                    indent: 62,
                    color: Color(0xFFF0F1F3),
                  ),
                  _meal(
                    'Snack',
                    'Apple & almonds',
                    '210 kcal',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 21),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: onAddFood,
                icon: const Icon(Icons.add_rounded),
                label: const Text(
                  'Add food',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: orange,
                  foregroundColor: Colors.white,
                  elevation: 3,
                  shadowColor:
                  orange.withValues(alpha: 0.25),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(14),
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
