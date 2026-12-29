
import 'package:flutter/material.dart';
import '../models/water_data.dart';

class HydrationHistoryScreen extends StatefulWidget {
  final VoidCallback onBack;

  const HydrationHistoryScreen({
    super.key,
    required this.onBack,
  });

  @override
  State<HydrationHistoryScreen> createState() =>
      _HydrationHistoryScreenState();
}

class _HydrationHistoryScreenState
    extends State<HydrationHistoryScreen> {
  static const Color orange = Color(0xFFFF693B);
  static const Color dark = Color(0xFF222B3B);
  static const Color grey = Color(0xFF8B919B);
  static const Color background = Color(0xFFF7F8FA);
  static const Color peach = Color(0xFFFFF4EE);

  final List<double> _weeklyValues = [
    0.54,
    0.67,
    0.45,
    0.80,
    0.73,
    0.88,
    0.63,
  ];

  final List<String> _days = [
    'M',
    'T',
    'W',
    'T',
    'F',
    'S',
    'S',
  ];

  int _selectedDay = 5;

  @override
  void initState() {
    super.initState();
    WaterData.waterMl.addListener(_refresh);
    WaterData.glasses.addListener(_refresh);
  }

  void _refresh() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    WaterData.waterMl.removeListener(_refresh);
    WaterData.glasses.removeListener(_refresh);
    super.dispose();
  }

  void _showDetail(String title, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$title: $message'),
        backgroundColor: orange,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          InkWell(
            onTap: widget.onBack,
            borderRadius: BorderRadius.circular(13),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Icon(
                Icons.chevron_left_rounded,
                color: dark,
                size: 25,
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'LAST 7 DAYS',
                  style: TextStyle(
                    fontSize: 10,
                    letterSpacing: 2,
                    color: grey,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Hydration history',
                  style: TextStyle(
                    fontSize: 22,
                    color: dark,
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
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.notifications_none_rounded,
              color: dark,
              size: 22,
            ),
          ),
        ],
      ),
    );
  }

  Widget _averageCard() {
    return Container(
      width: double.infinity,
      height: 183,
      decoration: BoxDecoration(
        color: peach,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFFFFE9DF),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 20,
            top: 18,
            child: Container(
              padding: const EdgeInsets.all(9),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.water_drop_outlined,
                color: orange,
                size: 19,
              ),
            ),
          ),
          const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '1.8 L',
                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.w800,
                    color: dark,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'daily average',
                  style: TextStyle(
                    fontSize: 12,
                    color: grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statItem(String value, String label) {
    return Expanded(
      child: Column(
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
          const SizedBox(height: 3),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              color: grey,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statistics() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 21),
      child: Row(
        children: [
          _statItem(
            '${WaterData.remainingMl} ml',
            'Remaining',
          ),
          Container(
            width: 1,
            height: 32,
            color: const Color(0xFFE7E9ED),
          ),
          _statItem(
            '${WaterData.glasses.value}',
            'Glasses',
          ),
          Container(
            width: 1,
            height: 32,
            color: const Color(0xFFE7E9ED),
          ),
          _statItem(
            '${WaterData.streakDays} days',
            'Streak',
          ),
        ],
      ),
    );
  }

  Widget _trendChart() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        15,
        18,
        15,
        12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFF0F0F2),
        ),
      ),
      child: SizedBox(
        height: 130,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: List.generate(_weeklyValues.length, (index) {
            final selected = _selectedDay == index;

            return Expanded(
              child: InkWell(
                onTap: () {
                  setState(() {
                    _selectedDay = index;
                  });
                },
                borderRadius: BorderRadius.circular(10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: FractionallySizedBox(
                          heightFactor: _weeklyValues[index],
                          child: Container(
                            width: 24,
                            decoration: BoxDecoration(
                              color: selected
                                  ? orange
                                  : const Color(0xFFF0F1F3),
                              borderRadius:
                              const BorderRadius.vertical(
                                top: Radius.circular(6),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _days[index],
                      style: TextStyle(
                        fontSize: 10,
                        color: selected ? orange : grey,
                        fontWeight: selected
                            ? FontWeight.w800
                            : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _detailRow({
    required String title,
    required String subtitle,
    required String trailing,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 13,
          ),
          child: Row(
            children: [
              Container(
                width: 37,
                height: 37,
                decoration: BoxDecoration(
                  color: peach,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(
                  Icons.water_drop_outlined,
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
                      title,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: dark,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 10,
                        color: grey,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                trailing,
                style: const TextStyle(
                  fontSize: 10,
                  color: grey,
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
      ),
    );
  }

  Widget _detailsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Details',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: dark,
          ),
        ),
        const SizedBox(height: 13),
        ClipRRect(
          borderRadius: BorderRadius.circular(17),
          child: Column(
            children: [
              _detailRow(
                title: 'Best streak',
                subtitle: '12 days',
                trailing: 'Personal best',
                onTap: () {
                  _showDetail(
                    'Best streak',
                    '12 consecutive days',
                  );
                },
              ),
              const Divider(
                height: 1,
                thickness: 1,
                indent: 60,
                color: Color(0xFFF0F0F2),
              ),
              _detailRow(
                title: 'May average',
                subtitle: '2.1 L',
                trailing: 'Keep going',
                onTap: () {
                  _showDetail(
                    'May average',
                    '2.1 liters per day',
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          20,
          5,
          20,
          25,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(),
            const SizedBox(height: 9),
            _averageCard(),
            _statistics(),
            const SizedBox(height: 7),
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
                const Text(
                  '7 days',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: orange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 13),
            _trendChart(),
            const SizedBox(height: 20),
            _detailsSection(),
          ],
        ),
      ),
    );
  }
}
