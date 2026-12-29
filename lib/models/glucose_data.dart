import 'package:flutter/foundation.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class GlucoseReading {
  final int value;
  final String type;
  final DateTime date;

  GlucoseReading({
    required this.value,
    required this.type,
    required this.date,
  });
}

class GlucoseData {
  static final ValueNotifier<List<GlucoseReading>> readings =
      ValueNotifier<List<GlucoseReading>>([]);

  static void addReading(int value, String type) {
    readings.value = [
      GlucoseReading(
        value: value,
        type: type,
        date: DateTime.now(),
      ),
      ...readings.value,
    ];
    if (AuthService.instance.isSignedIn) {
      FirestoreService.instance
          .addGlucoseReading(value, type)
          .catchError((_) {});
    }
  }
}
