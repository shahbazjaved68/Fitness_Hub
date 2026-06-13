// lib/screens/cardio.dart
import 'package:flutter/material.dart';
import 'package:gym/register_screen.dart';

class CardioScreen extends StatelessWidget {
  const CardioScreen({super.key});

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
                  'CARDIO TRAINING',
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
                  'assets/cardio.jpeg',
                  width: double.infinity,
                  height: 240,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 32),

              // Introduction paragraph
              const Text(
                'What is Cardio Training?',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                'Cardiovascular training (commonly called cardio) refers to any exercise that raises your heart rate and improves the function of your heart, lungs, and circulatory system. Typical examples include running, cycling, swimming, brisk walking, jumping rope, rowing, and high-intensity interval training (HIIT). Cardio workouts primarily use oxygen to meet energy demands and help improve aerobic capacity.',
                style: TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 28),

              // Benefits heading & list
              const Text(
                'Key Benefits of Cardio Training',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 12),

              _buildBenefitItem('Improves heart and lung health'),
              _buildBenefitItem(
                'Increases stamina and endurance for daily activities',
              ),
              _buildBenefitItem('Helps burn calories and supports fat loss'),
              _buildBenefitItem(
                'Lowers blood pressure and improves cholesterol levels',
              ),
              _buildBenefitItem(
                'Reduces risk of heart disease, diabetes, and stroke',
              ),
              _buildBenefitItem(
                'Boosts mood, reduces stress, and improves sleep quality',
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
                      'Get Your Heart Pumping – Start Cardio Today!',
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
