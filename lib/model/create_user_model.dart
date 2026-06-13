// lib/models/create_user_model.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class CreateUserModel {
  final String uid;
  final String fullName;
  final String phone;
  final String membershipType;
  final String gender;
  final double fee;
  final Timestamp createdAt;
  final String? city;

  CreateUserModel({
    required this.uid,
    required this.fullName,
    required this.phone,
    required this.membershipType,
    required this.gender,
    required this.fee,
    required this.createdAt,
    this.city,
  });

  // For reading from Firestore
  factory CreateUserModel.fromMap(Map<String, dynamic> map) {
    return CreateUserModel(
      uid: map['uid'] as String? ?? '',
      fullName: map['fullName'] as String? ?? '',
      phone: map['phone'] as String? ?? '',
      membershipType: map['membershipType'] as String? ?? '',
      gender: map['gender'] as String? ?? '',
      fee: (map['fee'] as num?)?.toDouble() ?? 0.0,
      createdAt: map['createdAt'] as Timestamp? ?? Timestamp.now(),
      city: map['city'] as String?,
    );
  }

  // For writing to Firestore
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'fullName': fullName,
      'phone': phone,
      'membershipType': membershipType,
      'gender': gender,
      'fee': fee,
      'createdAt': createdAt,
      'city': city,
    };
  }
}