// lib/screens/karate_screen.dart
import 'package:flutter/material.dart';
import 'package:gym/register_screen.dart';

class KarateScreen extends StatelessWidget {
  const KarateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amberAccent, // light energetic red/orange tone
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with bold title
              Center(
                child: Text(
                  'KARATE TRAINING',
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
                  'assets/karata.jpeg', // replace with your actual asset
                  width: double.infinity,
                  height: 240,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 32),

              // Introduction paragraph
              const Text(
                'What is Karate?',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                'Karate is a traditional Japanese martial art that originated in Okinawa. The word "karate" means "empty hand," referring to fighting without weapons. It combines powerful strikes (punches, kicks, knee/elbow strikes), blocks, kata (forms/patterns), and kumite (sparring). Developed from indigenous Okinawan fighting styles (te) and influenced by Chinese martial arts, modern karate emphasizes discipline, respect, and self-improvement alongside self-defense skills.',
                style: TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 28),

              // Benefits heading & list
              const Text(
                'Key Benefits of Karate Training',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 12),

              _buildBenefitItem('Builds full-body strength, speed, and coordination'),
              _buildBenefitItem('Improves cardiovascular fitness and stamina'),
              _buildBenefitItem('Teaches practical self-defense skills'),
              _buildBenefitItem('Develops discipline, focus, and mental toughness'),
              _buildBenefitItem('Boosts confidence and self-esteem'),
              _buildBenefitItem('Enhances balance, reflexes, and agility'),
              _buildBenefitItem('Promotes respect, humility, and stress relief'),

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
                      'Unleash Your Power – Start Karate Today!',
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