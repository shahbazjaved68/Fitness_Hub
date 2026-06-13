// lib/screens/main_screen.dart
import 'package:flutter/material.dart';
import 'package:gym/widgets/custom_appbar.dart';
import 'package:gym/widgets/custom_bottom_nav_bar.dart';
//import 'package:gym/widgets/simple_nav_bar.dart'; // ← Import the new simple nav bar

// Import your screen files
import 'strength_screen.dart';
import 'cardio_screen.dart';
import 'boxing_screen.dart';
import 'karate_screen.dart';
import 'yoga_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final _pageController = PageController(initialPage: 0);
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNavTap(int index) {
    setState(() {
      _currentIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            children: const [
              StrengthScreen(),
              CardioScreen(),
              BoxingScreen(),
              KarateScreen(),
              YogaScreen(),
            ],
          ),
          // Simple navigation bar positioned above the bottom
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SimpleNavBar(
              currentIndex: _currentIndex,
              onTap: _onNavTap,
            ),
          ),
        ],
      ),
    );
  }
}