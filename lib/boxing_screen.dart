// lib/screens/boxing_screen.dart
import 'package:flutter/material.dart';
import 'package:gym/register_screen.dart';

class BoxingScreen extends StatelessWidget {
  const BoxingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amberAccent, // very light warm yellow
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with bold title
              Center(
                child: Text(
                  'BOXING TRAINING',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    letterSpacing: 1.5,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Hero image
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  'assets/boxing.jpeg',
                  width: double.infinity,
                  height: 240,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 32),

              // Introduction paragraph
              const Text(
                'What is Boxing Training?',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                'Boxing is a high-intensity combat sport and fitness activity that combines punching techniques, footwork, defensive movements, and cardiovascular conditioning. Training includes shadow boxing, heavy bag work, speed bag drills, pad work, sparring (controlled), and conditioning exercises. It develops power, speed, coordination, agility, endurance, and mental toughness while providing an excellent full-body workout.',
                style: TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 28),

              // Benefits heading & list
              const Text(
                'Key Benefits of Boxing Training',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 12),

              _buildBenefitItem(
                'Dramatic improvement in cardiovascular fitness and stamina',
              ),
              _buildBenefitItem(
                'Develops explosive power, hand-eye coordination and reflexes',
              ),
              _buildBenefitItem(
                'Burns high amount of calories (500–1000+ per hour)',
              ),
              _buildBenefitItem(
                'Builds core strength, shoulder stability and overall muscle tone',
              ),
              _buildBenefitItem(
                'Excellent stress relief and mental toughness training',
              ),
              _buildBenefitItem(
                'Improves balance, agility, timing and defensive awareness',
              ),

              const SizedBox(height: 40),

              // Call to action / footer note
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.yellow.shade700,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RegisterScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      'Step Into the Ring – Unleash Your Fighter!',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBenefitItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle, color: Colors.yellow.shade800, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
