import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/health_models.dart';

class FirestoreService {
  FirestoreService._();

  static final FirestoreService instance = FirestoreService._();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  String? get _uid => FirebaseAuth.instance.currentUser?.uid;

  DocumentReference<Map<String, dynamic>>? _userDoc([String? uidOverride]) {
    final id = uidOverride ?? _uid;
    if (id == null) return null;
    return _db.collection('users').doc(id);
  }

  CollectionReference<Map<String, dynamic>>? _sub(String name) {
    return _userDoc()?.collection(name);
  }

  // ---------------------------------------------------------------------------
  // USER PROFILE, ONBOARDING, GOALS & SETTINGS
  // ---------------------------------------------------------------------------

  Future<void> createInitialUserDocument({
    required String uid,
    required String name,
    required String email,
  }) async {
    final doc = _db.collection('users').doc(uid);
    final profile = UserProfile(
      uid: uid,
      name: name,
      email: email,
      onboardingCompleted: false,
    );
    await doc.set({
      ...profile.toMap(),
      'createdAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<UserProfile?> getUserProfile() async {
    final doc = _userDoc();
    if (doc == null) return null;
    final snap = await doc.get();
    if (!snap.exists) return null;
    return UserProfile.fromMap(doc.id, snap.data() ?? {});
  }

  Stream<UserProfile?> streamUserProfile() {
    final doc = _userDoc();
    if (doc == null) return Stream.value(null);
    return doc.snapshots().map((snap) {
      if (!snap.exists) return null;
      return UserProfile.fromMap(doc.id, snap.data() ?? {});
    });
  }

  Future<void> saveOnboardingSetup({
    required int age,
    required double heightCm,
    required double weightKg,
    required String activityLevel,
    required List<String> focusGoals,
  }) async {
    final doc = _userDoc();
    if (doc == null) return;
    await doc.set({
      'age': age,
      'heightCm': heightCm,
      'weightKg': weightKg,
      'activityLevel': activityLevel,
      'focusGoals': focusGoals,
      'onboardingCompleted': true,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    await addWeightLog(weightKg: weightKg, heightCm: heightCm);
  }

  Future<void> updateProfile({
    required String name,
    required String email,
    required int age,
    required double heightCm,
    required double weightKg,
  }) async {
    final doc = _userDoc();
    if (doc == null) return;
    await doc.set({
      'name': name,
      'email': email,
      'age': age,
      'heightCm': heightCm,
      'weightKg': weightKg,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<void> updateGoals(Map<String, double> goals) async {
    final doc = _userDoc();
    if (doc == null) return;
    await doc.set({
      'goals': goals,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<void> updateSettings(Map<String, dynamic> settings) async {
    final doc = _userDoc();
    if (doc == null) return;
    await doc.set({
      'settings': settings,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  // ---------------------------------------------------------------------------
  // EMERGENCY HEALTH CARD
  // ---------------------------------------------------------------------------

  Future<EmergencyCardData?> getEmergencyCard() async {
    final col = _sub('emergency_card');
    if (col == null) return null;
    final snap = await col.doc('default').get();
    if (!snap.exists) return null;
    return EmergencyCardData.fromMap(snap.data() ?? {});
  }

  Future<void> saveEmergencyCard(EmergencyCardData card) async {
    final col = _sub('emergency_card');
    if (col == null) return;
    await col.doc('default').set(card.toMap(), SetOptions(merge: true));
  }

  // ---------------------------------------------------------------------------
  // STEPS
  // ---------------------------------------------------------------------------

  Stream<int> streamTodaySteps() {
    final col = _sub('steps_logs');
    if (col == null) return Stream.value(0);
    final key = dateKeyFromDate(DateTime.now());
    return col.doc(key).snapshots().map((snap) {
      if (!snap.exists) return 0;
      return (snap.data()?['steps'] as num?)?.toInt() ?? 0;
    });
  }

  Future<void> addSteps(int amount, {int goal = 10000}) async {
    if (amount <= 0) return;
    final col = _sub('steps_logs');
    if (col == null) return;
    final key = dateKeyFromDate(DateTime.now());
    await col.doc(key).set({
      'dateKey': key,
      'steps': FieldValue.increment(amount),
      'goal': goal,
      'distanceKm': FieldValue.increment(amount * 0.00075),
      'caloriesBurned': FieldValue.increment((amount * 0.04).round()),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<Map<String, int>> getWeeklySteps() async {
    final col = _sub('steps_logs');
    if (col == null) return {};
    final snap = await col.orderBy('dateKey', descending: true).limit(7).get();
    return {
      for (final d in snap.docs)
        d.id: (d.data()['steps'] as num?)?.toInt() ?? 0,
    };
  }

  // ---------------------------------------------------------------------------
  // WATER / HYDRATION
  // ---------------------------------------------------------------------------

  Stream<List<Map<String, dynamic>>> streamTodayWaterLogs() {
    final col = _sub('water_logs');
    if (col == null) return Stream.value(const []);
    final key = dateKeyFromDate(DateTime.now());
    return col
        .where('dateKey', isEqualTo: key)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) => {'id': d.id, ...d.data()}).toList());
  }

  Stream<List<Map<String, dynamic>>> streamRecentWaterLogs({int limit = 50}) {
    final col = _sub('water_logs');
    if (col == null) return Stream.value(const []);
    return col
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots()
        .map((snap) => snap.docs.map((d) => {'id': d.id, ...d.data()}).toList());
  }

  Future<void> addWaterLog(int amountMl) async {
    if (amountMl <= 0) return;
    final col = _sub('water_logs');
    if (col == null) return;
    final now = DateTime.now();
    await col.add({
      'amountMl': amountMl,
      'dateKey': dateKeyFromDate(now),
      'timestamp': Timestamp.fromDate(now),
    });
  }

  // ---------------------------------------------------------------------------
  // MEALS / NUTRITION
  // ---------------------------------------------------------------------------

  Stream<List<MealEntry>> streamMealsForDate(DateTime date) {
    final col = _sub('meals');
    if (col == null) return Stream.value(const []);
    final key = dateKeyFromDate(date);
    return col
        .where('dateKey', isEqualTo: key)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map(MealEntry.fromDoc).toList());
  }

  Future<void> addMeal(MealEntry meal) async {
    final col = _sub('meals');
    if (col == null) return;
    await col.add(meal.toMap());
  }

  Future<void> deleteMeal(String mealId) async {
    final col = _sub('meals');
    if (col == null) return;
    await col.doc(mealId).delete();
  }

  // ---------------------------------------------------------------------------
  // SLEEP
  // ---------------------------------------------------------------------------

  Stream<List<SleepEntry>> streamSleepLogs({int limit = 30}) {
    final col = _sub('sleep_logs');
    if (col == null) return Stream.value(const []);
    return col
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots()
        .map((snap) => snap.docs.map(SleepEntry.fromDoc).toList());
  }

  Future<void> addSleepLog({
    required String bedtime,
    required String wakeUpTime,
    required double durationHours,
  }) async {
    final col = _sub('sleep_logs');
    if (col == null) return;
    final now = DateTime.now();
    await col.add({
      'bedtime': bedtime,
      'wakeUpTime': wakeUpTime,
      'durationHours': durationHours,
      'dateKey': dateKeyFromDate(now),
      'timestamp': Timestamp.fromDate(now),
    });
  }

  // ---------------------------------------------------------------------------
  // WORKOUTS
  // ---------------------------------------------------------------------------

  Stream<List<WorkoutLogEntry>> streamWorkouts({int limit = 50}) {
    final col = _sub('workouts');
    if (col == null) return Stream.value(const []);
    return col
        .orderBy('completedAt', descending: true)
        .limit(limit)
        .snapshots()
        .map((snap) => snap.docs.map(WorkoutLogEntry.fromDoc).toList());
  }

  Future<void> addWorkoutLog({
    required String name,
    required int durationSeconds,
    int? caloriesBurned,
  }) async {
    final col = _sub('workouts');
    if (col == null) return;
    final now = DateTime.now();
    final estimatedCalories =
        caloriesBurned ?? ((durationSeconds / 60) * 6).round();
    await col.add({
      'name': name,
      'durationSeconds': durationSeconds,
      'caloriesBurned': estimatedCalories,
      'dateKey': dateKeyFromDate(now),
      'completedAt': Timestamp.fromDate(now),
    });
  }

  // ---------------------------------------------------------------------------
  // WEIGHT
  // ---------------------------------------------------------------------------

  Stream<List<Map<String, dynamic>>> streamWeightLogs({int limit = 30}) {
    final col = _sub('weight_logs');
    if (col == null) return Stream.value(const []);
    return col
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots()
        .map((snap) => snap.docs.map((d) => {'id': d.id, ...d.data()}).toList());
  }

  Future<void> addWeightLog({
    required double weightKg,
    double? heightCm,
  }) async {
    final col = _sub('weight_logs');
    if (col == null) return;
    final now = DateTime.now();
    double? bmi;
    if (heightCm != null && heightCm > 0) {
      final hM = heightCm / 100;
      bmi = weightKg / (hM * hM);
    }
    await col.add({
      'weightKg': weightKg,
      if (bmi != null) 'bmi': double.parse(bmi.toStringAsFixed(1)),
      'dateKey': dateKeyFromDate(now),
      'timestamp': Timestamp.fromDate(now),
    });
    await _userDoc()?.set({
      'weightKg': weightKg,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  // ---------------------------------------------------------------------------
  // VITALS (Heart Rate, Blood Pressure, Glucose, Oxygen, Temperature)
  // ---------------------------------------------------------------------------

  Future<void> addHeartRate(int bpm, {String note = ''}) async {
    final col = _sub('vitals_heart_rate');
    if (col == null) return;
    final now = DateTime.now();
    final status = bpm < 60
        ? 'Low'
        : bpm <= 100
            ? 'Normal'
            : 'Elevated';
    await col.add({
      'bpm': bpm,
      'status': status,
      'note': note,
      'dateKey': dateKeyFromDate(now),
      'timestamp': Timestamp.fromDate(now),
    });
  }

  Stream<List<Map<String, dynamic>>> streamHeartRate({int limit = 30}) {
    final col = _sub('vitals_heart_rate');
    if (col == null) return Stream.value(const []);
    return col
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots()
        .map((snap) => snap.docs.map((d) => {'id': d.id, ...d.data()}).toList());
  }

  Future<void> addBloodPressure({
    required int systolic,
    required int diastolic,
    int? pulse,
    String note = '',
  }) async {
    final col = _sub('vitals_blood_pressure');
    if (col == null) return;
    final now = DateTime.now();
    await col.add({
      'systolic': systolic,
      'diastolic': diastolic,
      'pulse': ?pulse,
      'note': note,
      'dateKey': dateKeyFromDate(now),
      'timestamp': Timestamp.fromDate(now),
    });
  }

  Stream<List<Map<String, dynamic>>> streamBloodPressure({int limit = 30}) {
    final col = _sub('vitals_blood_pressure');
    if (col == null) return Stream.value(const []);
    return col
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots()
        .map((snap) => snap.docs.map((d) => {'id': d.id, ...d.data()}).toList());
  }

  Future<void> addGlucoseReading(int value, String type) async {
    final col = _sub('vitals_glucose');
    if (col == null) return;
    final now = DateTime.now();
    await col.add({
      'value': value,
      'type': type,
      'dateKey': dateKeyFromDate(now),
      'timestamp': Timestamp.fromDate(now),
    });
  }

  Stream<List<Map<String, dynamic>>> streamGlucoseReadings({int limit = 30}) {
    final col = _sub('vitals_glucose');
    if (col == null) return Stream.value(const []);
    return col
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots()
        .map((snap) => snap.docs.map((d) => {'id': d.id, ...d.data()}).toList());
  }

  Future<void> addOxygenReading(int spo2, {String note = ''}) async {
    final col = _sub('vitals_oxygen');
    if (col == null) return;
    final now = DateTime.now();
    await col.add({
      'spo2': spo2,
      'note': note,
      'dateKey': dateKeyFromDate(now),
      'timestamp': Timestamp.fromDate(now),
    });
  }

  Stream<List<Map<String, dynamic>>> streamOxygenReadings({int limit = 30}) {
    final col = _sub('vitals_oxygen');
    if (col == null) return Stream.value(const []);
    return col
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots()
        .map((snap) => snap.docs.map((d) => {'id': d.id, ...d.data()}).toList());
  }

  Future<void> addTemperatureReading(
    double tempC, {
    String unit = '°C',
    String note = '',
  }) async {
    final col = _sub('vitals_temperature');
    if (col == null) return;
    final now = DateTime.now();
    await col.add({
      'tempC': tempC,
      'unit': unit,
      'note': note,
      'dateKey': dateKeyFromDate(now),
      'timestamp': Timestamp.fromDate(now),
    });
  }

  Stream<List<Map<String, dynamic>>> streamTemperatureReadings({
    int limit = 30,
  }) {
    final col = _sub('vitals_temperature');
    if (col == null) return Stream.value(const []);
    return col
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots()
        .map((snap) => snap.docs.map((d) => {'id': d.id, ...d.data()}).toList());
  }

  // ---------------------------------------------------------------------------
  // MEDICINES
  // ---------------------------------------------------------------------------

  Stream<List<Map<String, dynamic>>> streamMedicines() {
    final col = _sub('medicines');
    if (col == null) return Stream.value(const []);
    return col
        .orderBy('createdAt', descending: false)
        .snapshots()
        .map((snap) => snap.docs.map((d) => {'id': d.id, ...d.data()}).toList());
  }

  Future<String?> addMedicine({
    required String name,
    required String dosage,
    required String type,
    required String time,
    required String instruction,
  }) async {
    final col = _sub('medicines');
    if (col == null) return null;
    final ref = await col.add({
      'name': name,
      'dosage': dosage,
      'type': type,
      'time': time,
      'instruction': instruction,
      'taken': false,
      'takenDate': '',
      'createdAt': FieldValue.serverTimestamp(),
    });
    return ref.id;
  }

  Future<void> updateMedicine({
    required String docId,
    required String name,
    required String dosage,
    required String type,
    required String time,
    required String instruction,
  }) async {
    final col = _sub('medicines');
    if (col == null) return;
    await col.doc(docId).update({
      'name': name,
      'dosage': dosage,
      'type': type,
      'time': time,
      'instruction': instruction,
    });
  }

  Future<void> deleteMedicine(String docId) async {
    final col = _sub('medicines');
    if (col == null) return;
    await col.doc(docId).delete();
  }

  Future<void> toggleMedicineTaken(String docId, bool taken) async {
    final col = _sub('medicines');
    if (col == null) return;
    await col.doc(docId).update({
      'taken': taken,
      'takenDate': taken ? dateKeyFromDate(DateTime.now()) : '',
    });
  }

  // ---------------------------------------------------------------------------
  // MOOD & SYMPTOMS
  // ---------------------------------------------------------------------------

  Stream<List<MoodEntry>> streamMoodLogs({int limit = 30}) {
    final col = _sub('mood_logs');
    if (col == null) return Stream.value(const []);
    return col
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots()
        .map((snap) => snap.docs.map(MoodEntry.fromDoc).toList());
  }

  Future<void> addMoodLog({
    required int moodIndex,
    required String moodLabel,
    required List<String> factors,
    required String note,
  }) async {
    final col = _sub('mood_logs');
    if (col == null) return;
    final now = DateTime.now();
    await col.add({
      'moodIndex': moodIndex,
      'moodLabel': moodLabel,
      'factors': factors,
      'note': note,
      'dateKey': dateKeyFromDate(now),
      'timestamp': Timestamp.fromDate(now),
    });
  }

  Stream<List<SymptomEntry>> streamSymptomLogs({int limit = 30}) {
    final col = _sub('symptom_logs');
    if (col == null) return Stream.value(const []);
    return col
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots()
        .map((snap) => snap.docs.map(SymptomEntry.fromDoc).toList());
  }

  Future<void> addSymptomLog(SymptomEntry entry) async {
    final col = _sub('symptom_logs');
    if (col == null) return;
    await col.add(entry.toMap());
  }

  // ---------------------------------------------------------------------------
  // AI INSIGHTS & NOTIFICATIONS
  // ---------------------------------------------------------------------------

  Future<void> saveAiInsight({
    required String type,
    required String content,
    Map<String, dynamic>? metadata,
  }) async {
    final col = _sub('ai_insights');
    if (col == null) return;
    await col.add({
      'type': type,
      'content': content,
      'metadata': ?metadata,
      'dateKey': dateKeyFromDate(DateTime.now()),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<Map<String, dynamic>> loadLast7DaysSummary() async {
    final summary = <String, dynamic>{
      'stepsLast7Days': <String, int>{},
      'waterTotalMl': 0,
      'mealsLogged': 0,
      'caloriesTotal': 0,
      'sleepAvgHours': 0.0,
      'workoutsCompleted': 0,
      'recentMoods': <String>[],
      'recentSymptoms': <String>[],
    };

    if (_uid == null) return summary;

    final cutoff = DateTime.now().subtract(const Duration(days: 7));
    final cutoffTs = Timestamp.fromDate(cutoff);

    try {
      summary['stepsLast7Days'] = await getWeeklySteps();

      final waterSnap = await _sub('water_logs')!
          .where('timestamp', isGreaterThanOrEqualTo: cutoffTs)
          .get();
      int totalWater = 0;
      for (final d in waterSnap.docs) {
        totalWater += (d.data()['amountMl'] as num?)?.toInt() ?? 0;
      }
      summary['waterTotalMl'] = totalWater;

      final mealSnap = await _sub('meals')!
          .where('timestamp', isGreaterThanOrEqualTo: cutoffTs)
          .get();
      int totalCal = 0;
      for (final d in mealSnap.docs) {
        totalCal += (d.data()['calories'] as num?)?.toInt() ?? 0;
      }
      summary['mealsLogged'] = mealSnap.docs.length;
      summary['caloriesTotal'] = totalCal;

      final sleepSnap = await _sub('sleep_logs')!
          .where('timestamp', isGreaterThanOrEqualTo: cutoffTs)
          .get();
      if (sleepSnap.docs.isNotEmpty) {
        double sumSleep = 0;
        for (final d in sleepSnap.docs) {
          sumSleep += (d.data()['durationHours'] as num?)?.toDouble() ?? 0;
        }
        summary['sleepAvgHours'] =
            double.parse((sumSleep / sleepSnap.docs.length).toStringAsFixed(1));
      }

      final workoutSnap = await _sub('workouts')!
          .where('completedAt', isGreaterThanOrEqualTo: cutoffTs)
          .get();
      summary['workoutsCompleted'] = workoutSnap.docs.length;

      final moodSnap = await _sub('mood_logs')!
          .orderBy('timestamp', descending: true)
          .limit(5)
          .get();
      summary['recentMoods'] = moodSnap.docs
          .map((d) => (d.data()['moodLabel'] as String?) ?? '')
          .where((s) => s.isNotEmpty)
          .toList();

      final symptomSnap = await _sub('symptom_logs')!
          .orderBy('timestamp', descending: true)
          .limit(5)
          .get();
      summary['recentSymptoms'] = symptomSnap.docs
          .map((d) => (d.data()['symptom'] as String?) ?? '')
          .where((s) => s.isNotEmpty)
          .toList();
    } catch (_) {
      // Return partial summary gracefully if an index isn't ready yet.
    }

    return summary;
  }

  Future<void> addNotification({
    required String title,
    required String body,
    required String category,
  }) async {
    final col = _sub('notifications');
    if (col == null) return;
    await col.add({
      'title': title,
      'body': body,
      'category': category,
      'read': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
