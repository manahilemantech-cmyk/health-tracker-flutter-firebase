import 'package:flutter/foundation.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class Medicine {
  final int id;
  final String? docId;
  final String name;
  final String dosage;
  final String type;
  final String time;
  final String instruction;
  final DateTime createdAt;
  bool taken;

  Medicine({
    required this.id,
    this.docId,
    required this.name,
    required this.dosage,
    required this.type,
    required this.time,
    required this.instruction,
    required this.createdAt,
    this.taken = false,
  });
}

class MedicineData {
  static int _nextId = 1;

  static final ValueNotifier<List<Medicine>> medicines =
      ValueNotifier<List<Medicine>>([]);

  static void addMedicine({
    required String name,
    required String dosage,
    required String type,
    required String time,
    required String instruction,
  }) {
    final localId = _nextId++;
    medicines.value = [
      ...medicines.value,
      Medicine(
        id: localId,
        name: name,
        dosage: dosage,
        type: type,
        time: time,
        instruction: instruction,
        createdAt: DateTime.now(),
      ),
    ];

    if (AuthService.instance.isSignedIn) {
      FirestoreService.instance
          .addMedicine(
            name: name,
            dosage: dosage,
            type: type,
            time: time,
            instruction: instruction,
          )
          .catchError((_) => null);
    }
  }

  static void updateMedicine({
    required int id,
    required String name,
    required String dosage,
    required String type,
    required String time,
    required String instruction,
  }) {
    String? targetDocId;
    medicines.value = medicines.value.map((medicine) {
      if (medicine.id == id) {
        targetDocId = medicine.docId;
        return Medicine(
          id: medicine.id,
          docId: medicine.docId,
          name: name,
          dosage: dosage,
          type: type,
          time: time,
          instruction: instruction,
          createdAt: medicine.createdAt,
          taken: medicine.taken,
        );
      }
      return medicine;
    }).toList();

    if (AuthService.instance.isSignedIn && targetDocId != null) {
      FirestoreService.instance
          .updateMedicine(
            docId: targetDocId!,
            name: name,
            dosage: dosage,
            type: type,
            time: time,
            instruction: instruction,
          )
          .catchError((_) {});
    }
  }

  static void deleteMedicine(int id) {
    final match = medicines.value.where((m) => m.id == id).toList();
    final docId = match.isNotEmpty ? match.first.docId : null;

    medicines.value = medicines.value
        .where((medicine) => medicine.id != id)
        .toList();

    if (AuthService.instance.isSignedIn && docId != null) {
      FirestoreService.instance.deleteMedicine(docId).catchError((_) {});
    }
  }

  static void toggleTaken(int id) {
    String? targetDocId;
    bool nextTaken = false;
    medicines.value = medicines.value.map((medicine) {
      if (medicine.id == id) {
        targetDocId = medicine.docId;
        nextTaken = !medicine.taken;
        return Medicine(
          id: medicine.id,
          docId: medicine.docId,
          name: medicine.name,
          dosage: medicine.dosage,
          type: medicine.type,
          time: medicine.time,
          instruction: medicine.instruction,
          createdAt: medicine.createdAt,
          taken: nextTaken,
        );
      }
      return medicine;
    }).toList();

    if (AuthService.instance.isSignedIn && targetDocId != null) {
      FirestoreService.instance
          .toggleMedicineTaken(targetDocId!, nextTaken)
          .catchError((_) {});
    }
  }
}
