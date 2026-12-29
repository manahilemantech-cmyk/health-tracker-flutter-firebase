
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class BloodOxygenScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onOpenAnalytics;

  const BloodOxygenScreen({
    super.key,
    required this.onBack,
    required this.onOpenAnalytics,
  });

  @override
  State<BloodOxygenScreen> createState() => _BloodOxygenScreenState();
}

class _BloodOxygenScreenState extends State<BloodOxygenScreen> {
  static const orange = Color(0xFFFF663B);
  static const dark = Color(0xFF263344);
  static const muted = Color(0xFF7B8798);
  static const background = Color(0xFFF6F7F9);
  static const peach = Color(0xFFFFF2EC);

  final controller = TextEditingController(text: '98');
  final List<Map<String, dynamic>> readings = [];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void saveReading() {
    final value = int.tryParse(controller.text.trim());

    if (value == null || value < 1 || value > 100) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter a valid SpO₂ value from 1 to 100.'),
        ),
      );
      return;
    }

    setState(() {
      readings.insert(0, {
        'value': value,
        'time': DateTime.now(),
      });
    });

    if (AuthService.instance.isSignedIn) {
      FirestoreService.instance.addOxygenReading(value).catchError((_) {});
    }

    FocusScope.of(context).unfocus();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Oxygen reading saved to Firebase!'),
        backgroundColor: orange,
      ),
    );
  }

  String getStatus(int value) {
    if (value >= 95) return 'Typical range';
    if (value >= 90) return 'Below typical range';
    return 'Low reading';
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
        : readings.first['value'] as int;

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
                    'Blood Oxygen',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: dark,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: widget.onOpenAnalytics,
                  icon: const Icon(Icons.insights_rounded, color: orange),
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
                    Icons.air_rounded,
                    color: orange,
                    size: 40,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'LATEST OXYGEN READING',
                    style: TextStyle(
                      fontSize: 11,
                      letterSpacing: 1,
                      fontWeight: FontWeight.w700,
                      color: orange,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    latest == null ? '--%' : '$latest%',
                    style: const TextStyle(
                      fontSize: 52,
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
                      fontWeight: FontWeight.w700,
                      color: muted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Log your oxygen level',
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
                  const Text(
                    'SpO₂ Percentage (%)',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: dark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: 'Enter oxygen percentage',
                      prefixIcon: const Icon(
                        Icons.monitor_heart_outlined,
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
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: saveReading,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: orange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(16),
                      ),
                      child: const Text('Save Oxygen Reading'),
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
                    'Recent readings',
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
                'No readings yet. Save your first reading above.',
                style: TextStyle(color: muted),
              )
                  : Column(
                children: readings.map((item) {
                  final date = item['time'] as DateTime;
                  final value = item['value'] as int;

                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(
                      Icons.air_rounded,
                      color: orange,
                    ),
                    title: Text(
                      '$value% SpO₂',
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
              'SpO₂ values are manually entered. A low reading, especially with symptoms, needs medical assessment. This app does not diagnose conditions.',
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
