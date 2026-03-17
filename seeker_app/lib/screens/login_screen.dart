import 'package:flutter/material.dart';
import '../utils/theme.dart';
import 'otp_screen.dart';
import '../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2D3139), // Dark Charcoal
      body: Stack(
        children: [
          // Background pattern - Multiple circles as seen in image
          Positioned(
            right: -100,
            top: 20,
            child: Container(
              width: 350,
              height: 350,
              decoration: BoxDecoration(
                color: const Color(0xFF7D6353).withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            left: -30,
            top: 150,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: const Color(0xFF7D6353).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
            ),
          ),
          
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section - Tightened corner alignment
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 70, 24, 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Briefcase Icon
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.secondary,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Icon(Icons.business_center, color: Colors.white, size: 36),
                      ),
                      const SizedBox(height: 28),
                      const Text(
                        'Welcome!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 34, // Reduced size
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        'Join our community today',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16, // Reduced size
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Main Content Card
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40),
                      ),
                    ),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        children: [
                          const SizedBox(height: 20),
                          // Tabs
                          TabBar(
                            controller: _tabController,
                            labelColor: const Color(0xFF2D3139),
                            unselectedLabelColor: Colors.grey.shade400,
                            indicatorColor: AppColors.secondary,
                            indicatorSize: TabBarIndicatorSize.tab,
                            indicatorWeight: 3,
                            dividerHeight: 1,
                            dividerColor: Colors.grey.shade100,
                            labelStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                            tabs: const [
                              Tab(text: 'Phone'),
                              Tab(text: 'Email'),
                            ],
                          ),
                          const SizedBox(height: 40),
                          
                          // Name Field
                          TextField(
                            controller: _nameController,
                            decoration: InputDecoration(
                              labelText: 'Enter Your Name',
                              labelStyle: const TextStyle(color: Colors.grey, fontSize: 13),
                              filled: false,
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(color: AppColors.secondary),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(color: AppColors.secondary, width: 2),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          
                          // Phone Number Field
                          TextField(
                            controller: _phoneController,
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                              hintText: 'Enter Phone Number',
                              hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
                              filled: true,
                              fillColor: const Color(0xFFF5F7FA),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                          const SizedBox(height: 60),
                          
                          // Signup Button
                          ElevatedButton(
                            onPressed: () async {
                              if (_phoneController.text.isNotEmpty) {
                                try {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Sending OTP...')),
                                  );
                                  await AuthService.verifyPhoneNumber(
                                    phoneNumber: _phoneController.text,
                                    onCodeSent: (verificationId) {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => OtpScreen(
                                            name: _nameController.text,
                                            phoneNumber: _phoneController.text,
                                            verificationId: verificationId,
                                          ),
                                        ),
                                      );
                                    },
                                    onError: (e) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text('Error: ${e.message}')),
                                      );
                                    },
                                  );
                                } catch (e) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Error: $e')),
                                  );
                                }
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Please enter a phone number')),
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.secondary,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              minimumSize: const Size(double.infinity, 60),
                            ),
                            child: const Text(
                              'Signup with Phone',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                          
                          const SizedBox(height: 24),
                          const Text(
                            'By signing up, you agree to our Terms & Privacy Policy',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey, fontSize: 13),
                          ),
                          const SizedBox(height: 40),
                          
                          // Bottom Login link
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text('Already have an account? ', style: TextStyle(color: Colors.grey, fontSize: 14)),
                              GestureDetector(
                                onTap: () {},
                                child: const Text(
                                  'Login',
                                  style: TextStyle(
                                    color: AppColors.secondary,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
