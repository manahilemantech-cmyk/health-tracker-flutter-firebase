
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class BodyTemperatureScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onOpenAnalytics;

  const BodyTemperatureScreen({
    super.key,
    required this.onBack,
    required this.onOpenAnalytics,
  });

  @override
  State<BodyTemperatureScreen> createState() =>
      _BodyTemperatureScreenState();
}

class _BodyTemperatureScreenState extends State<BodyTemperatureScreen> {
  static const orange = Color(0xFFFF663B);
  static const dark = Color(0xFF263344);
  static const muted = Color(0xFF7B8798);
  static const background = Color(0xFFF6F7F9);
  static const peach = Color(0xFFFFF2EC);

  final controller = TextEditingController(text: '36.8');
  final List<Map<String, dynamic>> readings = [];

  bool isCelsius = true;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  double toCelsius(double value) {
    return isCelsius ? value : (value - 32) * 5 / 9;
  }

  double displayValue(double celsius) {
    return isCelsius ? celsius : celsius * 9 / 5 + 32;
  }

  void changeUnit(bool celsius) {
    if (isCelsius == celsius) return;

    final entered = double.tryParse(controller.text.trim());

    setState(() {
      if (entered != null) {
        final converted = celsius
            ? (entered - 32) * 5 / 9
            : entered * 9 / 5 + 32;

        controller.text = converted.toStringAsFixed(1);
      }

      isCelsius = celsius;
    });
  }

  void saveReading() {
    final value = double.tryParse(controller.text.trim());

    if (value == null) {
      showError('Enter a valid temperature.');
      return;
    }

    final celsius = toCelsius(value);

    if (celsius < 25 || celsius > 45) {
      showError('Enter a temperature between 25°C and 45°C.');
      return;
    }

    setState(() {
      readings.insert(0, {
        'value': celsius,
        'time': DateTime.now(),
      });
    });

    if (AuthService.instance.isSignedIn) {
      FirestoreService.instance
          .addTemperatureReading(celsius, unit: isCelsius ? '°C' : '°F')
          .catchError((_) {});
    }

    FocusScope.of(context).unfocus();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Temperature saved to Firebase!'),
        backgroundColor: orange,
      ),
    );
  }

  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  String getStatus(double celsius) {
    if (celsius >= 38) return 'Fever range';
    if (celsius < 35) return 'Low temperature';
    return 'Recorded';
  }

  Widget panel(Widget child) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final latest = readings.isEmpty
        ? null
        : readings.first['value'] as double;

    final unit = isCelsius ? '°C' : '°F';

    return ColoredBox(
      color: background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: widget.onBack,
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                ),
                const Expanded(
                  child: Text(
                    'Body Temperature',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                      color: dark,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: widget.onOpenAnalytics,
                  icon: const Icon(
                    Icons.insights_rounded,
                    color: orange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: peach,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.thermostat_rounded,
                    size: 45,
                    color: orange,
                  ),
                  const SizedBox(height: 13),
                  const Text(
                    'LATEST TEMPERATURE',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                      color: orange,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    latest == null
                        ? '--'
                        : '${displayValue(latest).toStringAsFixed(1)}$unit',
                    style: const TextStyle(
                      fontSize: 43,
                      fontWeight: FontWeight.w900,
                      color: dark,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    latest == null
                        ? 'No reading recorded'
                        : getStatus(latest),
                    style: const TextStyle(
                      fontSize: 13,
                      color: muted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Log body temperature',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
            const SizedBox(height: 12),
            panel(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Temperature Unit',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: dark,
                          ),
                        ),
                      ),
                      ChoiceChip(
                        label: const Text('°C'),
                        selected: isCelsius,
                        onSelected: (_) => changeUnit(true),
                        selectedColor: peach,
                      ),
                      const SizedBox(width: 8),
                      ChoiceChip(
                        label: const Text('°F'),
                        selected: !isCelsius,
                        onSelected: (_) => changeUnit(false),
                        selectedColor: peach,
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: controller,
                    keyboardType:
                    const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Enter temperature ($unit)',
                      prefixIcon: const Icon(
                        Icons.thermostat,
                        color: orange,
                      ),
                      filled: true,
                      fillColor: background,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(13),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 17),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: saveReading,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: orange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(16),
                      ),
                      child: const Text('Save Temperature'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Temperature history',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: dark,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: widget.onOpenAnalytics,
                  child: const Text(
                    'View Analytics',
                    style: TextStyle(color: orange),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            panel(
              readings.isEmpty
                  ? const Text(
                'No readings yet. Save your first temperature.',
                style: TextStyle(color: muted),
              )
                  : Column(
                children: readings.map((item) {
                  final value = item['value'] as double;
                  final date = item['time'] as DateTime;

                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(
                      Icons.thermostat,
                      color: orange,
                    ),
                    title: Text(
                      '${displayValue(value).toStringAsFixed(1)}$unit',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    subtitle: Text(
                      '${date.day}/${date.month}/${date.year}  '
                          '${date.hour.toString().padLeft(2, '0')}:'
                          '${date.minute.toString().padLeft(2, '0')}',
                    ),
                    trailing: Text(
                      getStatus(value),
                      style: const TextStyle(
                        fontSize: 11,
                        color: muted,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Temperature interpretation depends on the measurement method. A high or low reading should be assessed alongside symptoms.',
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
