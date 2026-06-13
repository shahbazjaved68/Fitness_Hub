// lib/widgets/simple_nav_bar.dart
import 'package:flutter/material.dart';

class SimpleNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const SimpleNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,           // We don't need top padding for bottom nav
      left: false,
      right: false,
      // bottom: true  ← default behavior, this is what we want
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,      // small breathing room above system bar
        ),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              // ignore: deprecated_member_use
              color: Colors.black.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavButton(
              icon: Icons.fitness_center,
              label: 'Strength',
              isSelected: currentIndex == 0,
              onTap: () => onTap(0),
            ),
            _NavButton(
              icon: Icons.directions_run,
              label: 'Cardio',
              isSelected: currentIndex == 1,
              onTap: () => onTap(1),
            ),
            _NavButton(
              icon: Icons.sports_martial_arts,
              label: 'Boxing',
              isSelected: currentIndex == 2,
              onTap: () => onTap(2),
            ),
            _NavButton(
              icon: Icons.sports_martial_arts,
              label: 'Karate',
              isSelected: currentIndex == 3,
              onTap: () => onTap(3),
            ),
            _NavButton(
              icon: Icons.self_improvement,
              label: 'Yoga',
              isSelected: currentIndex == 4,
              onTap: () => onTap(4),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavButton({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isSelected ? Colors.yellow : Colors.white,
            size: 26,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.yellow : Colors.white,
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}