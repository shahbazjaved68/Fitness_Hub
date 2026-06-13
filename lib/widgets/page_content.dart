// lib/widgets/page_content.dart
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

class PageContent extends StatelessWidget {
  final String title;

  const PageContent({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            _getIconForTitle(title),
            size: 100,
            // ignore: deprecated_member_use
            color: Colors.blueAccent.withOpacity(0.7),
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Content coming soon...',
            style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  IconData _getIconForTitle(String title) {
    final lower = title.toLowerCase();

    if (lower.contains('strength')) {
      return Symbols.fitness_center;
    }
    if (lower.contains('cardio')) {
      return Symbols.directions_run;
    }
    if (lower.contains('boxing')) {
      return Symbols.box_add;
    }
    if (lower.contains('yoga')) {
      return Symbols.self_care;
    }
    if (lower.contains('karate') || lower.contains('karate')) {
      return Symbols.sports_martial_arts;
    }
    if (lower.contains('home')) {
      return Symbols.home;
    }
    if (lower.contains('profile')) {
      return Symbols.person;
    }

    return Symbols.star;
  }
}