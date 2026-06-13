import 'package:flutter/material.dart';

class FitnessLogoCircle extends StatelessWidget {
  const FitnessLogoCircle({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      height: 140,
      decoration: BoxDecoration(
        color: Colors.black,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: const Icon(
        Icons.fitness_center,
        size: 80,
        color: Colors.white,
      ),
    );
  }
}