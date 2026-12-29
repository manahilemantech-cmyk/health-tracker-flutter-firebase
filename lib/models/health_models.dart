import 'package:cloud_firestore/cloud_firestore.dart';

/// Shared date key helper (yyyy-MM-dd) for daily aggregations in Firestore.
String dateKeyFromDate(DateTime date) {
  final y = date.year.toString().padLeft(4, '0');
  final m = date.month.toString().padLeft(2, '0');
  final d = date.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

class UserProfile {
  final String uid;
  final String name;
  final String email;
  final int age;
  final double heightCm;
  final double weightKg;
  final String activityLevel;
  final List<String> focusGoals;
  final bool onboardingCompleted;
  final Map<String, double> goals;
  final Map<String, dynamic> settings;

  const UserProfile({
    required this.uid,
    required this.name,
    required this.email,
    this.age = 22,
    this.heightCm = 165,
    this.weightKg = 62,
    this.activityLevel = 'Moderately active',
    this.focusGoals = const ['Stay active', 'Eat mindfully', 'Sleep better'],
    this.onboardingCompleted = false,
    this.goals = const {
      'steps': 10000,
      'waterL': 2.5,
      'sleepH': 8,
      'workoutsPerWeek': 4,
      'weightKg': 58,
      'calories': 2000,
    },
    this.settings = const {
      'pushNotifications': true,
      'medicineReminders': true,
      'waterReminders': true,
      'workoutReminders': false,
      'biometricLock': false,
      'healthTips': true,
      'unit': 'Metric',
      'language': 'English',
      'theme': 'Light',
    },
  });

  double get bmi {
    if (heightCm <= 0 || weightKg <= 0) return 0;
    final hM = heightCm / 100;
    return weightKg / (hM * hM);
  }

  factory UserProfile.fromMap(String uid, Map<String, dynamic> data) {
    final rawGoals = data['goals'] as Map<String, dynamic>?;
    final parsedGoals = <String, double>{
      'steps': (rawGoals?['steps'] as num?)?.toDouble() ?? 10000,
      'waterL': (rawGoals?['waterL'] as num?)?.toDouble() ?? 2.5,
      'sleepH': (rawGoals?['sleepH'] as num?)?.toDouble() ?? 8,
      'workoutsPerWeek': (rawGoals?['workoutsPerWeek'] as num?)?.toDouble() ?? 4,
      'weightKg': (rawGoals?['weightKg'] as num?)?.toDouble() ?? 58,
      'calories': (rawGoals?['calories'] as num?)?.toDouble() ?? 2000,
    };

    return UserProfile(
      uid: uid,
      name: (data['name'] as String?) ?? '',
      email: (data['email'] as String?) ?? '',
      age: (data['age'] as num?)?.toInt() ?? 22,
      heightCm: (data['heightCm'] as num?)?.toDouble() ?? 165,
      weightKg: (data['weightKg'] as num?)?.toDouble() ?? 62,
      activityLevel: (data['activityLevel'] as String?) ?? 'Moderately active',
      focusGoals: (data['focusGoals'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const ['Stay active', 'Eat mindfully', 'Sleep better'],
      onboardingCompleted: (data['onboardingCompleted'] as bool?) ?? false,
      goals: parsedGoals,
      settings: (data['settings'] as Map<String, dynamic>?) ?? const {},
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'email': email,
        'age': age,
        'heightCm': heightCm,
        'weightKg': weightKg,
        'activityLevel': activityLevel,
        'focusGoals': focusGoals,
        'onboardingCompleted': onboardingCompleted,
        'goals': goals,
        'settings': settings,
        'updatedAt': FieldValue.serverTimestamp(),
      };
}

class MealEntry {
  final String id;
  final String name;
  final String category; // Breakfast, Lunch, Dinner, Snack
  final String servingSize;
  final int calories;
  final double proteinG;
  final double carbsG;
  final double fatG;
  final double fiberG;
  final double sugarG;
  final String source; // ai_scan | manual | ai_text
  final String dateKey;
  final DateTime timestamp;
  final String? healthNote;

  const MealEntry({
    required this.id,
    required this.name,
    required this.category,
    required this.servingSize,
    required this.calories,
    required this.proteinG,
    required this.carbsG,
    required this.fatG,
    this.fiberG = 0,
    this.sugarG = 0,
    this.source = 'manual',
    required this.dateKey,
    required this.timestamp,
    this.healthNote,
  });

  factory MealEntry.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    return MealEntry(
      id: doc.id,
      name: (data['name'] as String?) ?? 'Meal',
      category: (data['category'] as String?) ?? 'Lunch',
      servingSize: (data['servingSize'] as String?) ?? '1 serving',
      calories: (data['calories'] as num?)?.toInt() ?? 0,
      proteinG: (data['proteinG'] as num?)?.toDouble() ?? 0,
      carbsG: (data['carbsG'] as num?)?.toDouble() ?? 0,
      fatG: (data['fatG'] as num?)?.toDouble() ?? 0,
      fiberG: (data['fiberG'] as num?)?.toDouble() ?? 0,
      sugarG: (data['sugarG'] as num?)?.toDouble() ?? 0,
      source: (data['source'] as String?) ?? 'manual',
      dateKey: (data['dateKey'] as String?) ?? dateKeyFromDate(DateTime.now()),
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
      healthNote: data['healthNote'] as String?,
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'category': category,
        'servingSize': servingSize,
        'calories': calories,
        'proteinG': proteinG,
        'carbsG': carbsG,
        'fatG': fatG,
        'fiberG': fiberG,
        'sugarG': sugarG,
        'source': source,
        'dateKey': dateKey,
        'timestamp': Timestamp.fromDate(timestamp),
        if (healthNote != null) 'healthNote': healthNote,
      };
}

class SleepEntry {
  final String id;
  final String bedtime;
  final String wakeUpTime;
  final double durationHours;
  final String dateKey;
  final DateTime timestamp;

  const SleepEntry({
    required this.id,
    required this.bedtime,
    required this.wakeUpTime,
    required this.durationHours,
    required this.dateKey,
    required this.timestamp,
  });

  factory SleepEntry.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    return SleepEntry(
      id: doc.id,
      bedtime: (data['bedtime'] as String?) ?? '11:00 PM',
      wakeUpTime: (data['wakeUpTime'] as String?) ?? '07:00 AM',
      durationHours: (data['durationHours'] as num?)?.toDouble() ?? 0,
      dateKey: (data['dateKey'] as String?) ?? dateKeyFromDate(DateTime.now()),
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() => {
        'bedtime': bedtime,
        'wakeUpTime': wakeUpTime,
        'durationHours': durationHours,
        'dateKey': dateKey,
        'timestamp': Timestamp.fromDate(timestamp),
      };
}

class WorkoutLogEntry {
  final String id;
  final String name;
  final int durationSeconds;
  final int caloriesBurned;
  final String dateKey;
  final DateTime completedAt;

  const WorkoutLogEntry({
    required this.id,
    required this.name,
    required this.durationSeconds,
    required this.caloriesBurned,
    required this.dateKey,
    required this.completedAt,
  });

  factory WorkoutLogEntry.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    return WorkoutLogEntry(
      id: doc.id,
      name: (data['name'] as String?) ?? 'Workout',
      durationSeconds: (data['durationSeconds'] as num?)?.toInt() ?? 0,
      caloriesBurned: (data['caloriesBurned'] as num?)?.toInt() ?? 0,
      dateKey: (data['dateKey'] as String?) ?? dateKeyFromDate(DateTime.now()),
      completedAt:
          (data['completedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'durationSeconds': durationSeconds,
        'caloriesBurned': caloriesBurned,
        'dateKey': dateKey,
        'completedAt': Timestamp.fromDate(completedAt),
      };
}

class SymptomEntry {
  final String id;
  final String symptom;
  final int severity;
  final String duration;
  final String notes;
  final DateTime date;
  final String? aiNote;

  const SymptomEntry({
    required this.id,
    required this.symptom,
    required this.severity,
    required this.duration,
    required this.notes,
    required this.date,
    this.aiNote,
  });

  factory SymptomEntry.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    return SymptomEntry(
      id: doc.id,
      symptom: (data['symptom'] as String?) ?? 'Other',
      severity: (data['severity'] as num?)?.toInt() ?? 1,
      duration: (data['duration'] as String?) ?? '30 min',
      notes: (data['notes'] as String?) ?? '',
      date: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
      aiNote: data['aiNote'] as String?,
    );
  }

  Map<String, dynamic> toMap() => {
        'symptom': symptom,
        'severity': severity,
        'duration': duration,
        'notes': notes,
        'dateKey': dateKeyFromDate(date),
        'timestamp': Timestamp.fromDate(date),
        if (aiNote != null) 'aiNote': aiNote,
      };
}

class MoodEntry {
  final String id;
  final int moodIndex; // 0 Great .. 4 Bad
  final String moodLabel;
  final List<String> factors;
  final String note;
  final String dateKey;
  final DateTime timestamp;

  const MoodEntry({
    required this.id,
    required this.moodIndex,
    required this.moodLabel,
    required this.factors,
    required this.note,
    required this.dateKey,
    required this.timestamp,
  });

  factory MoodEntry.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    return MoodEntry(
      id: doc.id,
      moodIndex: (data['moodIndex'] as num?)?.toInt() ?? 2,
      moodLabel: (data['moodLabel'] as String?) ?? 'Okay',
      factors: (data['factors'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      note: (data['note'] as String?) ?? '',
      dateKey: (data['dateKey'] as String?) ?? dateKeyFromDate(DateTime.now()),
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() => {
        'moodIndex': moodIndex,
        'moodLabel': moodLabel,
        'factors': factors,
        'note': note,
        'dateKey': dateKey,
        'timestamp': Timestamp.fromDate(timestamp),
      };
}

class EmergencyCardData {
  final String fullName;
  final String bloodGroup;
  final String age;
  final String allergies;
  final String emergencyContact;
  final String emergencyPhone;
  final String medicalNotes;

  const EmergencyCardData({
    required this.fullName,
    required this.bloodGroup,
    required this.age,
    required this.allergies,
    required this.emergencyContact,
    required this.emergencyPhone,
    required this.medicalNotes,
  });

  factory EmergencyCardData.fromMap(Map<String, dynamic> data) {
    return EmergencyCardData(
      fullName: (data['fullName'] as String?) ?? '',
      bloodGroup: (data['bloodGroup'] as String?) ?? 'O+',
      age: (data['age'] as String?) ?? '',
      allergies: (data['allergies'] as String?) ?? '',
      emergencyContact: (data['emergencyContact'] as String?) ?? '',
      emergencyPhone: (data['emergencyPhone'] as String?) ?? '',
      medicalNotes: (data['medicalNotes'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
        'fullName': fullName,
        'bloodGroup': bloodGroup,
        'age': age,
        'allergies': allergies,
        'emergencyContact': emergencyContact,
        'emergencyPhone': emergencyPhone,
        'medicalNotes': medicalNotes,
        'updatedAt': FieldValue.serverTimestamp(),
      };
}
