
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class WeightTrackerScreen extends StatefulWidget {
  final VoidCallback onBack;

  const WeightTrackerScreen({
    super.key,
    required this.onBack,
  });

  @override
  State<WeightTrackerScreen> createState() =>
      _WeightTrackerScreenState();
}

class _WeightTrackerScreenState extends State<WeightTrackerScreen> {
  static const Color orange = Color(0xFFFF663B);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7C8796);
  static const Color background = Color(0xFFF6F7F9);

  double currentWeight = 62.0;
  double startingWeight = 65.4;
  double targetWeight = 58.0;

  final List<double> weightHistory = [
    65.4,
    64.8,
    64.2,
    63.9,
    63.1,
    62.5,
    62.0,
  ];

  void _showAddWeightDialog() {
    showDialog<double>(
      context: context,
      builder: (dialogContext) {
        return _WeightEntryDialog(
          initialWeight: currentWeight,
        );
      },
    ).then((value) {
      if (!mounted || value == null) return;

      setState(() {
        currentWeight = value;
        weightHistory.removeAt(0);
        weightHistory.add(value);
      });

      if (AuthService.instance.isSignedIn) {
        FirestoreService.instance
            .addWeightLog(weightKg: value)
            .catchError((_) {});
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Weight saved to Firebase!'),
          backgroundColor: orange,
          behavior: SnackBarBehavior.floating,
        ),
      );
    });
  }

  void _showDetails(String title, String message) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: dark,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  message,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 14,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(sheetContext),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: orange,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Done'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _header() {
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
              size: 18,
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
                  color: muted,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'Weight',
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
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.notifications_none_rounded,
            color: dark,
          ),
        ),
      ],
    );
  }

  Widget _weightCard() {
    return Container(
      height: 205,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFFFF4EE),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFFFFE8DB),
        ),
      ),
      child: Stack(
        children: [
          const Positioned(
            top: 20,
            left: 20,
            child: Icon(
              Icons.monitor_weight_outlined,
              color: orange,
              size: 23,
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${currentWeight.toStringAsFixed(1)} kg',
                  style: const TextStyle(
                    color: dark,
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'current weight',
                  style: TextStyle(
                    color: muted,
                    fontSize: 12,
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
        children: [
          Text(
            value,
            style: const TextStyle(
              color: dark,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(
              color: muted,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statistics() {
    final change = currentWeight - startingWeight;
    final changeText =
        '${change > 0 ? '+' : ''}${change.toStringAsFixed(1)} kg';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        children: [
          _statItem(
            '${startingWeight.toStringAsFixed(1)} kg',
            'Starting',
          ),
          Container(
            width: 1,
            height: 35,
            color: const Color(0xFFE5E7EB),
          ),
          _statItem(
            '${targetWeight.toStringAsFixed(0)} kg',
            'Target',
          ),
          Container(
            width: 1,
            height: 35,
            color: const Color(0xFFE5E7EB),
          ),
          _statItem(changeText, 'Change'),
        ],
      ),
    );
  }

  Widget _trendChart() {
    return Container(
      height: 165,
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 15, 12, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: CustomPaint(
        painter: _WeightChartPainter(
          values: List<double>.from(weightHistory),
        ),
        child: const Padding(
          padding: EdgeInsets.only(
            left: 3,
            right: 3,
            bottom: 2,
          ),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Mon',
                  style: TextStyle(fontSize: 10, color: muted),
                ),
                Text(
                  'Wed',
                  style: TextStyle(fontSize: 10, color: muted),
                ),
                Text(
                  'Fri',
                  style: TextStyle(fontSize: 10, color: muted),
                ),
                Text(
                  'Sun',
                  style: TextStyle(fontSize: 10, color: muted),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _detailRow({
    required IconData icon,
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
            horizontal: 13,
            vertical: 14,
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1EA),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(
                  icon,
                  color: orange,
                  size: 18,
                ),
              ),
              const SizedBox(width: 12),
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
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: muted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                trailing,
                style: const TextStyle(
                  color: muted,
                  fontSize: 10,
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.chevron_right_rounded,
                color: muted,
                size: 19,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _details() {
    final remaining = currentWeight - targetWeight;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Details',
          style: TextStyle(
            color: dark,
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 13),
        ClipRRect(
          borderRadius: BorderRadius.circular(17),
          child: Column(
            children: [
              _detailRow(
                icon: Icons.calendar_today_outlined,
                title: 'Last entry',
                subtitle: '${currentWeight.toStringAsFixed(1)} kg',
                trailing: 'Today',
                onTap: _showAddWeightDialog,
              ),
              const Divider(
                height: 1,
                color: Color(0xFFF0F1F3),
              ),
              _detailRow(
                icon: Icons.flag_outlined,
                title: 'Progress to goal',
                subtitle:
                '${remaining.abs().toStringAsFixed(1)} kg ${remaining >= 0 ? 'to go' : 'below target'}',
                trailing: 'View',
                onTap: () {
                  _showDetails(
                    'Progress to goal',
                    'Starting weight: ${startingWeight.toStringAsFixed(1)} kg\n'
                        'Current weight: ${currentWeight.toStringAsFixed(1)} kg\n'
                        'Target weight: ${targetWeight.toStringAsFixed(1)} kg',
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
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(),
            const SizedBox(height: 22),
            _weightCard(),
            _statistics(),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Your trend',
                  style: TextStyle(
                    color: dark,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Text(
                  '7 days',
                  style: TextStyle(
                    color: orange,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 13),
            _trendChart(),
            const SizedBox(height: 24),
            _details(),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _showAddWeightDialog,
                icon: const Icon(Icons.add_rounded),
                label: const Text(
                  'Update weight',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: orange,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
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

class _WeightEntryDialog extends StatefulWidget {
  final double initialWeight;

  const _WeightEntryDialog({
    required this.initialWeight,
  });

  @override
  State<_WeightEntryDialog> createState() =>
      _WeightEntryDialogState();
}

class _WeightEntryDialogState extends State<_WeightEntryDialog> {
  static const Color orange = Color(0xFFFF663B);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7C8796);

  late final TextEditingController _controller;

  String? errorMessage;

  @override
  void initState() {
    super.initState();

    _controller = TextEditingController(
      text: widget.initialWeight.toStringAsFixed(1),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _saveWeight() {
    final value = double.tryParse(
      _controller.text.trim(),
    );

    if (value == null || !value.isFinite || value <= 0) {
      setState(() {
        errorMessage = 'Please enter a valid weight.';
      });
      return;
    }

    Navigator.of(context).pop(value);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      title: const Text(
        'Update weight',
        style: TextStyle(
          color: dark,
          fontWeight: FontWeight.w800,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Enter your latest weight in kilograms.',
              style: TextStyle(
                color: muted,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              autofocus: false,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              onChanged: (_) {
                if (errorMessage != null) {
                  setState(() {
                    errorMessage = null;
                  });
                }
              },
              onSubmitted: (_) => _saveWeight(),
              decoration: InputDecoration(
                labelText: 'Weight',
                suffixText: 'kg',
                errorText: errorMessage,
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: orange),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text(
            'Cancel',
            style: TextStyle(color: muted),
          ),
        ),
        ElevatedButton(
          onPressed: _saveWeight,
          style: ElevatedButton.styleFrom(
            backgroundColor: orange,
            foregroundColor: Colors.white,
          ),
          child: const Text('Save'),
        ),
      ],
    );
  }
}

class _WeightChartPainter extends CustomPainter {
  final List<double> values;

  _WeightChartPainter({
    required this.values,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;

    final minValue = values.reduce(
          (a, b) => a < b ? a : b,
    );

    final maxValue = values.reduce(
          (a, b) => a > b ? a : b,
    );

    final range = (maxValue - minValue).abs() < 0.1
        ? 1.0
        : maxValue - minValue;

    final points = <Offset>[];

    for (int i = 0; i < values.length; i++) {
      final x =
          12 + i * (size.width - 24) / (values.length - 1);

      final normalized = (values[i] - minValue) / range;
      final y = 95 - normalized * 65;

      points.add(Offset(x, y));
    }

    final path = Path()
      ..moveTo(
        points.first.dx,
        points.first.dy,
      );

    for (int i = 1; i < points.length; i++) {
      final previous = points[i - 1];
      final current = points[i];

      final middleX =
          (previous.dx + current.dx) / 2;

      path.cubicTo(
        middleX,
        previous.dy,
        middleX,
        current.dy,
        current.dx,
        current.dy,
      );
    }

    final linePaint = Paint()
      ..color = const Color(0xFFB77C87)
      ..strokeWidth = 2.3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(path, linePaint);

    final pointPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = const Color(0xFFB77C87)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final marker = points[points.length - 2];

    canvas.drawCircle(marker, 4, pointPaint);
    canvas.drawCircle(marker, 4, borderPaint);
  }

  @override
  bool shouldRepaint(covariant _WeightChartPainter oldDelegate) {
    if (oldDelegate.values.length != values.length) {
      return true;
    }

    for (int i = 0; i < values.length; i++) {
      if (oldDelegate.values[i] != values[i]) {
        return true;
      }
    }

    return false;
  }
}
