import 'package:flutter/foundation.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class StepData {
  static final ValueNotifier<int> steps = ValueNotifier<int>(0);
  static final ValueNotifier<int> goalNotifier = ValueNotifier<int>(10000);

  static int get goal => goalNotifier.value;

  static void addSteps(int amount) {
    if (amount <= 0) return;
    steps.value += amount;
    if (AuthService.instance.isSignedIn) {
      FirestoreService.instance.addSteps(amount, goal: goal).catchError((_) {});
    }
  }

  static double get progress {
    if (goal <= 0) return 0.0;
    return (steps.value / goal).clamp(0.0, 1.0);
  }

  static String formatSteps(int value) {
    return value.toString().replaceAllMapped(
          RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (match) => ',',
        );
  }
}
