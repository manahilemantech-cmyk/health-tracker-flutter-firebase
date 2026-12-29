import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/glucose_data.dart';
import '../models/health_models.dart';
import '../models/medicine_data.dart';
import '../models/step_data.dart';
import '../models/water_data.dart';
import 'auth_service.dart';
import 'firestore_service.dart';

/// Bridges Firestore real-time streams into lightweight ValueNotifiers so
/// all screens stay reactive and persisted across restarts.
class HealthDataSync {
  HealthDataSync._();

  static final HealthDataSync instance = HealthDataSync._();

  final List<StreamSubscription<dynamic>> _subs = [];
  bool _listening = false;

  void startListening() {
    if (!AuthService.instance.isSignedIn) {
      stopListening();
      return;
    }
    if (_listening) return;
    _listening = true;

    final fs = FirestoreService.instance;

    // Steps (today)
    _subs.add(
      fs.streamTodaySteps().listen(
        (steps) {
          StepData.steps.value = steps;
        },
        onError: (_) {},
      ),
    );

    // Water (today)
    _subs.add(
      fs.streamTodayWaterLogs().listen(
        (logs) {
          int totalMl = 0;
          for (final log in logs) {
            totalMl += (log['amountMl'] as num?)?.toInt() ?? 0;
          }
          WaterData.waterMl.value = totalMl;
          WaterData.glasses.value = logs.length;
        },
        onError: (_) {},
      ),
    );

    // Glucose readings
    _subs.add(
      fs.streamGlucoseReadings(limit: 30).listen(
        (docs) {
          if (docs.isEmpty) {
            GlucoseData.readings.value = [];
            return;
          }
          GlucoseData.readings.value = docs.map((d) {
            final ts = d['timestamp'];
            final date = ts is Timestamp ? ts.toDate() : DateTime.now();
            return GlucoseReading(
              value: (d['value'] as num?)?.toInt() ?? 0,
              type: (d['type'] as String?) ?? 'Fasting',
              date: date,
            );
          }).toList();
        },
        onError: (_) {},
      ),
    );

    // Medicines
    _subs.add(
      fs.streamMedicines().listen(
        (docs) {
          final todayKey = dateKeyFromDate(DateTime.now());
          int idx = 1;
          MedicineData.medicines.value = docs.map((d) {
            final ts = d['createdAt'];
            final takenDate = (d['takenDate'] as String?) ?? '';
            return Medicine(
              id: idx++,
              docId: d['id'] as String?,
              name: (d['name'] as String?) ?? '',
              dosage: (d['dosage'] as String?) ?? '',
              type: (d['type'] as String?) ?? 'Tablet',
              time: (d['time'] as String?) ?? '08:00 AM',
              instruction: (d['instruction'] as String?) ?? '',
              createdAt: ts is Timestamp ? ts.toDate() : DateTime.now(),
              taken: (d['taken'] as bool?) == true && takenDate == todayKey,
            );
          }).toList();
        },
        onError: (_) {},
      ),
    );
  }

  void stopListening() {
    for (final sub in _subs) {
      sub.cancel();
    }
    _subs.clear();
    _listening = false;
  }
}
