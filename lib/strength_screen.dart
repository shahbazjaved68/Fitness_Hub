// lib/screens/strength.dart
import 'package:flutter/material.dart';
import 'package:gym/register_screen.dart';

class StrengthScreen extends StatelessWidget {
  const StrengthScreen({super.key});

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
                  'STRENGTH TRAINING',
                  style: TextStyle(
                    fontSize: 20,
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
                  'assets/strength.jpeg',
                  width: double.infinity,
                  height: 240,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 32),

              // Introduction paragraph
              const Text(
                'What is Strength Training?',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                'Strength training, also known as resistance or weight training, is a form of physical exercise that uses resistance to induce muscular contraction. This builds strength, anaerobic endurance, and muscle size. It involves making your muscles work against an external force — such as free weights, machines, resistance bands, or even your own body weight.',
                style: TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 28),

              // Benefits heading & list
              const Text(
                'Key Benefits of Strength Training',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 12),

              _buildBenefitItem('Builds lean muscle mass and increases overall strength'),
              _buildBenefitItem('Boosts metabolism — burn more calories even at rest'),
              _buildBenefitItem('Strengthens bones and reduces risk of osteoporosis'),
              _buildBenefitItem('Improves joint stability and reduces injury risk'),
              _buildBenefitItem('Enhances posture, balance, and functional daily movements'),
              _buildBenefitItem('Supports better mental health and mood through endorphin release'),

              const SizedBox(height: 40),

              // Call to action / footer note
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.yellow.shade700,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: InkWell(
                    onTap: () => Navigator.push(
                                 context,
                            MaterialPageRoute(
                              builder:
                               (context) => const RegisterScreen()),
),
                    child: const Text(
                      'Start Lifting Today – Build Your Power!',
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
          Icon(
            Icons.check_circle,
            color: Colors.yellow.shade800,
            size: 24,
          ),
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