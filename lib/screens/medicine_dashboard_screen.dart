
import 'package:flutter/material.dart';
import '../models/medicine_data.dart';
import 'edit_medicine_screen.dart';

class MedicineDashboardScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onAddMedicine;

  const MedicineDashboardScreen({
    super.key,
    required this.onBack,
    required this.onAddMedicine,
  });

  @override
  State<MedicineDashboardScreen> createState() =>
      _MedicineDashboardScreenState();
}

class _MedicineDashboardScreenState extends State<MedicineDashboardScreen> {
  static const Color orange = Color(0xFFFF663B);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7C8796);
  static const Color background = Color(0xFFF6F7F9);

  void _message(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: orange,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _toggleMedicine(Medicine medicine) {
    MedicineData.toggleTaken(medicine.id);

    _message(
      medicine.taken
          ? '${medicine.name} marked as pending'
          : '${medicine.name} marked as taken',
    );
  }

  void _editMedicine(Medicine medicine) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          body: SafeArea(
            child: EditMedicineScreen(
              medicine: medicine,
              onBack: () {
                Navigator.pop(context);
              },
              onMedicineUpdated: () {
                Navigator.pop(context);
                _message('Medicine updated successfully!');
              },
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _deleteMedicine(Medicine medicine) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: const Text('Delete medicine?'),
          content: Text(
            'Are you sure you want to delete ${medicine.name}? '
                'This will remove it from your medicine schedule.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text(
                'Cancel',
                style: TextStyle(color: dark),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (!mounted || confirmed != true) return;

    MedicineData.deleteMedicine(medicine.id);

    _message('${medicine.name} deleted successfully');
  }

  Widget _summaryCard(
      String title,
      String count,
      IconData icon,
      Color color,
      ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 12),
            Text(
              count,
              style: const TextStyle(
                color: dark,
                fontSize: 24,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              title,
              style: const TextStyle(
                color: muted,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _medicineCard(Medicine medicine) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 49,
                height: 49,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1EA),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.medication_outlined,
                  color: orange,
                  size: 25,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      medicine.name,
                      style: const TextStyle(
                        color: dark,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '${medicine.dosage} · ${medicine.type}',
                      style: const TextStyle(
                        color: muted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                icon: const Icon(
                  Icons.more_vert_rounded,
                  color: dark,
                ),
                color: Colors.white,
                onSelected: (value) {
                  if (value == 'edit') {
                    _editMedicine(medicine);
                  } else if (value == 'delete') {
                    _deleteMedicine(medicine);
                  }
                },
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        Icon(
                          Icons.edit_outlined,
                          color: orange,
                          size: 19,
                        ),
                        SizedBox(width: 10),
                        Text('Edit Medicine'),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(
                          Icons.delete_outline_rounded,
                          color: Colors.red,
                          size: 19,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Delete Medicine',
                          style: TextStyle(
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 13),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 7,
              ),
              decoration: BoxDecoration(
                color: medicine.taken
                    ? const Color(0xFFE7F7F1)
                    : const Color(0xFFFFF2E8),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                medicine.taken ? 'Taken' : 'Pending',
                style: TextStyle(
                  color: medicine.taken
                      ? const Color(0xFF279C7B)
                      : orange,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          const SizedBox(height: 13),
          const Divider(height: 1),
          const SizedBox(height: 13),
          Row(
            children: [
              const Icon(
                Icons.access_time_rounded,
                size: 16,
                color: muted,
              ),
              const SizedBox(width: 6),
              Text(
                medicine.time,
                style: const TextStyle(
                  color: dark,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Flexible(
                child: Text(
                  medicine.instruction,
                  textAlign: TextAlign.end,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          SizedBox(
            width: double.infinity,
            height: 43,
            child: ElevatedButton.icon(
              onPressed: () => _toggleMedicine(medicine),
              icon: Icon(
                medicine.taken
                    ? Icons.undo_rounded
                    : Icons.check_circle_outline_rounded,
                size: 18,
              ),
              label: Text(
                medicine.taken
                    ? 'Mark as pending'
                    : 'Mark as taken',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: medicine.taken
                    ? const Color(0xFFF2F3F5)
                    : orange,
                foregroundColor: medicine.taken
                    ? dark
                    : Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<Medicine>>(
      valueListenable: MedicineData.medicines,
      builder: (context, medicines, child) {
        final takenCount =
            medicines.where((medicine) => medicine.taken).length;

        final pendingCount = medicines.length - takenCount;

        final progress = medicines.isEmpty
            ? 0.0
            : takenCount / medicines.length;

        return ColoredBox(
          color: background,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: widget.onBack,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 18,
                          color: dark,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'My medicines',
                        style: TextStyle(
                          color: dark,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.medication_outlined,
                      color: orange,
                      size: 26,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(21),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFFF8055),
                        Color(0xFFFF663B),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.medication_liquid_outlined,
                            color: Colors.white,
                          ),
                          SizedBox(width: 10),
                          Text(
                            'Today’s medicine plan',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      Text(
                        '$takenCount of ${medicines.length} taken',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 25,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        pendingCount == 0
                            ? 'All doses marked as taken'
                            : '$pendingCount dose${pendingCount == 1 ? '' : 's'} remaining',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 19),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 9,
                          backgroundColor:
                          Colors.white.withOpacity(0.3),
                          valueColor:
                          const AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '${(progress * 100).round()}% completed',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    _summaryCard(
                      'Total',
                      '${medicines.length}',
                      Icons.medication_outlined,
                      orange,
                    ),
                    const SizedBox(width: 10),
                    _summaryCard(
                      'Taken',
                      '$takenCount',
                      Icons.check_circle_outline_rounded,
                      const Color(0xFF2FA88D),
                    ),
                    const SizedBox(width: 10),
                    _summaryCard(
                      'Pending',
                      '$pendingCount',
                      Icons.schedule_rounded,
                      const Color(0xFF8D79D2),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Today’s schedule',
                      style: TextStyle(
                        color: dark,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '${medicines.length} doses',
                      style: const TextStyle(
                        color: orange,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 13),
                if (medicines.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Center(
                      child: Text(
                        'No medicines added yet',
                        style: TextStyle(color: muted),
                      ),
                    ),
                  ),
                for (final medicine in medicines)
                  _medicineCard(medicine),
                const SizedBox(height: 11),
                SizedBox(
                  width: double.infinity,
                  height: 51,
                  child: ElevatedButton.icon(
                    onPressed: widget.onAddMedicine,
                    icon: const Icon(Icons.add_rounded),
                    label: const Text(
                      'Add new medicine',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: orange,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 17),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF8F4),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        color: orange,
                        size: 21,
                      ),
                      SizedBox(width: 11),
                      Expanded(
                        child: Text(
                          'This is a demonstration medicine schedule. '
                              'Always follow your healthcare professional’s '
                              'instructions. Marking a dose as taken '
                              'does not verify that it was taken.',
                          style: TextStyle(
                            color: muted,
                            fontSize: 11,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
