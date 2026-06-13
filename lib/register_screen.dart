// lib/screens/register_screen.dart
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:gym/model/create_user_model.dart';
import 'package:gym/slip.dart';
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path/path.dart' as path;

import 'package:gym/classes/gendertype.dart';
import 'package:gym/classes/gymtypeoptions.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _feeController = TextEditingController();

  String? _selectedGender;
  String? _selectedMembershipType;
  String? _detectedCity;
  String? _lastRegisteredUid;

  @override
  void initState() {
    super.initState();
    _fetchUserCity();
  }

  Future<void> _fetchUserCity() async {
    try {
      final response = await http.get(Uri.parse('http://ip-api.com/json'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['status'] == 'success') {
          setState(() {
            _detectedCity = data['city'] as String?;
          });
        }
      }
    } catch (e) {
      debugPrint('Could not fetch city: $e');
    }
  }

  // Method to get cache directory without path_provider
  Future<String> _getCacheDirectoryPath() async {
    try {
      // Try using app's cache directory
      final Directory externalDir = Directory('/data/user/0/com.gym.gymtrapp/cache');
      
      if (await externalDir.exists()) {
        return externalDir.path;
      }
    } catch (e) {
      debugPrint('Cache directory error: $e');
    }
    
    // Fallback to system temp
    final directory = Directory.systemTemp;
    final appCacheDir = Directory('${directory.path}/gym_slips');
    
    if (!await appCacheDir.exists()) {
      await appCacheDir.create(recursive: true);
    }
    
    return appCacheDir.path;
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _feeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amberAccent,
      appBar: AppBar(
        backgroundColor: Colors.amberAccent,
        title: const Text('Registration'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Create New Member',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                // Full Name
                TextFormField(
                  controller: _fullNameController,
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    hintText: 'Enter full name',
                    prefixIcon: Icon(Icons.person),
                  ),
                  textCapitalization: TextCapitalization.words,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter full name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Phone Number
                TextFormField(
                  controller: _phoneController,
                  decoration: const InputDecoration(
                    labelText: 'Phone Number',
                    hintText: '03XX XXXXXXX',
                    prefixIcon: Icon(Icons.phone),
                  ),
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter phone number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Membership Type
                DropdownButtonFormField<String>(
                  initialValue: _selectedMembershipType,
                  decoration: const InputDecoration(
                    labelText: 'Membership Type',
                    hintText: 'Select Type',
                    prefixIcon: Icon(Icons.fitness_center),
                  ),
                  items: kGymTypeOptions
                      .map((type) => DropdownMenuItem(
                            value: type,
                            child: Text(type),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedMembershipType = value;
                    });
                  },
                  validator: (value) =>
                      value == null ? 'Please select membership type' : null,
                ),
                const SizedBox(height: 16),

                // Gender
                DropdownButtonFormField<String>(
                  initialValue: _selectedGender,
                  decoration: const InputDecoration(
                    labelText: 'Gender',
                    prefixIcon: Icon(Icons.wc),
                  ),
                  items: kGenderOptions
                      .map((gender) => DropdownMenuItem(
                            value: gender,
                            child: Text(gender),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedGender = value;
                    });
                  },
                  validator: (value) =>
                      value == null ? 'Please select gender' : null,
                ),
                const SizedBox(height: 16),

                // Fee
                TextFormField(
                  controller: _feeController,
                  decoration: const InputDecoration(
                    labelText: 'Fee (PKR)',
                    hintText: 'Enter amount',
                    prefixIcon: Icon(Icons.attach_money),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter fee amount';
                    }
                    if (double.tryParse(value.trim()) == null) {
                      return 'Please enter a valid number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 40),

                // Register Button
                ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      try {
                        final ref = FirebaseFirestore.instance.collection('users').doc();
                        final uid = ref.id;

                        final data = {
                          'uid': uid,
                          'fullName': _fullNameController.text.trim(),
                          'phone': _phoneController.text.trim(),
                          'membershipType': _selectedMembershipType!,
                          'gender': _selectedGender!,
                          'fee': double.parse(_feeController.text.trim()),
                          'createdAt': FieldValue.serverTimestamp(),
                          'city': _detectedCity,
                        };

                        await ref.set(data);

                        setState(() {
                          _lastRegisteredUid = uid;
                        });

                        // ignore: use_build_context_synchronously
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Member registered successfully!'),
                            backgroundColor: Colors.green,
                          ),
                        );

                        _fullNameController.clear();
                        _phoneController.clear();
                        _feeController.clear();
                        setState(() {
                          _selectedMembershipType = null;
                          _selectedGender = null;
                        });
                      } catch (e) {
                        // ignore: use_build_context_synchronously
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Error: ${e.toString()}'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'REGISTER MEMBER',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 16),

                // Share Slip Button
                ElevatedButton(
                  onPressed: _lastRegisteredUid != null
                      ? () async {
                          try {
                            // Fetch member data
                            final doc = await FirebaseFirestore.instance
                                .collection('users')
                                .doc(_lastRegisteredUid)
                                .get();

                            if (!doc.exists) {
                              throw Exception('Member not found');
                            }

                            final member = CreateUserModel.fromMap(doc.data()!);
                            final screenshotController = ScreenshotController();

                            // Show dialog
                            await showDialog(
                              // ignore: use_build_context_synchronously
                              context: context,
                              barrierDismissible: false,
                              builder: (dialogContext) => AlertDialog(
                                backgroundColor: Colors.transparent,
                                contentPadding: EdgeInsets.zero,
                                content: Screenshot(
                                  controller: screenshotController,
                                  child: SlipScreen(member: member),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(dialogContext),
                                    style: TextButton.styleFrom(
                                      foregroundColor: Colors.white,
                                      backgroundColor: Colors.grey[700],
                                    ),
                                    child: const Text('Close'),
                                  ),
                                  ElevatedButton(
                                    onPressed: () async {
                                      try {
                                        // Wait for UI to settle
                                        await Future.delayed(const Duration(milliseconds: 500));
                                        
                                        // Capture screenshot
                                        final Uint8List? imageBytes = await screenshotController.capture(
                                          pixelRatio: 3.0,
                                        );

                                        if (imageBytes == null) {
                                          throw Exception('Failed to capture slip');
                                        }

                                        // Get cache directory path
                                        final cachePath = await _getCacheDirectoryPath();
                                        
                                        // Create directory if it doesn't exist
                                        final cacheDir = Directory(cachePath);
                                        if (!await cacheDir.exists()) {
                                          await cacheDir.create(recursive: true);
                                        }

                                        // Create file path
                                        final timestamp = DateTime.now().millisecondsSinceEpoch;
                                        final filePath = path.join(cachePath, 'slip_$timestamp.png');
                                        
                                        // Write file
                                        final file = File(filePath);
                                        await file.writeAsBytes(imageBytes);

                                        // Verify file exists
                                        if (!await file.exists()) {
                                          throw Exception('Failed to save file');
                                        }

                                        debugPrint('File saved at: $filePath');

                                        // Close dialog
                                        // ignore: use_build_context_synchronously
                                        Navigator.pop(dialogContext);

                                        // Share using Files method instead of XFiles
                                        // ignore: deprecated_member_use
                                        final result = await Share.shareXFiles(
                                          [XFile(filePath)],
                                          text: 'New Member Registered!\n'
                                              'Name: ${member.fullName}\n'
                                              'Membership: ${member.membershipType}\n'
                                              'Fee: PKR ${member.fee}',
                                          subject: 'Membership Slip',
                                        );

                                        debugPrint('Share result: ${result.status}');

                                        // Cleanup
                                        Future.delayed(const Duration(seconds: 5), () {
                                          try {
                                            if (file.existsSync()) {
                                              file.deleteSync();
                                              debugPrint('Temp file cleaned up');
                                            }
                                          } catch (e) {
                                            debugPrint('Cleanup error: $e');
                                          }
                                        });

                                      } catch (e) {
                                        debugPrint('Share error: $e');
                                        // ignore: use_build_context_synchronously
                                        Navigator.pop(dialogContext);
                                        // ignore: use_build_context_synchronously
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text('Share failed: ${e.toString()}'),
                                            backgroundColor: Colors.red,
                                            duration: const Duration(seconds: 4),
                                          ),
                                        );
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.black,
                                      foregroundColor: Colors.white,
                                    ),
                                    child: const Text('Share'),
                                  ),
                                ],
                              ),
                            );
                          } catch (e) {
                            // ignore: use_build_context_synchronously
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Error: ${e.toString()}'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'SHARE SLIP',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 24),
                
              ],
            ),
          ),
        ),
      ),
    );
  }
}