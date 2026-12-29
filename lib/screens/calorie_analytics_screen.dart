import 'package:flutter/material.dart';

class CalorieAnalyticsScreen extends StatelessWidget {
  final VoidCallback onBack;

  const CalorieAnalyticsScreen({
    super.key,
    required this.onBack,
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
          const SizedBox(height: 3),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              color: muted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _bar(double height, String day, bool active) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            width: 24,
            height: height,
            decoration: BoxDecoration(
              color: active
                  ? orange
                  : const Color(0xFFF0F1F3),
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            day,
            style: const TextStyle(
              fontSize: 10,
              color: muted,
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
                        'LAST 7 DAYS',
                        style: TextStyle(
                          fontSize: 10,
                          letterSpacing: 1.6,
                          color: muted,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Calorie analytics',
                        style: TextStyle(
                          fontSize: 21,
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
                    size: 22,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              height: 195,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFFFF4EF),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFFFFE9DF),
                ),
              ),
              child: Stack(
                children: [
                  const Positioned(
                    top: 18,
                    left: 18,
                    child: Icon(
                      Icons.local_fire_department_outlined,
                      color: orange,
                      size: 23,
                    ),
                  ),
                  const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '1,110',
                          style: TextStyle(
                            fontSize: 38,
                            fontWeight: FontWeight.w800,
                            color: dark,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'kcal daily average',
                          style: TextStyle(
                            fontSize: 12,
                            color: muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                _stat('1,110', 'Consumed'),
                Container(
                  height: 37,
                  width: 1,
                  color: const Color(0xFFE4E7EC),
                ),
                _stat('310', 'Burned'),
                Container(
                  height: 37,
                  width: 1,
                  color: const Color(0xFFE4E7EC),
                ),
                _stat('2,000', 'Goal'),
              ],
            ),
            const SizedBox(height: 28),
            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Your trend',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: dark,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    '7 days',
                    style: TextStyle(
                      fontSize: 11,
                      color: orange,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              height: 165,
              padding: const EdgeInsets.fromLTRB(
                12,
                20,
                12,
                14,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _bar(69, 'M', false),
                  _bar(86, 'T', false),
                  _bar(54, 'W', false),
                  _bar(102, 'T', false),
                  _bar(92, 'F', false),
                  _bar(105, 'S', true),
                  _bar(82, 'S', false),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Details',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 15,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    width: 35,
                    height: 35,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF1EA),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: const Icon(
                      Icons.local_fire_department_outlined,
                      color: orange,
                      size: 19,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Goal range',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: dark,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          '1,800–2,000',
                          style: TextStyle(
                            fontSize: 11,
                            color: muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Text(
                    '5 days met',
                    style: TextStyle(
                      fontSize: 10,
                      color: muted,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: dark,
                    size: 20,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
