
import 'package:flutter/material.dart';
import '../models/health_models.dart';
import '../services/ai_service.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class SymptomTrackerScreen extends StatefulWidget {
  final VoidCallback onBack;

  const SymptomTrackerScreen({
    super.key,
    required this.onBack,
  });

  @override
  State<SymptomTrackerScreen> createState() =>
      _SymptomTrackerScreenState();
}

class _SymptomTrackerScreenState extends State<SymptomTrackerScreen> {
  static const Color orange = Color(0xFFFF663B);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7B8798);
  static const Color background = Color(0xFFF6F7F9);

  final TextEditingController notesController = TextEditingController();

  final List<String> symptoms = [
    'Headache',
    'Stomach discomfort',
    'Fever',
    'Fatigue',
    'Dizziness',
    'Nausea',
    'Body pain',
    'Cough',
    'Other',
  ];

  String selectedSymptom = 'Headache';
  int severity = 3;
  DateTime selectedDate = DateTime.now();
  String selectedDuration = '45 min';

  final List<String> durations = [
    '15 min',
    '30 min',
    '45 min',
    '1 hour',
    '2 hours',
    '3 hours',
    'All day',
  ];

  final List<Map<String, dynamic>> history = [
    {
      'symptom': 'Headache',
      'severity': 3,
      'date': DateTime.now(),
      'duration': '45 min',
      'notes': 'Started after afternoon class',
    },
    {
      'symptom': 'Stomach discomfort',
      'severity': 1,
      'date': DateTime.now().subtract(const Duration(days: 2)),
      'duration': '30 min',
      'notes': '',
    },
  ];

  @override
  void dispose() {
    notesController.dispose();
    super.dispose();
  }

  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  String shortDate(DateTime date) {
    final today = DateTime.now();

    if (date.year == today.year &&
        date.month == today.month &&
        date.day == today.day) {
      return 'Today';
    }

    return '${date.day}/${date.month}';
  }

  String severityText(int value) {
    if (value <= 1) return 'Mild';
    if (value <= 3) return 'Moderate';
    return 'Severe';
  }

  Widget inputLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          fontSize: 10,
          letterSpacing: 1.1,
          fontWeight: FontWeight.w700,
          color: muted,
        ),
      ),
    );
  }

  Widget fieldBox({
    required String text,
    required VoidCallback onTap,
    IconData icon = Icons.chevron_right_rounded,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(13),
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 13),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(13),
          border: Border.all(
            color: const Color(0xFFEBEDF0),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: dark,
                ),
              ),
            ),
            Icon(
              icon,
              size: 18,
              color: muted,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> chooseSymptom() async {
    final result = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Select symptom',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: dark,
                  ),
                ),
                const SizedBox(height: 15),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: symptoms.length,
                    itemBuilder: (context, index) {
                      final symptom = symptoms[index];

                      return ListTile(
                        title: Text(symptom),
                        trailing: selectedSymptom == symptom
                            ? const Icon(
                          Icons.check_circle,
                          color: orange,
                        )
                            : null,
                        onTap: () {
                          Navigator.pop(context, symptom);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (result != null) {
      setState(() {
        selectedSymptom = result;
      });
    }
  }

  Future<void> chooseDate() async {
    final result = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: orange,
            ),
          ),
          child: child!,
        );
      },
    );

    if (result != null) {
      setState(() {
        selectedDate = result;
      });
    }
  }

  Future<void> chooseDuration() async {
    final result = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.white,
      builder: (context) {
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            children: [
              const Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'Select duration',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: dark,
                  ),
                ),
              ),
              ...durations.map(
                    (duration) => ListTile(
                  title: Text(duration),
                  trailing: selectedDuration == duration
                      ? const Icon(
                    Icons.check_circle,
                    color: orange,
                  )
                      : null,
                  onTap: () {
                    Navigator.pop(context, duration);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );

    if (result != null) {
      setState(() {
        selectedDuration = result;
      });
    }
  }

  Future<void> saveEntry() async {
    final symptom = selectedSymptom;
    final sev = severity;
    final date = selectedDate;
    final duration = selectedDuration;
    final notes = notesController.text.trim();

    setState(() {
      history.insert(0, {
        'symptom': symptom,
        'severity': sev,
        'date': date,
        'duration': duration,
        'notes': notes,
      });

      notesController.clear();
      selectedSymptom = 'Headache';
      severity = 3;
      selectedDuration = '45 min';
      selectedDate = DateTime.now();
    });

    if (AuthService.instance.isSignedIn) {
      String? aiNote;
      if (await AiService.instance.hasApiKey()) {
        try {
          aiNote = await AiService.instance.generateSymptomWellnessNote(
            symptom: symptom,
            severity: sev,
            duration: duration,
            notes: notes,
          );
        } catch (_) {}
      }
      await FirestoreService.instance
          .addSymptomLog(
            SymptomEntry(
              id: '',
              symptom: symptom,
              severity: sev,
              duration: duration,
              notes: notes,
              date: date,
              aiNote: aiNote,
            ),
          )
          .catchError((_) {});

      if (!mounted) return;
      if (aiNote != null && aiNote.isNotEmpty) {
        showDialog<void>(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: Colors.white,
            title: const Row(
              children: [
                Icon(Icons.auto_awesome_rounded, color: orange),
                SizedBox(width: 8),
                Text('AI Wellness Note'),
              ],
            ),
            content: Text(aiNote!),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Got it', style: TextStyle(color: orange)),
              ),
            ],
          ),
        );
        return;
      }
    }

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Symptom saved to Firebase!'),
        backgroundColor: orange,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void showEntryDetails(Map<String, dynamic> entry) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry['symptom'] as String,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: dark,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'Severity: ${severityText(entry['severity'] as int)}',
                ),
                const SizedBox(height: 10),
                Text(
                  'Date: ${formatDate(entry['date'] as DateTime)}',
                ),
                const SizedBox(height: 10),
                Text(
                  'Duration: ${entry['duration']}',
                ),
                const SizedBox(height: 10),
                Text(
                  'Notes: ${(entry['notes'] as String).isEmpty ? 'No notes' : entry['notes']}',
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget historyTile(Map<String, dynamic> entry) {
    return InkWell(
      onTap: () => showEntryDetails(entry),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 13,
        ),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Color(0xFFF1F1F1),
            ),
          ),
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
              child: const Icon(
                Icons.monitor_heart_outlined,
                color: orange,
                size: 19,
              ),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entry['symptom'] as String,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: dark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${shortDate(entry['date'] as DateTime)} · ${severityText(entry['severity'] as int)}',
                    style: const TextStyle(
                      fontSize: 11,
                      color: muted,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              size: 18,
              color: muted,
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
        padding: const EdgeInsets.fromLTRB(20, 15, 20, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                InkWell(
                  onTap: widget.onBack,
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'PERSONAL LOG',
                        style: TextStyle(
                          fontSize: 10,
                          letterSpacing: 1.5,
                          color: muted,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'Symptoms',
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
                  ),
                ),
              ],
            ),
            const SizedBox(height: 27),
            const Text(
              'Record a symptom',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
            const SizedBox(height: 7),
            const Text(
              'Keep a simple timeline you can review or share if you choose.',
              style: TextStyle(
                fontSize: 12,
                color: muted,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 22),
            inputLabel('Symptom'),
            fieldBox(
              text: selectedSymptom,
              onTap: chooseSymptom,
            ),
            const SizedBox(height: 17),
            inputLabel('Severity'),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 15,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13),
                border: Border.all(
                  color: const Color(0xFFEBEDF0),
                ),
              ),
              child: Row(
                children: List.generate(5, (index) {
                  final level = index + 1;

                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          severity = level;
                        });
                      },
                      child: Container(
                        height: 7,
                        margin: const EdgeInsets.symmetric(
                          horizontal: 3,
                        ),
                        decoration: BoxDecoration(
                          color: level <= severity
                              ? orange
                              : const Color(0xFFF0F1F3),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Level $severity of 5 · ${severityText(severity)}',
              style: const TextStyle(
                fontSize: 11,
                color: muted,
              ),
            ),
            const SizedBox(height: 17),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      inputLabel('Date'),
                      fieldBox(
                        text: formatDate(selectedDate),
                        icon: Icons.calendar_today_outlined,
                        onTap: chooseDate,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      inputLabel('Duration'),
                      fieldBox(
                        text: selectedDuration,
                        onTap: chooseDuration,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 17),
            inputLabel('Notes'),
            TextField(
              controller: notesController,
              maxLines: 2,
              decoration: InputDecoration(
                hintText: 'What were you doing when it started?',
                hintStyle: const TextStyle(
                  fontSize: 12,
                  color: muted,
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.all(14),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(13),
                  borderSide: const BorderSide(
                    color: Color(0xFFEBEDF0),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(13),
                  borderSide: const BorderSide(
                    color: orange,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              height: 49,
              child: ElevatedButton(
                onPressed: saveEntry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: orange,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
                child: const Text(
                  'Save entry',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 26),
            const Text(
              'Recent history',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: history
                    .take(5)
                    .map((entry) => historyTile(entry))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
