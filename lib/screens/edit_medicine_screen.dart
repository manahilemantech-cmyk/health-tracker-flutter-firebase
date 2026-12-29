
import 'package:flutter/material.dart';
import '../models/medicine_data.dart';

class EditMedicineScreen extends StatefulWidget {
  final Medicine medicine;
  final VoidCallback onBack;
  final VoidCallback onMedicineUpdated;

  const EditMedicineScreen({
    super.key,
    required this.medicine,
    required this.onBack,
    required this.onMedicineUpdated,
  });

  @override
  State<EditMedicineScreen> createState() =>
      _EditMedicineScreenState();
}

class _EditMedicineScreenState extends State<EditMedicineScreen> {
  static const Color orange = Color(0xFFFF663B);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7C8796);
  static const Color background = Color(0xFFF6F7F9);

  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController dosageController;
  late TextEditingController instructionController;

  late String selectedType;
  late TimeOfDay selectedTime;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(
      text: widget.medicine.name,
    );

    dosageController = TextEditingController(
      text: widget.medicine.dosage,
    );

    instructionController = TextEditingController(
      text: widget.medicine.instruction,
    );

    selectedType = widget.medicine.type;

    selectedTime = _parseTime(widget.medicine.time);
  }

  TimeOfDay _parseTime(String value) {
    try {
      final parts = value.trim().split(' ');
      final numbers = parts[0].split(':');

      int hour = int.parse(numbers[0]);
      final minute = int.parse(numbers[1]);

      final period = parts.length > 1
          ? parts[1].toUpperCase()
          : 'AM';

      if (period == 'PM' && hour != 12) {
        hour += 12;
      }

      if (period == 'AM' && hour == 12) {
        hour = 0;
      }

      return TimeOfDay(hour: hour, minute: minute);
    } catch (_) {
      return const TimeOfDay(hour: 8, minute: 0);
    }
  }

  String _formattedTime() {
    final hour = selectedTime.hourOfPeriod == 0
        ? 12
        : selectedTime.hourOfPeriod;

    final minute =
    selectedTime.minute.toString().padLeft(2, '0');

    final period =
    selectedTime.period == DayPeriod.am ? 'AM' : 'PM';

    return '${hour.toString().padLeft(2, '0')}:$minute $period';
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: selectedTime,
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

    if (!mounted) return;

    if (picked != null) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  void _saveChanges() {
    if (!_formKey.currentState!.validate()) return;

    MedicineData.updateMedicine(
      id: widget.medicine.id,
      name: nameController.text.trim(),
      dosage: dosageController.text.trim(),
      type: selectedType,
      time: _formattedTime(),
      instruction: instructionController.text.trim().isEmpty
          ? 'No special instructions'
          : instructionController.text.trim(),
    );

    widget.onMedicineUpdated();
  }

  @override
  void dispose() {
    nameController.dispose();
    dosageController.dispose();
    instructionController.dispose();
    super.dispose();
  }

  InputDecoration _decoration(
      String hint,
      IconData icon,
      ) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: orange),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: Color(0xFFE8EAEE),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: Color(0xFFE8EAEE),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: orange,
          width: 1.5,
        ),
      ),
    );
  }

  Widget _label(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Text(
        title,
        style: const TextStyle(
          color: dark,
          fontSize: 13,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        child: Form(
          key: _formKey,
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
                      'Edit medicine',
                      style: TextStyle(
                        color: dark,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.edit_note_rounded,
                    color: orange,
                    size: 28,
                  ),
                ],
              ),
              const SizedBox(height: 23),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF0E8),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.medication_outlined,
                      color: orange,
                      size: 35,
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        'Update your medicine details and schedule.',
                        style: TextStyle(
                          color: dark,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _label('Medicine name'),
              TextFormField(
                controller: nameController,
                decoration: _decoration(
                  'Medicine name',
                  Icons.medication_outlined,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter medicine name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 19),
              _label('Dosage'),
              TextFormField(
                controller: dosageController,
                decoration: _decoration(
                  'Dosage',
                  Icons.science_outlined,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter dosage';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 19),
              _label('Medicine type'),
              DropdownButtonFormField<String>(
                value: selectedType,
                decoration: _decoration(
                  'Medicine type',
                  Icons.category_outlined,
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Tablet',
                    child: Text('Tablet'),
                  ),
                  DropdownMenuItem(
                    value: 'Capsule',
                    child: Text('Capsule'),
                  ),
                  DropdownMenuItem(
                    value: 'Syrup',
                    child: Text('Syrup'),
                  ),
                  DropdownMenuItem(
                    value: 'Injection',
                    child: Text('Injection'),
                  ),
                  DropdownMenuItem(
                    value: 'Drops',
                    child: Text('Drops'),
                  ),
                  DropdownMenuItem(
                    value: 'Other',
                    child: Text('Other'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedType = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 19),
              _label('Medicine time'),
              InkWell(
                onTap: _pickTime,
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 17,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: const Color(0xFFE8EAEE),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.access_time_rounded,
                        color: orange,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _formattedTime(),
                          style: const TextStyle(
                            color: dark,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: muted,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 19),
              _label('Instructions'),
              TextFormField(
                controller: instructionController,
                maxLines: 3,
                decoration: _decoration(
                  'Instructions',
                  Icons.notes_rounded,
                ),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: _saveChanges,
                  icon: const Icon(Icons.check_rounded),
                  label: const Text(
                    'Save Changes',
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
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton(
                  onPressed: widget.onBack,
                  child: const Text('Cancel'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
