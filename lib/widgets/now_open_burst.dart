import 'package:flutter/material.dart';

class NowOpenBurst extends StatelessWidget {
  const NowOpenBurst({super.key});

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: -0.15,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(40),
          boxShadow: [
            BoxShadow(
              // ignore: deprecated_member_use
              color: Colors.black.withOpacity(0.3),
              blurRadius: 15,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Text(
          'NOW OPEN!',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.normal,
            color: const Color(0xFFFFEB3B),
          ),
        ),
      ),
    );
  }
}
