
import 'package:flutter/material.dart';
import '../services/ai_service.dart';
import '../services/firestore_service.dart';

class SettingsScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback? onOpenNotifications;
  final VoidCallback? onOpenConnectedDevices;
  final VoidCallback? onLogout;

  const SettingsScreen({
    super.key,
    required this.onBack,
    this.onOpenNotifications,
    this.onOpenConnectedDevices,
    this.onLogout,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const Color orange = Color(0xFFFF663B);
  static const Color dark = Color(0xFF263344);
  static const Color grey = Color(0xFF84909D);
  static const Color bg = Color(0xFFF7F8FA);
  static const Color peach = Color(0xFFFFF1EB);

  bool pushNotifications = true;
  bool medicineReminders = true;
  bool waterReminders = true;
  bool workoutReminders = false;
  bool biometricLock = false;
  bool healthTips = true;

  String selectedUnit = 'Metric';
  String selectedLanguage = 'English';
  String selectedTheme = 'Light';

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: orange,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void showSelection({
    required String title,
    required List<String> options,
    required String selected,
    required ValueChanged<String> onSelected,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(23),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE3E6E9),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: dark,
                  ),
                ),
                const SizedBox(height: 15),
                ...options.map((option) {
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      option,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: dark,
                      ),
                    ),
                    trailing: option == selected
                        ? const Icon(
                      Icons.check_circle_rounded,
                      color: orange,
                    )
                        : const Icon(
                      Icons.circle_outlined,
                      color: grey,
                    ),
                    onTap: () {
                      onSelected(option);
                      Navigator.pop(sheetContext);
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  void showLogoutDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: const Text(
            'Log out?',
            style: TextStyle(
              color: dark,
              fontWeight: FontWeight.w800,
            ),
          ),
          content: const Text(
            'Are you sure you want to log out of Lumora Health?',
            style: TextStyle(
              color: grey,
              fontSize: 13,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(
                'Cancel',
                style: TextStyle(color: dark),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                if (widget.onLogout != null) {
                  widget.onLogout!();
                } else {
                  showMessage('Logout will be connected later.');
                }
              },
              child: const Text(
                'Log out',
                style: TextStyle(
                  color: orange,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget header() {
    return Row(
      children: [
        InkWell(
          onTap: widget.onBack,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: 39,
            height: 39,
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
                'PERSONALIZE YOUR SPACE',
                style: TextStyle(
                  color: grey,
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.4,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'Settings',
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
          width: 39,
          height: 39,
          decoration: BoxDecoration(
            color: peach,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.settings_outlined,
            color: orange,
            size: 21,
          ),
        ),
      ],
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 23,
        bottom: 11,
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: dark,
          fontSize: 15,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Widget settingContainer(List<Widget> children) {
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
        child: Column(children: children),
      ),
    );
  }

  Widget tileDivider() {
    return const Divider(
      height: 1,
      thickness: 1,
      indent: 57,
      endIndent: 13,
      color: Color(0xFFF0F1F3),
    );
  }

  Widget iconBox(IconData icon) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: peach,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(
        icon,
        color: orange,
        size: 18,
      ),
    );
  }

  Widget navigationTile({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
    String? subtitle,
    String? value,
    bool last = false,
  }) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 12,
            ),
            child: Row(
              children: [
                iconBox(icon),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: dark,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            color: grey,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (value != null)
                  Text(
                    value,
                    style: const TextStyle(
                      color: grey,
                      fontSize: 11,
                    ),
                  ),
                const SizedBox(width: 6),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: grey,
                  size: 19,
                ),
              ],
            ),
          ),
        ),
        if (!last) tileDivider(),
      ],
    );
  }

  Widget switchTile({
    required String title,
    required IconData icon,
    required bool value,
    required ValueChanged<bool> onChanged,
    String? subtitle,
    bool last = false,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 13,
            vertical: 10,
          ),
          child: Row(
            children: [
              iconBox(icon),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: dark,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: grey,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Switch(
                value: value,
                onChanged: onChanged,
                activeThumbColor: Colors.white,
                activeTrackColor: orange,
                inactiveTrackColor:
                const Color(0xFFE1E5E9),
                inactiveThumbColor: Colors.white,
              ),
            ],
          ),
        ),
        if (!last) tileDivider(),
      ],
    );
  }

  Widget notificationsSection() {
    return settingContainer([
      navigationTile(
        title: 'Notifications',
        icon: Icons.notifications_none_rounded,
        subtitle: 'View your health alerts',
        onTap: widget.onOpenNotifications ??
                () => showMessage(
              'Notifications screen coming next!',
            ),
      ),
      switchTile(
        title: 'Push notifications',
        icon: Icons.notifications_active_outlined,
        value: pushNotifications,
        onChanged: (value) {
          setState(() => pushNotifications = value);
        },
      ),
      switchTile(
        title: 'Medicine reminders',
        icon: Icons.medication_outlined,
        value: medicineReminders,
        onChanged: (value) {
          setState(() => medicineReminders = value);
        },
      ),
      switchTile(
        title: 'Water reminders',
        icon: Icons.water_drop_outlined,
        value: waterReminders,
        onChanged: (value) {
          setState(() => waterReminders = value);
        },
      ),
      switchTile(
        title: 'Workout reminders',
        icon: Icons.fitness_center_outlined,
        value: workoutReminders,
        onChanged: (value) {
          setState(() => workoutReminders = value);
        },
        last: true,
      ),
    ]);
  }

  Widget preferencesSection() {
    return settingContainer([
      navigationTile(
        title: 'Measurement units',
        icon: Icons.straighten_rounded,
        value: selectedUnit,
        onTap: () {
          showSelection(
            title: 'Measurement units',
            options: ['Metric', 'Imperial'],
            selected: selectedUnit,
            onSelected: (value) {
              setState(() => selectedUnit = value);
            },
          );
        },
      ),
      navigationTile(
        title: 'Language',
        icon: Icons.language_rounded,
        value: selectedLanguage,
        onTap: () {
          showSelection(
            title: 'Language',
            options: ['English', 'Urdu'],
            selected: selectedLanguage,
            onSelected: (value) {
              setState(() => selectedLanguage = value);
            },
          );
        },
      ),
      navigationTile(
        title: 'App appearance',
        icon: Icons.palette_outlined,
        value: selectedTheme,
        onTap: () {
          showSelection(
            title: 'App appearance',
            options: ['Light', 'Dark', 'System'],
            selected: selectedTheme,
            onSelected: (value) {
              setState(() => selectedTheme = value);
            },
          );
        },
        last: true,
      ),
    ]);
  }

  Future<void> _configureGeminiKey() async {
    final existing = await AiService.instance.getApiKey();
    if (!mounted) return;
    final controller = TextEditingController(text: existing);

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('AI Assistant (Gemini Key)'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Stored locally on your device for AI meal scanning, nutrition estimates, and weekly insights.',
              style: TextStyle(fontSize: 12, color: grey),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              obscureText: true,
              decoration: const InputDecoration(
                hintText: 'Paste Gemini API key (AIza...)',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: orange,
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              await AiService.instance.setRuntimeApiKey(controller.text);
              if (!dialogContext.mounted) return;
              Navigator.pop(dialogContext);
              showMessage('AI Assistant key updated!');
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _syncSettings() {
    FirestoreService.instance.updateSettings({
      'pushNotifications': pushNotifications,
      'medicineReminders': medicineReminders,
      'waterReminders': waterReminders,
      'workoutReminders': workoutReminders,
      'biometricLock': biometricLock,
      'healthTips': healthTips,
      'unit': selectedUnit,
      'language': selectedLanguage,
      'theme': selectedTheme,
    }).catchError((_) {});
  }

  Widget privacySection() {
    return settingContainer([
      navigationTile(
        title: 'AI Assistant (Gemini API Key)',
        icon: Icons.auto_awesome_rounded,
        onTap: _configureGeminiKey,
      ),
      switchTile(
        title: 'Biometric lock',
        icon: Icons.fingerprint_rounded,
        subtitle: 'Extra protection for your account',
        value: biometricLock,
        onChanged: (value) {
          setState(() => biometricLock = value);
          _syncSettings();
        },
      ),
      switchTile(
        title: 'Health tips',
        icon: Icons.favorite_outline_rounded,
        subtitle: 'Receive wellness suggestions',
        value: healthTips,
        onChanged: (value) {
          setState(() => healthTips = value);
          _syncSettings();
        },
      ),
      navigationTile(
        title: 'Connected devices',
        icon: Icons.watch_outlined,
        onTap: widget.onOpenConnectedDevices ??
                () => showMessage(
              'Connected Devices screen coming next!',
            ),
        last: true,
      ),
    ]);
  }

  Widget logoutButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton.icon(
        onPressed: showLogoutDialog,
        icon: const Icon(
          Icons.logout_rounded,
          size: 19,
        ),
        label: const Text(
          'Log out',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 13,
          ),
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: orange,
          backgroundColor: Colors.white,
          side: const BorderSide(
            color: Color(0xFFFFD9CB),
          ),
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
      color: bg,
      child: SafeArea(
        top: false,
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 25),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  header(),
                  sectionTitle('Notifications & reminders'),
                  notificationsSection(),
                  sectionTitle('App preferences'),
                  preferencesSection(),
                  sectionTitle('Privacy & devices'),
                  privacySection(),
                  const SizedBox(height: 25),
                  logoutButton(),
                  const SizedBox(height: 18),
                  const Center(
                    child: Text(
                      'Lumora Health  •  Version 1.0.0',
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
