
import 'package:flutter/material.dart';

class NutritionAnalyticsScreen extends StatefulWidget {
  final VoidCallback onBack;

  const NutritionAnalyticsScreen({
    super.key,
    required this.onBack,
  });

  @override
  State<NutritionAnalyticsScreen> createState() =>
      _NutritionAnalyticsScreenState();
}

class _NutritionAnalyticsScreenState
    extends State<NutritionAnalyticsScreen> {
  static const Color orange = Color(0xFFFF6538);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7B8798);
  static const Color background = Color(0xFFF5F6F8);

  String _selectedPeriod = 'Week';

  final List<String> _days = [
    'M',
    'T',
    'W',
    'T',
    'F',
    'S',
    'S',
  ];

  final Map<String, List<double>> _chartData = {
    'Week': [1450, 1780, 1640, 2050, 1850, 1720, 1920],
    'Month': [1620, 1850, 1720, 1950, 1810, 2030, 1900],
    'Year': [1700, 1820, 1750, 1920, 1880, 1970, 1840],
  };

  List<double> get _calories => _chartData[_selectedPeriod]!;

  double get _averageCalories {
    final total = _calories.reduce((a, b) => a + b);
    return total / _calories.length;
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: dark,
        fontSize: 17,
        fontWeight: FontWeight.w800,
      ),
    );
  }

  Widget _periodSelector() {
    return Row(
      children: ['Week', 'Month', 'Year'].map((period) {
        final selected = _selectedPeriod == period;

        return Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                _selectedPeriod = period;
              });
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: selected ? orange : Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                period,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: selected ? Colors.white : muted,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _calorieChart() {
    final maxValue = _calories.reduce(
          (a, b) => a > b ? a : b,
    );

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Calories consumed',
            style: TextStyle(
              color: muted,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                _averageCalories.toStringAsFixed(0),
                style: const TextStyle(
                  color: dark,
                  fontSize: 29,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(left: 6, bottom: 5),
                child: Text(
                  'kcal avg.',
                  style: TextStyle(
                    color: muted,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          SizedBox(
            height: 175,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(_calories.length, (index) {
                final barHeight =
                    (_calories[index] / maxValue) * 135;

                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        height: barHeight,
                        width: 21,
                        decoration: BoxDecoration(
                          color: index == 3
                              ? orange
                              : const Color(0xFFFFD9CC),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _selectedPeriod == 'Week'
                            ? _days[index]
                            : '${index + 1}',
                        style: const TextStyle(
                          color: muted,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _macroRow({
    required String title,
    required String amount,
    required double progress,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: dark,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                amount,
                style: const TextStyle(
                  color: muted,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 9,
              backgroundColor: const Color(0xFFF0F1F3),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      ),
    );
  }

  Widget _macroCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Daily macro intake',
            style: TextStyle(
              color: dark,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 22),
          _macroRow(
            title: 'Protein',
            amount: '85 / 110 g',
            progress: 0.77,
            color: const Color(0xFFB87794),
          ),
          _macroRow(
            title: 'Carbohydrates',
            amount: '210 / 250 g',
            progress: 0.84,
            color: const Color(0xFFC49A6C),
          ),
          _macroRow(
            title: 'Fat',
            amount: '55 / 70 g',
            progress: 0.79,
            color: orange,
          ),
        ],
      ),
    );
  }

  Widget _insightCard({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: color,
              size: 22,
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
                    color: dark,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  description,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ],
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
                        'YOUR NUTRITION',
                        style: TextStyle(
                          color: muted,
                          fontSize: 10,
                          letterSpacing: 1.4,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Nutrition analytics',
                        style: TextStyle(
                          color: dark,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.more_horiz_rounded,
                  color: dark,
                ),
              ],
            ),
            const SizedBox(height: 24),
            _periodSelector(),
            const SizedBox(height: 24),
            _sectionTitle('Calorie overview'),
            const SizedBox(height: 12),
            _calorieChart(),
            const SizedBox(height: 25),
            _sectionTitle('Macronutrients'),
            const SizedBox(height: 12),
            _macroCard(),
            const SizedBox(height: 25),
            _sectionTitle('Nutrition insights'),
            const SizedBox(height: 12),
            _insightCard(
              icon: Icons.check_circle_outline_rounded,
              title: 'Balanced calorie intake',
              description:
              'Your average calorie intake is close to your daily target.',
              color: const Color(0xFF49A788),
            ),
            _insightCard(
              icon: Icons.fitness_center_rounded,
              title: 'Increase protein',
              description:
              'Try adding protein-rich foods to support your fitness goals.',
              color: orange,
            ),
            _insightCard(
              icon: Icons.local_fire_department_outlined,
              title: 'Keep your streak going',
              description:
              'Continue logging meals to build healthy nutrition habits.',
              color: const Color(0xFFB87794),
            ),
          ],
        ),
      ),
    );
  }
}
