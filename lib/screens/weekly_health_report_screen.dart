
import 'package:flutter/material.dart';
import '../services/ai_service.dart';
import '../services/firestore_service.dart';

class WeeklyHealthReportScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onOpenSteps;
  final VoidCallback onOpenWater;
  final VoidCallback onOpenSleep;
  final VoidCallback onOpenNutrition;

  const WeeklyHealthReportScreen({
    super.key,
    required this.onBack,
    required this.onOpenSteps,
    required this.onOpenWater,
    required this.onOpenSleep,
    required this.onOpenNutrition,
  });

  @override
  State<WeeklyHealthReportScreen> createState() =>
      _WeeklyHealthReportScreenState();
}

class _WeeklyHealthReportScreenState
    extends State<WeeklyHealthReportScreen> {
  static const Color orange = Color(0xFFFF663B);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7B8798);
  static const Color background = Color(0xFFF6F7F9);
  static const Color peach = Color(0xFFFFF1EA);

  int selectedWeek = 0;
  bool _loadingAiSummary = false;
  String? _aiSummary;
  String? _aiError;

  Future<void> _generateAiSummary() async {
    if (_loadingAiSummary) return;
    setState(() {
      _loadingAiSummary = true;
      _aiError = null;
    });
    try {
      final data = await FirestoreService.instance.loadLast7DaysSummary();
      final text = await AiService.instance.generateWeeklySummary(data);
      await FirestoreService.instance
          .saveAiInsight(type: 'weekly_report', content: text, metadata: data)
          .catchError((_) {});
      if (!mounted) return;
      setState(() => _aiSummary = text);
    } catch (e) {
      if (!mounted) return;
      setState(() => _aiError = e.toString());
    } finally {
      if (mounted) setState(() => _loadingAiSummary = false);
    }
  }

  Widget _buildAiSummaryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: peach,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFFFDCCF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome_rounded, color: orange, size: 20),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'AI Weekly Insight',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: dark,
                  ),
                ),
              ),
              TextButton(
                onPressed: _loadingAiSummary ? null : _generateAiSummary,
                child: Text(
                  _aiSummary == null ? 'Generate' : 'Refresh',
                  style: const TextStyle(
                    color: orange,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          if (_loadingAiSummary)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Center(child: CircularProgressIndicator(color: orange)),
            )
          else if (_aiError != null)
            Text(
              _aiError!,
              style: const TextStyle(fontSize: 12, color: muted, height: 1.4),
            )
          else if (_aiSummary != null)
            Text(
              _aiSummary!,
              style: const TextStyle(fontSize: 13, color: dark, height: 1.5),
            )
          else
            const Text(
              'Tap "Generate" to analyze your real last 7 days of Firestore health logs with Gemini AI.',
              style: TextStyle(fontSize: 12, color: muted, height: 1.4),
            ),
        ],
      ),
    );
  }

  final List<List<double>> weeklyProgress = [
    [0.55, 0.68, 0.62, 0.80, 0.74, 0.91, 0.82],
    [0.48, 0.60, 0.72, 0.65, 0.79, 0.76, 0.85],
    [0.62, 0.58, 0.71, 0.81, 0.69, 0.77, 0.88],
  ];

  String get weekLabel {
    if (selectedWeek == 0) return 'This week';
    if (selectedWeek == 1) return 'Last week';
    return '2 weeks ago';
  }

  void changeWeek(int value) {
    setState(() {
      selectedWeek = value;
    });
  }

  Widget buildHeader() {
    return Row(
      children: [
        InkWell(
          onTap: widget.onBack,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: 42,
            height: 42,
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
                'YOUR PROGRESS',
                style: TextStyle(
                  fontSize: 10,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.w700,
                  color: muted,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'Weekly health report',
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
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.calendar_month_outlined,
            color: orange,
          ),
        ),
      ],
    );
  }

  Widget buildWeekSelector() {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: List.generate(3, (index) {
          final labels = [
            'This week',
            'Last week',
            '2 weeks ago',
          ];

          final isSelected = selectedWeek == index;

          return Expanded(
            child: InkWell(
              onTap: () => changeWeek(index),
              borderRadius: BorderRadius.circular(11),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? orange
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Text(
                  labels[index],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: isSelected
                        ? Colors.white
                        : muted,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget buildOverviewCard() {
    final scores = [82, 78, 80];
    final score = scores[selectedWeek];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: peach,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFFFE4D8),
        ),
      ),
      child: Column(
        children: [
          const Text(
            'YOUR WEEKLY WELLNESS',
            style: TextStyle(
              fontSize: 11,
              letterSpacing: 1.2,
              fontWeight: FontWeight.w700,
              color: orange,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: 155,
            height: 155,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 145,
                  height: 145,
                  child: CircularProgressIndicator(
                    value: score / 100,
                    strokeWidth: 11,
                    strokeCap: StrokeCap.round,
                    backgroundColor:
                    const Color(0xFFFFDCCB),
                    valueColor:
                    const AlwaysStoppedAnimation<Color>(
                      orange,
                    ),
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$score',
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w900,
                        color: dark,
                      ),
                    ),
                    const Text(
                      'out of 100',
                      style: TextStyle(
                        fontSize: 12,
                        color: muted,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 17),
          const Text(
            'Keep building healthy habits!',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: dark,
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'Small daily improvements can make a big difference over time.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              height: 1.5,
              color: muted,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w800,
        color: dark,
      ),
    );
  }

  Widget buildProgressChart() {
    final values = weeklyProgress[selectedWeek];

    final days = [
      'M', 'T', 'W', 'T', 'F', 'S', 'S'
    ];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(
          color: const Color(0xFFF0F1F3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Daily activity',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: dark,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            weekLabel,
            style: const TextStyle(
              fontSize: 11,
              color: muted,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 155,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(7, (index) {
                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: FractionallySizedBox(
                            heightFactor: values[index],
                            child: Container(
                              width: 21,
                              decoration: BoxDecoration(
                                color: index == 6
                                    ? orange
                                    : const Color(0xFFFFC6B0),
                                borderRadius:
                                BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        days[index],
                        style: const TextStyle(
                          fontSize: 11,
                          color: muted,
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

  Widget buildMetricCard({
    required IconData icon,
    required String title,
    required String value,
    required String subtitle,
    required double progress,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(17),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(
            color: const Color(0xFFF0F1F3),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: peach,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(
                    icon,
                    color: orange,
                    size: 19,
                  ),
                ),
                const Spacer(),
                const Icon(
                  Icons.arrow_outward_rounded,
                  color: orange,
                  size: 17,
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: muted,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 10,
                color: muted,
              ),
            ),
            const SizedBox(height: 13),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: progress.clamp(0.0, 1.0),
                minHeight: 6,
                backgroundColor:
                const Color(0xFFF0F1F3),
                valueColor:
                const AlwaysStoppedAnimation<Color>(
                  orange,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildHighlights() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: peach,
        borderRadius: BorderRadius.circular(17),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.auto_awesome_rounded,
            color: orange,
            size: 23,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Weekly highlight',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: dark,
                  ),
                ),
                SizedBox(height: 7),
                Text(
                  'You are making steady progress. Continue logging your activities and focus on consistency.',
                  style: TextStyle(
                    fontSize: 11,
                    height: 1.6,
                    color: muted,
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
    final stepValues = [
      '55,602',
      '51,340',
      '53,120',
    ];

    final waterValues = [
      '1.8 L',
      '1.6 L',
      '1.9 L',
    ];

    final sleepValues = [
      '7h 32m',
      '7h 10m',
      '7h 45m',
    ];

    final nutritionValues = [
      '5 goals',
      '4 goals',
      '6 goals',
    ];

    return ColoredBox(
      color: background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          20, 16, 20, 32,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildHeader(),
            const SizedBox(height: 23),
            buildWeekSelector(),
            const SizedBox(height: 19),
            buildOverviewCard(),
            const SizedBox(height: 26),
            buildSectionTitle('Weekly progress'),
            const SizedBox(height: 13),
            buildProgressChart(),
            const SizedBox(height: 25),
            buildSectionTitle('Your health summary'),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: buildMetricCard(
                    icon: Icons.directions_walk_rounded,
                    title: 'Movement',
                    value: stepValues[selectedWeek],
                    subtitle: 'Total steps',
                    progress: 0.79,
                    onTap: widget.onOpenSteps,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: buildMetricCard(
                    icon: Icons.water_drop_outlined,
                    title: 'Hydration',
                    value: waterValues[selectedWeek],
                    subtitle: 'Daily average',
                    progress: 0.72,
                    onTap: widget.onOpenWater,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: buildMetricCard(
                    icon: Icons.nightlight_outlined,
                    title: 'Sleep',
                    value: sleepValues[selectedWeek],
                    subtitle: 'Daily average',
                    progress: 0.86,
                    onTap: widget.onOpenSleep,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: buildMetricCard(
                    icon: Icons.restaurant_outlined,
                    title: 'Nutrition',
                    value: nutritionValues[selectedWeek],
                    subtitle: 'Goals achieved',
                    progress: 0.71,
                    onTap: widget.onOpenNutrition,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            buildSectionTitle('Your highlights'),
            const SizedBox(height: 13),
            buildHighlights(),
            const SizedBox(height: 18),
            _buildAiSummaryCard(),
            const SizedBox(height: 14),
            const Text(
              'AI insights are generated from your saved Firebase logs and are for general wellness only.',
              style: TextStyle(
                fontSize: 11,
                color: muted,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
