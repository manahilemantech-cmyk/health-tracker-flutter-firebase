
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class ProfileScreen extends StatefulWidget {
  final VoidCallback? onBack;
  final VoidCallback onOpenSettings;
  final VoidCallback onOpenNotifications;
  final VoidCallback onOpenConnectedDevices;
  final VoidCallback onOpenEmergencyCard;
  final VoidCallback onOpenGoals;
  final VoidCallback? onOpenHealthCalendar;

  const ProfileScreen({
    super.key,
    this.onBack,
    required this.onOpenSettings,
    required this.onOpenNotifications,
    required this.onOpenConnectedDevices,
    required this.onOpenEmergencyCard,
    required this.onOpenGoals,
    this.onOpenHealthCalendar,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const Color orange = Color(0xFFFF663B);
  static const Color dark = Color(0xFF263344);
  static const Color grey = Color(0xFF84909D);
  static const Color bg = Color(0xFFF7F8FA);
  static const Color peach = Color(0xFFFFF2ED);

  String name = 'Sarah Ahmed';
  String email = 'sarah@example.com';
  String age = '22';
  String height = '165';
  String weight = '62';

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));

    if (parts.isEmpty || parts.first.isEmpty) {
      return 'SA';
    }

    if (parts.length == 1) {
      return parts.first[0].toUpperCase();
    }

    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  String get bmi {
    final h = double.tryParse(height);
    final w = double.tryParse(weight);

    if (h == null || w == null || h <= 0 || w <= 0) {
      return '--';
    }

    return (w / ((h / 100) * (h / 100))).toStringAsFixed(1);
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: orange,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    if (!AuthService.instance.isSignedIn) return;
    final profile = await FirestoreService.instance.getUserProfile();
    if (!mounted || profile == null) return;
    setState(() {
      if (profile.name.isNotEmpty) name = profile.name;
      if (profile.email.isNotEmpty) email = profile.email;
      age = profile.age.toString();
      height = profile.heightCm.round().toString();
      weight = profile.weightKg.round().toString();
    });
  }

  Future<void> editProfile() async {
    final result = await showModalBottomSheet<_ProfileData>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (context) {
        return _EditProfileSheet(
          name: name,
          email: email,
          age: age,
          height: height,
          weight: weight,
        );
      },
    );

    if (!mounted || result == null) return;

    setState(() {
      name = result.name;
      email = result.email;
      age = result.age;
      height = result.height;
      weight = result.weight;
    });

    if (AuthService.instance.isSignedIn) {
      await FirestoreService.instance.updateProfile(
        name: result.name,
        email: result.email,
        age: int.tryParse(result.age) ?? 22,
        heightCm: double.tryParse(result.height) ?? 165,
        weightKg: double.tryParse(result.weight) ?? 62,
      );
    }

    if (!mounted) return;
    showMessage('Profile updated successfully!');
  }

  Widget header() {
    return Container(
      padding: const EdgeInsets.only(bottom: 15),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFEDF0F2),
          ),
        ),
      ),
      child: Row(
        children: [
          InkWell(
            onTap: widget.onBack ??
                    () {
                  Navigator.of(context).maybePop();
                },
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.chevron_left_rounded,
                color: dark,
                size: 23,
              ),
            ),
          ),
          const SizedBox(width: 11),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'YOUR HEALTH SPACE',
                  style: TextStyle(
                    fontSize: 9,
                    letterSpacing: 1.5,
                    fontWeight: FontWeight.w700,
                    color: grey,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Profile',
                  style: TextStyle(
                    fontSize: 21,
                    height: 1,
                    fontWeight: FontWeight.w800,
                    color: dark,
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: widget.onOpenNotifications,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(
                    Icons.notifications_none_rounded,
                    size: 21,
                    color: dark,
                  ),
                  Positioned(
                    right: 9,
                    top: 8,
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: orange,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget profileDetails() {
    return Column(
      children: [
        Container(
          width: 74,
          height: 74,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                orange,
                Color(0xFFFFD6C4),
              ],
            ),
            borderRadius: BorderRadius.circular(23),
          ),
          child: Text(
            initials,
            style: const TextStyle(
              color: dark,
              fontSize: 25,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          name,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: dark,
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          email,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: grey,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: editProfile,
          style: OutlinedButton.styleFrom(
            foregroundColor: dark,
            backgroundColor: Colors.white,
            side: const BorderSide(
              color: Color(0xFFE9EBEE),
            ),
            minimumSize: const Size(105, 34),
            padding: const EdgeInsets.symmetric(
              horizontal: 17,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          child: const Text(
            'Edit profile',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget statItem(String value, String label) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            maxLines: 1,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: dark,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              color: grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget divider() {
    return Container(
      width: 1,
      height: 31,
      color: const Color(0xFFEDF0F2),
    );
  }

  Widget healthStats() {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 17,
        horizontal: 5,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFEDF0F2),
        ),
      ),
      child: Row(
        children: [
          statItem(age, 'Age'),
          divider(),
          statItem(height, 'cm'),
          divider(),
          statItem(weight, 'kg'),
          divider(),
          statItem(bmi, 'BMI'),
        ],
      ),
    );
  }

  Widget accountTile({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
    bool last = false,
  }) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          SizedBox(
            height: 55,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 13,
              ),
              child: Row(
                children: [
                  Container(
                    width: 33,
                    height: 33,
                    decoration: BoxDecoration(
                      color: peach,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      icon,
                      color: orange,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: dark,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    size: 21,
                    color: dark,
                  ),
                ],
              ),
            ),
          ),
          if (!last)
            const Divider(
              height: 1,
              thickness: 1,
              indent: 58,
              endIndent: 13,
              color: Color(0xFFF0F1F3),
            ),
        ],
      ),
    );
  }

  Widget accountSection() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: const Color(0xFFEEF0F2),
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(17),
        child: Column(
          children: [
            accountTile(
              title: 'Goals',
              icon: Icons.bar_chart_rounded,
              onTap: widget.onOpenGoals,
            ),
            accountTile(
              title: 'Health calendar',
              icon: Icons.calendar_month_outlined,
              onTap: widget.onOpenHealthCalendar ??
                      () => showMessage('Health calendar coming next'),
            ),
            accountTile(
              title: 'Connected devices',
              icon: Icons.watch_outlined,
              onTap: widget.onOpenConnectedDevices,
            ),
            accountTile(
              title: 'Emergency health card',
              icon: Icons.favorite_border_rounded,
              onTap: widget.onOpenEmergencyCard,
            ),
            accountTile(
              title: 'Settings',
              icon: Icons.settings_outlined,
              onTap: widget.onOpenSettings,
              last: true,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: bg,
      child: SafeArea(
        top: false,
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 15, 18, 25),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 500,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  header(),
                  const SizedBox(height: 22),
                  Center(
                    child: profileDetails(),
                  ),
                  const SizedBox(height: 23),
                  healthStats(),
                  const SizedBox(height: 26),
                  const Text(
                    'Your account',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: dark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  accountSection(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileData {
  final String name;
  final String email;
  final String age;
  final String height;
  final String weight;

  const _ProfileData({
    required this.name,
    required this.email,
    required this.age,
    required this.height,
    required this.weight,
  });
}

class _EditProfileSheet extends StatefulWidget {
  final String name;
  final String email;
  final String age;
  final String height;
  final String weight;

  const _EditProfileSheet({
    required this.name,
    required this.email,
    required this.age,
    required this.height,
    required this.weight,
  });

  @override
  State<_EditProfileSheet> createState() =>
      _EditProfileSheetState();
}

class _EditProfileSheetState extends State<_EditProfileSheet> {
  static const Color orange = Color(0xFFFF663B);
  static const Color dark = Color(0xFF263344);
  static const Color grey = Color(0xFF84909D);
  static const Color bg = Color(0xFFF7F8FA);

  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController ageController;
  late final TextEditingController heightController;
  late final TextEditingController weightController;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.name);
    emailController = TextEditingController(text: widget.email);
    ageController = TextEditingController(text: widget.age);
    heightController = TextEditingController(text: widget.height);
    weightController = TextEditingController(text: widget.weight);
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    ageController.dispose();
    heightController.dispose();
    weightController.dispose();

    super.dispose();
  }

  Widget inputField(
      String label,
      TextEditingController controller, {
        bool number = false,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: number
            ? const TextInputType.numberWithOptions(decimal: true)
            : TextInputType.text,
        textInputAction: TextInputAction.next,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: grey),
          filled: true,
          fillColor: bg,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  void saveProfile() {
    final newName = nameController.text.trim();
    final newEmail = emailController.text.trim();
    final newAge = int.tryParse(ageController.text.trim());
    final newHeight = double.tryParse(heightController.text.trim());
    final newWeight = double.tryParse(weightController.text.trim());

    if (newName.isEmpty ||
        !newEmail.contains('@') ||
        newAge == null ||
        newAge <= 0 ||
        newHeight == null ||
        newHeight <= 0 ||
        newWeight == null ||
        newWeight <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter valid profile details.'),
          backgroundColor: orange,
        ),
      );
      return;
    }

    Navigator.of(context).pop(
      _ProfileData(
        name: newName,
        email: newEmail,
        age: newAge.toString(),
        height: newHeight.toStringAsFixed(
          newHeight == newHeight.roundToDouble() ? 0 : 1,
        ),
        weight: newWeight.toStringAsFixed(
          newWeight == newWeight.roundToDouble() ? 0 : 1,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        18,
        20,
        MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFE4E6E9),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Edit Profile',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Update your personal health information.',
              style: TextStyle(
                fontSize: 12,
                color: grey,
              ),
            ),
            const SizedBox(height: 20),
            inputField('Full Name', nameController),
            inputField('Email Address', emailController),
            Row(
              children: [
                Expanded(
                  child: inputField(
                    'Age',
                    ageController,
                    number: true,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: inputField(
                    'Height (cm)',
                    heightController,
                    number: true,
                  ),
                ),
              ],
            ),
            inputField(
              'Weight (kg)',
              weightController,
              number: true,
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: saveProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: orange,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Save Changes',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
