
import 'package:flutter/material.dart';

class HealthBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;
  final VoidCallback onQuickAdd;

  const HealthBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
    required this.onQuickAdd,
  });

  static const Color orange = Color(0xFFFF6538);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF8A929E);

  Widget _navItem(
      IconData icon,
      String label,
      int index,
      ) {
    final selected = selectedIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () => onTabSelected(index),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 22,
              color: selected ? orange : muted,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight:
                selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? orange : muted,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        height: 70,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(
              color: Color(0xFFEEF0F3),
            ),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _navItem(
              Icons.home_outlined,
              'Home',
              0,
            ),
            _navItem(
              Icons.bar_chart_rounded,
              'Track',
              1,
            ),
            Expanded(
              child: Center(
                child: GestureDetector(
                  onTap: onQuickAdd,
                  child: Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: orange,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: orange.withValues(alpha: 0.25),
                          blurRadius: 12,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.add_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ),
              ),
            ),
            _navItem(
              Icons.show_chart_rounded,
              'Analytics',
              3,
            ),
            _navItem(
              Icons.person_outline_rounded,
              'Profile',
              4,
            ),
          ],
        ),
      ),
    );
  }
}
