
import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onOpenWater;
  final VoidCallback onOpenMedicine;
  final VoidCallback onOpenSteps;
  final VoidCallback onOpenSleep;
  final VoidCallback onOpenWorkouts;

  const NotificationsScreen({
    super.key,
    required this.onBack,
    required this.onOpenWater,
    required this.onOpenMedicine,
    required this.onOpenSteps,
    required this.onOpenSleep,
    required this.onOpenWorkouts,
  });

  @override
  State<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  static const Color orange = Color(0xFFFF663B);
  static const Color dark = Color(0xFF263344);
  static const Color grey = Color(0xFF84909D);
  static const Color background = Color(0xFFF7F8FA);
  static const Color peach = Color(0xFFFFF1EB);

  bool showUnreadOnly = false;

  late List<_HealthNotification> notifications;

  @override
  void initState() {
    super.initState();

    notifications = [
      _HealthNotification(
        id: 1,
        title: 'Time to hydrate',
        message: 'A little water break will keep you refreshed.',
        time: '10 min ago',
        icon: Icons.water_drop_outlined,
        type: 'water',
        unread: true,
      ),
      _HealthNotification(
        id: 2,
        title: 'Medicine reminder',
        message: 'Remember to take your scheduled medicine.',
        time: '35 min ago',
        icon: Icons.medication_outlined,
        type: 'medicine',
        unread: true,
      ),
      _HealthNotification(
        id: 3,
        title: 'Almost at your step goal',
        message: 'You are making great progress today. Keep moving!',
        time: '1 hour ago',
        icon: Icons.directions_walk_rounded,
        type: 'steps',
        unread: true,
      ),
      _HealthNotification(
        id: 4,
        title: 'Sleep well tonight',
        message: 'A consistent bedtime helps build healthy habits.',
        time: 'Yesterday',
        icon: Icons.nightlight_round,
        type: 'sleep',
        unread: false,
      ),
      _HealthNotification(
        id: 5,
        title: 'Workout motivation',
        message: 'A short workout can make a big difference.',
        time: 'Yesterday',
        icon: Icons.fitness_center_rounded,
        type: 'workout',
        unread: false,
      ),
      _HealthNotification(
        id: 6,
        title: 'Daily movement reminder',
        message: 'Take a few minutes to stretch and walk.',
        time: '2 days ago',
        icon: Icons.favorite_outline_rounded,
        type: 'steps',
        unread: false,
      ),
    ];
  }

  int get unreadCount =>
      notifications.where((item) => item.unread).length;

  List<_HealthNotification> get visibleNotifications {
    if (showUnreadOnly) {
      return notifications.where((item) => item.unread).toList();
    }
    return notifications;
  }

  void markAllAsRead() {
    setState(() {
      for (final item in notifications) {
        item.unread = false;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All notifications marked as read.'),
        backgroundColor: orange,
      ),
    );
  }

  void markAsRead(_HealthNotification item) {
    setState(() {
      item.unread = false;
    });
  }

  void deleteNotification(_HealthNotification item) {
    setState(() {
      notifications.removeWhere(
            (notification) => notification.id == item.id,
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Notification removed.'),
        backgroundColor: orange,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void clearAll() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: const Text(
            'Clear notifications?',
            style: TextStyle(
              color: dark,
              fontWeight: FontWeight.w800,
            ),
          ),
          content: const Text(
            'This will remove all notifications from the list.',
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
                setState(() {
                  notifications.clear();
                });
              },
              child: const Text(
                'Clear all',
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

  void openNotification(_HealthNotification item) {
    markAsRead(item);

    switch (item.type) {
      case 'water':
        widget.onOpenWater();
        break;
      case 'medicine':
        widget.onOpenMedicine();
        break;
      case 'steps':
        widget.onOpenSteps();
        break;
      case 'sleep':
        widget.onOpenSleep();
        break;
      case 'workout':
        widget.onOpenWorkouts();
        break;
    }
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
                'STAY IN THE LOOP',
                style: TextStyle(
                  color: grey,
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'Notifications',
                style: TextStyle(
                  color: dark,
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
        PopupMenuButton<String>(
          color: Colors.white,
          icon: const Icon(
            Icons.more_vert_rounded,
            color: dark,
          ),
          onSelected: (value) {
            if (value == 'read') {
              markAllAsRead();
            } else if (value == 'clear') {
              clearAll();
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'read',
              child: Text('Mark all as read'),
            ),
            const PopupMenuItem(
              value: 'clear',
              child: Text('Clear all'),
            ),
          ],
        ),
      ],
    );
  }

  Widget summaryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: peach,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: const Color(0xFFFFE8DD),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.notifications_active_outlined,
              color: orange,
              size: 23,
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  unreadCount == 0
                      ? "You're all caught up!"
                      : '$unreadCount unread notifications',
                  style: const TextStyle(
                    color: dark,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Your daily health updates in one place.',
                  style: TextStyle(
                    color: grey,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget filterTabs() {
    return Row(
      children: [
        filterButton(
          label: 'All',
          selected: !showUnreadOnly,
          onTap: () {
            setState(() => showUnreadOnly = false);
          },
        ),
        const SizedBox(width: 9),
        filterButton(
          label: 'Unread ($unreadCount)',
          selected: showUnreadOnly,
          onTap: () {
            setState(() => showUnreadOnly = true);
          },
        ),
        const Spacer(),
        if (unreadCount > 0)
          TextButton(
            onPressed: markAllAsRead,
            child: const Text(
              'Mark all read',
              style: TextStyle(
                color: orange,
                fontSize: 11,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
      ],
    );
  }

  Widget filterButton({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: selected ? orange : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected
                ? orange
                : const Color(0xFFE9ECEF),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : grey,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Widget notificationTile(_HealthNotification item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Dismissible(
        key: ValueKey(item.id),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 22),
          decoration: BoxDecoration(
            color: const Color(0xFFFFE4DD),
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Icon(
            Icons.delete_outline_rounded,
            color: orange,
            size: 25,
          ),
        ),
        onDismissed: (_) => deleteNotification(item),
        child: Material(
          color: item.unread ? const Color(0xFFFFFAF7) : Colors.white,
          borderRadius: BorderRadius.circular(15),
          child: InkWell(
            onTap: () => openNotification(item),
            borderRadius: BorderRadius.circular(15),
            child: Container(
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: item.unread
                      ? const Color(0xFFFFE5D8)
                      : const Color(0xFFEEF0F2),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: peach,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      item.icon,
                      color: orange,
                      size: 21,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                item.title,
                                style: const TextStyle(
                                  color: dark,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            if (item.unread)
                              Container(
                                width: 7,
                                height: 7,
                                decoration: const BoxDecoration(
                                  color: orange,
                                  shape: BoxShape.circle,
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item.message,
                          style: const TextStyle(
                            color: grey,
                            fontSize: 11,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 9),
                        Text(
                          item.time,
                          style: const TextStyle(
                            color: orange,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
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

  Widget emptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 48,
        horizontal: 20,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.notifications_off_outlined,
            color: orange,
            size: 43,
          ),
          const SizedBox(height: 14),
          Text(
            showUnreadOnly
                ? 'No unread notifications'
                : 'No notifications',
            style: const TextStyle(
              color: dark,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'Your health updates will appear here.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: grey,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = visibleNotifications;

    return ColoredBox(
      color: background,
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
                  const SizedBox(height: 20),
                  summaryCard(),
                  const SizedBox(height: 20),
                  filterTabs(),
                  const SizedBox(height: 14),
                  if (items.isEmpty)
                    emptyState()
                  else
                    ...items.map(notificationTile),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HealthNotification {
  final int id;
  final String title;
  final String message;
  final String time;
  final IconData icon;
  final String type;
  bool unread;

  _HealthNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.icon,
    required this.type,
    required this.unread,
  });
}
