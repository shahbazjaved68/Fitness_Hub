// lib/screens/yoga_screen.dart
import 'package:flutter/material.dart';
import 'package:gym/register_screen.dart';

class YogaScreen extends StatelessWidget {
  const YogaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amberAccent, // light calming green
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with bold title
              Center(
                child: Text(
                  'YOGA PRACTICE',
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
                  'assets/yoga.jpeg', // replace with your actual asset
                  width: double.infinity,
                  height: 240,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 32),

              // Introduction paragraph
              const Text(
                'What is Yoga?',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                'Yoga is an ancient mind-body practice that originated in India, combining physical postures (asanas), controlled breathing (pranayama), and meditation. The word "yoga" means union — uniting body, mind, and spirit. It includes various styles such as Hatha, Vinyasa, Ashtanga, Yin, and Restorative, each offering different paces and focuses, from dynamic flows to deep relaxation and holding poses for several minutes.',
                style: TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 28),

              // Benefits heading & list
              const Text(
                'Key Benefits of Yoga',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 12),

              _buildBenefitItem('Improves flexibility, balance, and posture'),
              _buildBenefitItem('Builds strength and tones muscles'),
              _buildBenefitItem('Reduces stress, anxiety, and promotes mental clarity'),
              _buildBenefitItem('Enhances breathing and lung capacity'),
              _buildBenefitItem('Supports better sleep and emotional well-being'),
              _buildBenefitItem('Lowers blood pressure and improves heart health'),
              _buildBenefitItem('Increases body awareness and mindfulness'),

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
                      'Find Your Inner Peace – Start Yoga Today!',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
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
          Icon(Icons.check_circle, color: Colors.yellow.shade700, size: 24),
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