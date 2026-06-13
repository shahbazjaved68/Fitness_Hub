// lib/privacy_policy.dart
import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amberAccent,
      appBar: AppBar(
        backgroundColor: Colors.amberAccent,
        elevation: 2,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Privacy Policy',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontSize: 20,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitle('Privacy Policy for Fitness Hub'),
            _buildSubtitle('Last Updated: February 2, 2026'),
            const SizedBox(height: 20),
            
            _buildSectionTitle('1. Introduction'),
            _buildParagraph(
              'Welcome to Fitness Hub. We are committed to protecting your personal information and your right to privacy. This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our mobile application.',
            ),
            
            _buildSectionTitle('2. Information We Collect'),
            _buildParagraph(
              'When you register as a member of Fitness Hub, we collect the following information:',
            ),
            _buildBulletPoint('Full Name: To identify you in our system'),
            _buildBulletPoint('Phone Number: For communication and account verification'),
            _buildBulletPoint('Gender: To provide personalized fitness recommendations'),
            _buildBulletPoint('Fitness Program Type: Your selected program (Strength, Cardio, Boxing, Karate, or Yoga)'),
            _buildBulletPoint('Fee Information: Payment details for membership'),
            const SizedBox(height: 10),
            _buildParagraph('Note: We do not collect email addresses from our users.', isBold: true),
            
            _buildSectionTitle('3. How We Use Your Information'),
            _buildParagraph('We use the information we collect to:'),
            _buildBulletPoint('Process your membership registration'),
            _buildBulletPoint('Manage your account and provide customer support'),
            _buildBulletPoint('Send you important updates about your membership'),
            _buildBulletPoint('Process payments and maintain financial records'),
            _buildBulletPoint('Improve our services and develop new features'),
            _buildBulletPoint('Ensure the security and integrity of our platform'),
            
            _buildSectionTitle('4. Data Storage and Security'),
            _buildParagraph(
              'Your personal information is securely stored in Firebase database, which employs industry-standard security measures including:',
            ),
            _buildBulletPoint('Data encryption during transmission and at rest'),
            _buildBulletPoint('Regular security audits and monitoring'),
            _buildBulletPoint('Access controls and authentication mechanisms'),
            _buildBulletPoint('Secure backup systems'),
            const SizedBox(height: 10),
            _buildParagraph(
              'While we strive to protect your personal information, no method of transmission over the internet or electronic storage is 100% secure.',
            ),
            
            _buildSectionTitle('5. Information Sharing'),
            _buildParagraph(
              'We do not sell, trade, rent, or share your personal information with any third parties. Your data remains private and confidential within our system.',
            ),
            _buildParagraph(
              'However, if you wish to share payment verification information, we provide an optional feature that allows you to share payment slips directly through the app. This sharing is completely voluntary and controlled by you.',
            ),
            _buildParagraph(
              'We may only disclose your information in the following limited circumstances:',
            ),
            _buildBulletPoint('With your explicit consent for specific purposes'),
            _buildBulletPoint('To comply with legal obligations or respond to lawful requests from authorities'),
            _buildBulletPoint('To protect our rights, property, or safety, or that of our users'),
            _buildBulletPoint('With Firebase services that help us operate and secure the app'),
            
            _buildSectionTitle('6. Your Rights'),
            _buildParagraph('You have the right to:'),
            _buildBulletPoint('Access your personal information stored in our system'),
            _buildBulletPoint('Request correction of inaccurate or incomplete data'),
            _buildBulletPoint('Request deletion of your account and personal information'),
            _buildBulletPoint('Withdraw consent for data processing (where applicable)'),
            _buildBulletPoint('Lodge a complaint with relevant data protection authorities'),
            _buildBulletPoint('Control whether to share payment slips through the app'),
            
            _buildSectionTitle('7. Payment Information'),
            _buildParagraph(
              'Our payment methods are currently being updated and will be available soon. Once implemented, we will ensure secure and convenient payment options for our members. We are working to provide you with the best payment experience possible.',
            ),
            _buildParagraph(
              'Users have the option to share payment slips through the app for verification purposes. This feature is entirely optional and can be used at your discretion.',
            ),
            
            _buildSectionTitle('8. Children\'s Privacy'),
            _buildParagraph(
              'Our service is intended for users aged 13 and above. We do not knowingly collect personal information from children under 13. If you believe we have collected information from a child under 13, please contact us immediately so we can take appropriate action.',
            ),
            
            _buildSectionTitle('9. Changes to This Privacy Policy'),
            _buildParagraph(
              'We may update this Privacy Policy from time to time to reflect changes in our practices or for legal, operational, or regulatory reasons. We will notify you of any significant changes by posting the updated Privacy Policy on this page and updating the "Last Updated" date at the top.',
            ),
            _buildParagraph(
              'We encourage you to review this Privacy Policy periodically to stay informed about how we are protecting your information.',
            ),
            
            _buildSectionTitle('10. Data Retention'),
            _buildParagraph(
              'We retain your personal information for as long as your account is active or as necessary to provide you with our services. If you wish to deactivate your account or request that we no longer use your information to provide services, please contact us.',
            ),
            _buildParagraph(
              'Upon your request for account deletion, we will remove your personal information from our active databases. However, some information may be retained in our backup systems for a limited period as required by law or for legitimate business purposes.',
            ),
            
            _buildSectionTitle('11. Services Overview'),
            _buildParagraph(
              'Fitness Hub provides comprehensive information and registration services for the following fitness programs:',
            ),
            _buildBulletPoint('Strength Training: Build muscle mass, increase overall strength, and improve physical performance'),
            _buildBulletPoint('Cardio: Improve cardiovascular health, boost endurance, and enhance stamina'),
            _buildBulletPoint('Boxing: Learn professional boxing techniques, improve fitness, and develop self-defense skills'),
            _buildBulletPoint('Karate: Master martial arts disciplines, build confidence, and learn self-defense'),
            _buildBulletPoint('Yoga: Enhance flexibility, improve balance, reduce stress, and promote mental wellness'),
            
            _buildSectionTitle('12. Contact Us'),
            _buildParagraph(
              'If you have any questions, concerns, or requests regarding this Privacy Policy or your personal information, please feel free to contact us:',
            ),
            _buildBulletPoint('App Name: Fitness Hub'),
            _buildBulletPoint('Email: daniiiraja776@gmail.com'),
            const SizedBox(height: 10),
            _buildParagraph(
              'We are here to help and will respond to your inquiries as promptly as possible.',
            ),
            
            _buildSectionTitle('13. Account Deletion Request'),
            _buildParagraph(
              'If you wish to permanently delete your account and all associated personal information from our system, you can submit a deletion request by contacting us at daniiiraja776@gmail.com.',
            ),
            _buildParagraph(
              'Please include your full name and phone number registered with us in your deletion request. We will process your request within 7-14 business days and confirm once your data has been removed from our systems.',
            ),
            _buildParagraph(
              'Please note that once your account is deleted, this action cannot be undone, and you will need to register again if you wish to use our services in the future.',
            ),
            
            _buildSectionTitle('14. Consent'),
            _buildParagraph(
              'By using Fitness Hub and registering for our services, you acknowledge that you have read and understood this Privacy Policy and agree to its terms and conditions.',
            ),
            
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  static Widget _buildTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }

  static Widget _buildSubtitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );
  }

  static Widget _buildSectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }

  static Widget _buildParagraph(String text, {bool isBold = false, double fontSize = 14}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        textAlign: TextAlign.justify,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
          color: Colors.black87,
          height: 1.6,
        ),
      ),
    );
  }

  static Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '• ',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          Expanded(
            child: Text(
              text,
              textAlign: TextAlign.justify,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}