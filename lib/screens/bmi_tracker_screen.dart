
import 'package:flutter/material.dart';

class BmiTrackerScreen extends StatefulWidget {
  final VoidCallback onBack;

  const BmiTrackerScreen({
    super.key,
    required this.onBack,
  });

  @override
  State<BmiTrackerScreen> createState() => _BmiTrackerScreenState();
}

class _BmiTrackerScreenState extends State<BmiTrackerScreen> {
  static const Color orange = Color(0xFFFF663B);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7C8796);
  static const Color background = Color(0xFFF6F7F9);

  double height = 165;
  double weight = 62;

  final List<double> bmiHistory = [
    23.4,
    23.1,
    23.3,
    22.9,
    23.0,
    22.7,
    22.8,
  ];

  double get bmi {
    final heightInMeters = height / 100;
    return weight / (heightInMeters * heightInMeters);
  }

  String get bmiCategory {
    if (bmi < 18.5) return 'Below standard range';
    if (bmi < 25) return 'Within standard range';
    if (bmi < 30) return 'Above standard range';
    return 'Well above standard range';
  }

  void _showEditMeasurements() {
    showDialog<Map<String, double>>(
      context: context,
      builder: (context) => _BmiEditDialog(
        initialHeight: height,
        initialWeight: weight,
      ),
    ).then((result) {
      if (!mounted || result == null) return;

      setState(() {
        height = result['height']!;
        weight = result['weight']!;
        bmiHistory.removeAt(0);
        bmiHistory.add(bmi);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Measurements updated successfully!'),
          backgroundColor: orange,
          behavior: SnackBarBehavior.floating,
        ),
      );
    });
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
                'BODY MEASUREMENTS',
                style: TextStyle(
                  fontSize: 10,
                  letterSpacing: 1.5,
                  color: muted,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'BMI',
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

  Widget _bmiCard() {
    return Container(
      width: double.infinity,
      height: 205,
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
            child: SizedBox(
              width: 155,
              height: 155,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 145,
                    height: 145,
                    child: CircularProgressIndicator(
                      value: (bmi / 35).clamp(0.0, 1.0),
                      strokeWidth: 11,
                      strokeCap: StrokeCap.round,
                      backgroundColor: const Color(0xFFE9EAEE),
                      valueColor:
                      const AlwaysStoppedAnimation<Color>(orange),
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        bmi.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          color: dark,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        bmiCategory,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 10,
                          color: muted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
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
              fontSize: 14,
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
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        children: [
          _statItem(
            '${height.toStringAsFixed(0)} cm',
            'Height',
          ),
          Container(
            height: 35,
            width: 1,
            color: const Color(0xFFE5E7EB),
          ),
          _statItem(
            '${weight.toStringAsFixed(1)} kg',
            'Weight',
          ),
          Container(
            height: 35,
            width: 1,
            color: const Color(0xFFE5E7EB),
          ),
          _statItem(
            '18.5–24.9',
            'Reference',
          ),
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
        painter: _BmiChartPainter(
          values: List<double>.from(bmiHistory),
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

  Widget _informationCard() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: orange,
            size: 19,
          ),
          SizedBox(width: 11),
          Expanded(
            child: Text(
              'BMI is a general measurement for tracking. '
                  'It does not describe your overall health.',
              style: TextStyle(
                color: muted,
                fontSize: 12,
                height: 1.5,
              ),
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
            _header(),
            const SizedBox(height: 22),
            _bmiCard(),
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
            const SizedBox(height: 22),
            _informationCard(),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _showEditMeasurements,
                icon: const Icon(Icons.edit_outlined),
                label: const Text(
                  'Update measurements',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: orange,
                  foregroundColor: Colors.white,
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

class _BmiEditDialog extends StatefulWidget {
  final double initialHeight;
  final double initialWeight;

  const _BmiEditDialog({
    required this.initialHeight,
    required this.initialWeight,
  });

  @override
  State<_BmiEditDialog> createState() => _BmiEditDialogState();
}

class _BmiEditDialogState extends State<_BmiEditDialog> {
  static const Color orange = Color(0xFFFF663B);

  late final TextEditingController heightController;
  late final TextEditingController weightController;

  String? errorMessage;

  @override
  void initState() {
    super.initState();

    heightController = TextEditingController(
      text: widget.initialHeight.toStringAsFixed(0),
    );

    weightController = TextEditingController(
      text: widget.initialWeight.toStringAsFixed(1),
    );
  }

  @override
  void dispose() {
    heightController.dispose();
    weightController.dispose();
    super.dispose();
  }

  void _save() {
    final newHeight = double.tryParse(
      heightController.text.trim(),
    );

    final newWeight = double.tryParse(
      weightController.text.trim(),
    );

    if (newHeight == null ||
        newWeight == null ||
        !newHeight.isFinite ||
        !newWeight.isFinite ||
        newHeight <= 0 ||
        newWeight <= 0) {
      setState(() {
        errorMessage = 'Please enter valid height and weight.';
      });
      return;
    }

    Navigator.of(context).pop({
      'height': newHeight,
      'weight': newWeight,
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      title: const Text(
        'Update measurements',
        style: TextStyle(
          fontWeight: FontWeight.w800,
          color: Color(0xFF263344),
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: heightController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Height',
                suffixText: 'cm',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: weightController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Weight',
                suffixText: 'kg',
                border: OutlineInputBorder(),
              ),
            ),
            if (errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(
                errorMessage!,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 12,
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _save,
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

class _BmiChartPainter extends CustomPainter {
  final List<double> values;

  _BmiChartPainter({
    required this.values,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;

    final minimum = values.reduce(
          (a, b) => a < b ? a : b,
    );

    final maximum = values.reduce(
          (a, b) => a > b ? a : b,
    );

    final range = (maximum - minimum).abs() < 0.1
        ? 1.0
        : maximum - minimum;

    final points = <Offset>[];

    for (int i = 0; i < values.length; i++) {
      final x = 12 + i * (size.width - 24) / (values.length - 1);
      final normalized = (values[i] - minimum) / range;
      final y = 95 - normalized * 65;

      points.add(Offset(x, y));
    }

    final path = Path()
      ..moveTo(points.first.dx, points.first.dy);

    for (int i = 1; i < points.length; i++) {
      final previous = points[i - 1];
      final current = points[i];

      final middleX = (previous.dx + current.dx) / 2;

      path.cubicTo(
        middleX,
        previous.dy,
        middleX,
        current.dy,
        current.dx,
        current.dy,
      );
    }

    canvas.drawPath(
      path,
      Paint()
        ..color = const Color(0xFFB77C87)
        ..strokeWidth = 2.3
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    final marker = points[points.length - 2];

    canvas.drawCircle(
      marker,
      4,
      Paint()..color = Colors.white,
    );

    canvas.drawCircle(
      marker,
      4,
      Paint()
        ..color = const Color(0xFFB77C87)
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _BmiChartPainter oldDelegate) {
    if (oldDelegate.values.length != values.length) return true;

    for (int i = 0; i < values.length; i++) {
      if (oldDelegate.values[i] != values[i]) return true;
    }

    return false;
  }
}
