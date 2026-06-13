// lib/screens/slip.dart
import 'package:flutter/material.dart';
import 'package:gym/model/create_user_model.dart';
import 'package:intl/intl.dart'; // for date and currency formatting

class SlipScreen extends StatelessWidget {
  final CreateUserModel member;

  const SlipScreen({
    super.key,
    required this.member,
  });

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd MMM yyyy • hh:mm a');
    final feeFormat = NumberFormat.currency(locale: 'en_PK', symbol: 'PKR ');

    return Container(
      width: 360,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF0E68C), // ancient yellow (khaki/vintage yellow)
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black, width: 1.5),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Fitness Hub',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Official Receipt',
            style: TextStyle(fontSize: 16, color: Colors.black),
          ),
          const Divider(height: 32, thickness: 1.5, color: Colors.black54),

         
          _buildRow('Name', member.fullName),
          _buildRow('Phone', member.phone),
          _buildRow('Membership', member.membershipType),
          _buildRow('Gender', member.gender),
          _buildRow('Fee Paid', feeFormat.format(member.fee)),
          _buildRow('Date', dateFormat.format(member.createdAt.toDate())),
          if (member.city != null) _buildRow('City', member.city!),

          const Divider(height: 32, thickness: 1.5, color: Colors.black54),
          const Text(
            'Thank you for joining!\nKeep this slip for reference.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.black54),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 15),
          ),
        ],
      ),
    );
  }
}