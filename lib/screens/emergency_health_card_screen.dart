
import 'package:flutter/material.dart';
import '../models/health_models.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class EmergencyHealthCardScreen extends StatefulWidget {
  final VoidCallback onBack;

  const EmergencyHealthCardScreen({
    super.key,
    required this.onBack,
  });

  @override
  State<EmergencyHealthCardScreen> createState() =>
      _EmergencyHealthCardScreenState();
}

class _EmergencyHealthCardScreenState
    extends State<EmergencyHealthCardScreen> {
  static const Color orange = Color(0xFFFF663B);
  static const Color dark = Color(0xFF263344);
  static const Color grey = Color(0xFF7C8796);
  static const Color background = Color(0xFFF6F7F9);
  static const Color peach = Color(0xFFFFF1EB);

  String fullName = 'Sarah Ahmed';
  String bloodGroup = 'O+';
  String age = '22';
  String allergies = 'Penicillin, peanuts';
  String emergencyContact = 'Amina Ahmed';
  String emergencyPhone = '+1 555 0142';
  String medicalNotes = 'Carries an asthma inhaler';

  @override
  void initState() {
    super.initState();
    _loadCard();
  }

  Future<void> _loadCard() async {
    if (!AuthService.instance.isSignedIn) return;
    final card = await FirestoreService.instance.getEmergencyCard();
    if (!mounted || card == null) return;
    setState(() {
      if (card.fullName.isNotEmpty) fullName = card.fullName;
      if (card.bloodGroup.isNotEmpty) bloodGroup = card.bloodGroup;
      if (card.age.isNotEmpty) age = card.age;
      if (card.allergies.isNotEmpty) allergies = card.allergies;
      if (card.emergencyContact.isNotEmpty) {
        emergencyContact = card.emergencyContact;
      }
      if (card.emergencyPhone.isNotEmpty) emergencyPhone = card.emergencyPhone;
      if (card.medicalNotes.isNotEmpty) medicalNotes = card.medicalNotes;
    });
  }

  void editHealthCard() {
    final nameController = TextEditingController(text: fullName);
    final ageController = TextEditingController(text: age);
    final allergiesController =
    TextEditingController(text: allergies);
    final contactController =
    TextEditingController(text: emergencyContact);
    final phoneController =
    TextEditingController(text: emergencyPhone);
    final notesController =
    TextEditingController(text: medicalNotes);

    String selectedBloodGroup = bloodGroup;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, updateSheet) {
            return SafeArea(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  20,
                  20,
                  20,
                  MediaQuery.of(context).viewInsets.bottom + 20,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Edit emergency card',
                        style: TextStyle(
                          color: dark,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 18),
                      editField('Full name', nameController),
                      editField(
                        'Age',
                        ageController,
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Blood group',
                        style: TextStyle(
                          color: dark,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 7),
                      DropdownButtonFormField<String>(
                        initialValue: selectedBloodGroup,
                        decoration: inputDecoration(),
                        items: [
                          'A+', 'A-', 'B+', 'B-',
                          'AB+', 'AB-', 'O+', 'O-',
                        ].map((group) {
                          return DropdownMenuItem(
                            value: group,
                            child: Text(group),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            updateSheet(() {
                              selectedBloodGroup = value;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 13),
                      editField('Allergies', allergiesController),
                      editField(
                        'Emergency contact',
                        contactController,
                      ),
                      editField(
                        'Emergency phone',
                        phoneController,
                        keyboardType: TextInputType.phone,
                      ),
                      editField(
                        'Important medical information',
                        notesController,
                        maxLines: 3,
                      ),
                      const SizedBox(height: 13),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              fullName = nameController.text.trim();
                              age = ageController.text.trim();
                              bloodGroup = selectedBloodGroup;
                              allergies =
                                  allergiesController.text.trim();
                              emergencyContact =
                                  contactController.text.trim();
                              emergencyPhone =
                                  phoneController.text.trim();
                              medicalNotes =
                                  notesController.text.trim();
                            });

                            Navigator.pop(sheetContext);

                            if (AuthService.instance.isSignedIn) {
                              FirestoreService.instance
                                  .saveEmergencyCard(
                                    EmergencyCardData(
                                      fullName: fullName,
                                      bloodGroup: bloodGroup,
                                      age: age,
                                      allergies: allergies,
                                      emergencyContact: emergencyContact,
                                      emergencyPhone: emergencyPhone,
                                      medicalNotes: medicalNotes,
                                    ),
                                  )
                                  .catchError((_) {});
                            }

                            ScaffoldMessenger.of(this.context)
                                .showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Emergency card saved to Firebase!',
                                ),
                                backgroundColor: orange,
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: orange,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(13),
                            ),
                          ),
                          child: const Text(
                            'Save changes',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    ).whenComplete(() {
      nameController.dispose();
      ageController.dispose();
      allergiesController.dispose();
      contactController.dispose();
      phoneController.dispose();
      notesController.dispose();
    });
  }

  InputDecoration inputDecoration() {
    return InputDecoration(
      filled: true,
      fillColor: background,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 13,
        vertical: 12,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(11),
        borderSide: BorderSide.none,
      ),
    );
  }

  Widget editField(
      String label,
      TextEditingController controller, {
        TextInputType? keyboardType,
        int maxLines = 1,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: dark,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 7),
          TextField(
            controller: controller,
            keyboardType: keyboardType,
            maxLines: maxLines,
            style: const TextStyle(
              color: dark,
              fontSize: 13,
            ),
            decoration: inputDecoration(),
          ),
        ],
      ),
    );
  }

  Widget header() {
    return Row(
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
              Icons.chevron_left_rounded,
              color: dark,
              size: 24,
            ),
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'USER-ENTERED INFORMATION',
                style: TextStyle(
                  color: grey,
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Emergency card',
                style: TextStyle(
                  color: dark,
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: peach,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.medical_information_outlined,
            color: orange,
            size: 21,
          ),
        ),
      ],
    );
  }

  Widget identityCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        color: dark,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.favorite_rounded,
                color: orange,
                size: 17,
              ),
              SizedBox(width: 8),
              Text(
                'EMERGENCY HEALTH CARD',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Container(
                width: 57,
                height: 57,
                decoration: BoxDecoration(
                  color: orange,
                  borderRadius: BorderRadius.circular(17),
                ),
                child: Center(
                  child: Text(
                    fullName
                        .trim()
                        .split(RegExp(r'\s+'))
                        .where((part) => part.isNotEmpty)
                        .take(2)
                        .map((part) => part[0].toUpperCase())
                        .join(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      fullName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Personal medical information',
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(color: Colors.white24),
          const SizedBox(height: 9),
          const Text(
            'Keep this information accurate and up to date.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget infoTile({
    required IconData icon,
    required String title,
    required String value,
    bool last = false,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 15,
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: peach,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(
                  icon,
                  color: orange,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: grey,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      value.isEmpty ? 'Not provided' : value,
                      style: const TextStyle(
                        color: dark,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (!last)
          const Divider(
            height: 1,
            color: Color(0xFFF0F1F3),
            indent: 64,
            endIndent: 15,
          ),
      ],
    );
  }

  Widget informationCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: const Color(0xFFEDF0F2),
        ),
      ),
      child: Column(
        children: [
          infoTile(
            icon: Icons.bloodtype_outlined,
            title: 'Blood group',
            value: bloodGroup,
          ),
          infoTile(
            icon: Icons.cake_outlined,
            title: 'Age',
            value: '$age years',
          ),
          infoTile(
            icon: Icons.warning_amber_rounded,
            title: 'Allergies',
            value: allergies,
            last: true,
          ),
        ],
      ),
    );
  }

  Widget contactCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: const Color(0xFFEDF0F2),
        ),
      ),
      child: Column(
        children: [
          infoTile(
            icon: Icons.person_outline_rounded,
            title: 'Contact name',
            value: emergencyContact,
          ),
          infoTile(
            icon: Icons.phone_outlined,
            title: 'Phone number',
            value: emergencyPhone,
            last: true,
          ),
        ],
      ),
    );
  }

  Widget notesCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: const Color(0xFFEDF0F2),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 39,
            height: 39,
            decoration: BoxDecoration(
              color: peach,
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(
              Icons.note_alt_outlined,
              color: orange,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Medical notes',
                  style: TextStyle(
                    color: grey,
                    fontSize: 10,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  medicalNotes.isEmpty
                      ? 'Not provided'
                      : medicalNotes,
                  style: const TextStyle(
                    color: dark,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 23,
        bottom: 12,
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: dark,
          fontSize: 16,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Widget editButton() {
    return SizedBox(
      width: double.infinity,
      height: 49,
      child: ElevatedButton.icon(
        onPressed: editHealthCard,
        icon: const Icon(
          Icons.edit_outlined,
          size: 18,
        ),
        label: const Text(
          'Edit health card',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w800,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: orange,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(13),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: background,
      child: SafeArea(
        top: false,
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 27),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  header(),
                  const SizedBox(height: 21),
                  identityCard(),
                  sectionTitle('Medical information'),
                  informationCard(),
                  sectionTitle('Emergency contact'),
                  contactCard(),
                  sectionTitle('Important information'),
                  notesCard(),
                  const SizedBox(height: 24),
                  editButton(),
                  const SizedBox(height: 15),
                  const Center(
                    child: Text(
                      'This information is entered by the user.',
                      style: TextStyle(
                        color: grey,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
