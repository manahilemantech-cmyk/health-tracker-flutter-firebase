
import 'package:flutter/material.dart';

class ConnectedDevicesScreen extends StatefulWidget {
  final VoidCallback onBack;

  const ConnectedDevicesScreen({
    super.key,
    required this.onBack,
  });

  @override
  State<ConnectedDevicesScreen> createState() =>
      _ConnectedDevicesScreenState();
}

class _ConnectedDevicesScreenState
    extends State<ConnectedDevicesScreen> {
  static const Color orange = Color(0xFFFF663B);
  static const Color dark = Color(0xFF263344);
  static const Color grey = Color(0xFF7C8796);
  static const Color background = Color(0xFFF6F7F9);
  static const Color peach = Color(0xFFFFF1EB);

  bool automaticTracking = true;
  bool watchConnected = true;
  bool bandConnected = true;
  bool bandSyncing = true;
  bool heartRateConnected = false;

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: orange,
        behavior: SnackBarBehavior.floating,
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
                'SYNC YOUR ACTIVITY',
                style: TextStyle(
                  color: grey,
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.4,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Connected devices',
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
            Icons.watch_outlined,
            color: orange,
            size: 22,
          ),
        ),
      ],
    );
  }

  Widget automaticTrackingCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: peach,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(
          color: const Color(0xFFFFE4D8),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.sync_rounded,
              color: orange,
              size: 25,
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Automatic tracking',
                  style: TextStyle(
                    color: dark,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Connect your wearable devices to keep your daily activity and health data in sync.',
                  style: TextStyle(
                    color: grey,
                    fontSize: 11,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Auto sync',
                        style: TextStyle(
                          color: dark,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Transform.scale(
                      scale: 0.8,
                      child: Switch(
                        value: automaticTracking,
                        onChanged: (value) {
                          setState(() {
                            automaticTracking = value;
                          });
                        },
                        activeThumbColor: Colors.white,
                        activeTrackColor: orange,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget sectionHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Your devices',
          style: TextStyle(
            color: dark,
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(
          '${[watchConnected, bandConnected, heartRateConnected].where((v) => v).length} connected',
          style: const TextStyle(
            color: orange,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget statusLabel({
    required String label,
    required bool connected,
    bool syncing = false,
  }) {
    final Color statusColor = syncing
        ? const Color(0xFFDA9A32)
        : connected
        ? const Color(0xFF39A579)
        : grey;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(
            color: statusColor,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: TextStyle(
            color: statusColor,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget deviceCard({
    required String name,
    required String subtitle,
    required IconData icon,
    required bool connected,
    required bool syncing,
    required VoidCallback onAction,
    required String actionLabel,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: const Color(0xFFEDF0F2),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 51,
                height: 51,
                decoration: BoxDecoration(
                  color: peach,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  icon,
                  color: orange,
                  size: 27,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        color: dark,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: grey,
                        fontSize: 10,
                      ),
                    ),
                    const SizedBox(height: 8),
                    statusLabel(
                      label: syncing
                          ? 'Syncing'
                          : connected
                          ? 'Connected'
                          : 'Not connected',
                      connected: connected,
                      syncing: syncing,
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.more_horiz_rounded,
                color: grey,
                size: 22,
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 39,
            child: connected
                ? OutlinedButton(
              onPressed: onAction,
              style: OutlinedButton.styleFrom(
                foregroundColor: orange,
                side: const BorderSide(
                  color: Color(0xFFFFD9CB),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
              ),
              child: Text(
                actionLabel,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            )
                : ElevatedButton(
              onPressed: onAction,
              style: ElevatedButton.styleFrom(
                backgroundColor: orange,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
              ),
              child: const Text(
                'Connect device',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void showDeviceOptions({
    required String name,
    required VoidCallback onDisconnect,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(22),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: dark,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 18),
                ListTile(
                  leading: const Icon(
                    Icons.link_off_rounded,
                    color: orange,
                  ),
                  title: const Text('Disconnect device'),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    onDisconnect();
                  },
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget helpCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: orange,
            size: 20,
          ),
          SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Keep your devices nearby',
                  style: TextStyle(
                    color: dark,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Make sure Bluetooth is enabled and your wearable device is charged before connecting.',
                  style: TextStyle(
                    color: grey,
                    fontSize: 11,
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

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: background,
      child: SafeArea(
        top: false,
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  header(),
                  const SizedBox(height: 21),
                  automaticTrackingCard(),
                  const SizedBox(height: 24),
                  sectionHeader(),
                  const SizedBox(height: 14),
                  deviceCard(
                    name: 'Lumora Watch S2',
                    subtitle: 'Smartwatch · Activity tracking',
                    icon: Icons.watch_rounded,
                    connected: watchConnected,
                    syncing: false,
                    actionLabel: 'Disconnect',
                    onAction: () {
                      if (watchConnected) {
                        showDeviceOptions(
                          name: 'Lumora Watch S2',
                          onDisconnect: () {
                            setState(() {
                              watchConnected = false;
                            });
                            showMessage('Watch disconnected (UI demo)');
                          },
                        );
                      } else {
                        setState(() {
                          watchConnected = true;
                        });
                        showMessage('Watch connected (UI demo)');
                      }
                    },
                  ),
                  deviceCard(
                    name: 'MoveFit Band',
                    subtitle: 'Fitness band · Steps & sleep',
                    icon: Icons.watch_outlined,
                    connected: bandConnected,
                    syncing: bandSyncing,
                    actionLabel: bandSyncing
                        ? 'Finish sync'
                        : 'Sync now',
                    onAction: () {
                      if (!bandConnected) {
                        setState(() {
                          bandConnected = true;
                          bandSyncing = true;
                        });
                        showMessage('Band connected (UI demo)');
                      } else {
                        setState(() {
                          bandSyncing = !bandSyncing;
                        });
                        showMessage(
                          bandSyncing
                              ? 'Sync started (UI demo)'
                              : 'Sync completed (UI demo)',
                        );
                      }
                    },
                  ),
                  deviceCard(
                    name: 'Heart rate device',
                    subtitle: 'Bluetooth heart rate monitor',
                    icon: Icons.favorite_border_rounded,
                    connected: heartRateConnected,
                    syncing: false,
                    actionLabel: 'Disconnect',
                    onAction: () {
                      if (heartRateConnected) {
                        setState(() {
                          heartRateConnected = false;
                        });
                        showMessage('Device disconnected (UI demo)');
                      } else {
                        setState(() {
                          heartRateConnected = true;
                        });
                        showMessage('Device connected (UI demo)');
                      }
                    },
                  ),
                  const SizedBox(height: 6),
                  helpCard(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
