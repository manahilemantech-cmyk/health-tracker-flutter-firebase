
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/water_data.dart';

class HydrationTrackerScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onOpenHistory;

  const HydrationTrackerScreen({
    super.key,
    required this.onBack,
    required this.onOpenHistory,
  });

  @override
  State<HydrationTrackerScreen> createState() =>
      _HydrationTrackerScreenState();
}

class _HydrationTrackerScreenState
    extends State<HydrationTrackerScreen> {
  static const Color orange = Color(0xFFFF693B);
  static const Color dark = Color(0xFF222B3B);
  static const Color grey = Color(0xFF8B919B);
  static const Color background = Color(0xFFF7F8FA);
  static const Color peach = Color(0xFFFFF4EE);

  final TextEditingController _waterController =
  TextEditingController();

  final FocusNode _waterFocusNode = FocusNode();

  bool _showCustomInput = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    WaterData.waterMl.addListener(_refresh);
    WaterData.glasses.addListener(_refresh);
  }

  void _refresh() {
    if (!mounted) return;
    setState(() {});
  }

  @override
  void dispose() {
    WaterData.waterMl.removeListener(_refresh);
    WaterData.glasses.removeListener(_refresh);
    _waterController.dispose();
    _waterFocusNode.dispose();
    super.dispose();
  }

  void _addWater(int amount) {
    if (amount <= 0) return;

    FocusManager.instance.primaryFocus?.unfocus();

    WaterData.addWater(amount);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added $amount ml of water'),
        backgroundColor: orange,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _openCustomInput() {
    setState(() {
      _showCustomInput = true;
      _errorText = null;
    });
  }

  void _closeCustomInput() {
    FocusManager.instance.primaryFocus?.unfocus();

    setState(() {
      _showCustomInput = false;
      _errorText = null;
      _waterController.clear();
    });
  }

  void _submitCustomWater() {
    final amount = int.tryParse(
      _waterController.text.trim(),
    );

    if (amount == null || amount < 1 || amount > 10000) {
      setState(() {
        _errorText = 'Enter an amount between 1 and 10000 ml';
      });
      return;
    }

    FocusManager.instance.primaryFocus?.unfocus();

    setState(() {
      _showCustomInput = false;
      _errorText = null;
    });

    _waterController.clear();
    _addWater(amount);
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
                  "TODAY'S WATER",
                  style: TextStyle(
                    fontSize: 10,
                    letterSpacing: 2,
                    color: grey,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Hydration',
                  style: TextStyle(
                    fontSize: 22,
                    color: dark,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: widget.onOpenHistory,
            borderRadius: BorderRadius.circular(13),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Icon(
                Icons.history_rounded,
                color: dark,
                size: 23,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _progressCard() {
    return Container(
      width: double.infinity,
      height: 215,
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
          Center(
            child: SizedBox(
              width: 174,
              height: 174,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 174,
                    height: 174,
                    child: CircularProgressIndicator(
                      value: WaterData.progress,
                      strokeWidth: 13,
                      strokeCap: StrokeCap.butt,
                      backgroundColor:
                      const Color(0xFFE8EBEF),
                      valueColor:
                      const AlwaysStoppedAnimation<Color>(
                        orange,
                      ),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        WaterData.formattedWater,
                        style: const TextStyle(
                          fontSize: 29,
                          fontWeight: FontWeight.w800,
                          color: dark,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'of ${(WaterData.dailyGoalMl / 1000).toStringAsFixed(1)} L',
                        style: const TextStyle(
                          fontSize: 12,
                          color: grey,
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
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              color: dark,
              fontWeight: FontWeight.w800,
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
            height: 32,
            width: 1,
            color: const Color(0xFFE7E9ED),
          ),
          _statItem(
            '${WaterData.glasses.value}',
            'Glasses',
          ),
          Container(
            height: 32,
            width: 1,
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

  Widget _waterOption(int amount, String subtitle) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        onTap: () => _addWater(amount),
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 13,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: const Color(0xFFF0F0F2),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 39,
                height: 39,
                decoration: BoxDecoration(
                  color: peach,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(
                  Icons.add_rounded,
                  color: orange,
                  size: 23,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '+ $amount ml',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: dark,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 11,
                        color: grey,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                size: 21,
                color: dark,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _customInput() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFFFD9C9),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Enter water amount',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: dark,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _waterController,
            focusNode: _waterFocusNode,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
            decoration: InputDecoration(
              labelText: 'Water amount',
              hintText: 'e.g. 300',
              suffixText: 'ml',
              errorText: _errorText,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: orange,
                  width: 2,
                ),
              ),
            ),
            onChanged: (_) {
              if (_errorText != null) {
                setState(() {
                  _errorText = null;
                });
              }
            },
            onSubmitted: (_) => _submitCustomWater(),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _closeCustomInput,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: dark,
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                    ),
                  ),
                  child: const Text('Cancel'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: _submitCustomWater,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                    ),
                  ),
                  child: const Text('Add water'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _quickAddSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick add',
          style: TextStyle(
            fontSize: 17,
            color: dark,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 13),
        _waterOption(250, 'Small glass'),
        const SizedBox(height: 9),
        _waterOption(500, 'Bottle'),
        const SizedBox(height: 9),
        _waterOption(750, 'Large bottle'),
        const SizedBox(height: 17),
        if (_showCustomInput)
          _customInput()
        else
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: _openCustomInput,
              icon: const Icon(
                Icons.add_rounded,
                size: 21,
              ),
              label: const Text(
                'Log custom amount',
                style: TextStyle(
                  fontSize: 14,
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
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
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
            _progressCard(),
            _statistics(),
            const SizedBox(height: 5),
            _quickAddSection(),
          ],
        ),
      ),
    );
  }
}
