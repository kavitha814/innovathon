import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../utils/theme.dart';
import '../models/onboarding_provider.dart';
import '../services/storage_service.dart';
import '../services/auth_service.dart';
import 'dashboard_screen.dart';

class ServiceSelectionScreen extends StatefulWidget {
  final String category;

  const ServiceSelectionScreen({super.key, required this.category});

  @override
  State<ServiceSelectionScreen> createState() => _ServiceSelectionScreenState();
}

class _ServiceSelectionScreenState extends State<ServiceSelectionScreen> {
  final Map<String, List<Map<String, String>>> subServices = {
    'Repair Tech': [
      {'name': 'Fan Installation', 'image': 'assets/images/sub_services/fan_installation.png'},
      {'name': 'AC Services', 'image': 'assets/images/sub_services/ac_service.png'},
      {'name': 'Refrigerator Services', 'image': 'assets/images/sub_services/refrigerator_repair.png'},
      {'name': 'Washing machine', 'image': 'assets/images/sub_services/washing_machine_repair.png'},
      {'name': 'Mixer & Grinder', 'image': 'assets/images/sub_services/mixer_grinder_repair.png'},
      {'name': 'Computer Services', 'image': 'assets/images/sub_services/computer_service.png'},
    ],
    'Mechanic': [
      {'name': 'Two-wheeler services', 'image': 'assets/images/sub_services/two_wheeler_service.png'},
      {'name': 'Car services', 'image': 'assets/images/sub_services/car_service.png'},
      {'name': 'Lorry services', 'image': 'assets/images/sub_services/lorry_service.png'},
      {'name': 'Van services', 'image': 'assets/images/sub_services/van_service.png'},
      {'name': 'Cycle services', 'image': 'assets/images/sub_services/cycle_service.png'},
      {'name': 'Others', 'image': 'assets/images/mechanic.png'},
    ],
    'Plumber': [
      {'name': 'Leak Repair', 'image': 'assets/images/sub_services/leak_repair.png'},
      {'name': 'Pipe Fitting', 'image': 'assets/images/sub_services/pipe_fitting.png'},
      {'name': 'Taps & Bathroom', 'image': 'assets/images/sub_services/bathroom_fixtures.png'},
      {'name': 'Drainage Fix', 'image': 'assets/images/sub_services/drainage_fix.png'},
    ],
    'Painters': [
      {'name': 'House Painting', 'image': 'assets/images/sub_services/house_painting.png'},
      {'name': 'Wall Designing', 'image': 'assets/images/sub_services/wall_designing.png'},
      {'name': 'Commercial Painting', 'image': 'assets/images/painter.png'},
      {'name': 'Furniture Painting', 'image': 'assets/images/painter.png'},
      {'name': 'Vehicle Painting', 'image': 'assets/images/painter.png'},
      {'name': 'External Painting', 'image': 'assets/images/painter.png'},
    ],
    'Home Clean': [
      {'name': 'Home cleaning', 'image': 'assets/images/home_clean.png'},
      {'name': 'Commercial cleaning', 'image': 'assets/images/home_clean.png'},
      {'name': 'Drainage cleaning', 'image': 'assets/images/home_clean.png'},
      {'name': 'Garden cleaning', 'image': 'assets/images/home_clean.png'},
      {'name': 'Other cleaning', 'image': 'assets/images/home_clean.png'},
    ],
    'Electrician': [
      {'name': 'Full House Wiring', 'image': 'assets/images/electrician.png'},
      {'name': 'Switch Setup', 'image': 'assets/images/electrician.png'},
      {'name': 'Short Circuit Fix', 'image': 'assets/images/electrician.png'},
      {'name': 'Appliance Install', 'image': 'assets/images/electrician.png'},
    ],
  };

  final Set<String> _selectedServices = {};
  bool _isSubmitting = false;

  Future<void> _submitData() async {
    final onboardingProvider = context.read<OnboardingProvider>();
    
    if (_selectedServices.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select at least one service')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      // 1. Upload Images
      String? profileUrl;
      String? licenseUrl;
      String? aadhaarUrl;

      if (onboardingProvider.profilePhoto != null) {
        profileUrl = await StorageService.uploadImage(onboardingProvider.profilePhoto!, 'profile_photos');
      }
      if (onboardingProvider.licenseImage != null) {
        licenseUrl = await StorageService.uploadImage(onboardingProvider.licenseImage!, 'license_images');
      }
      if (onboardingProvider.aadhaarImage != null) {
        aadhaarUrl = await StorageService.uploadImage(onboardingProvider.aadhaarImage!, 'aadhaar_images');
      }

      // 2. Prepare Data
      final providerData = {
        'fullName': onboardingProvider.fullName,
        'phoneNumber': AuthService.currentUser?.phoneNumber ?? onboardingProvider.phoneNumber,
        'email': onboardingProvider.email,
        'profession': widget.category,
        'services': _selectedServices.toList(),
        'address': {
          'building': onboardingProvider.building,
          'street': onboardingProvider.street,
          'pincode': onboardingProvider.pincode,
          'state': onboardingProvider.state,
          'city': onboardingProvider.city,
        },
        'verification': {
          'licenseNumber': onboardingProvider.licenseNumber,
          'licenseImageUrl': licenseUrl,
          'aadhaarNumber': onboardingProvider.aadhaarNumber,
          'aadhaarImageUrl': aadhaarUrl,
        },
        'profilePhotoUrl': profileUrl,
        'status': 'pending',
        'isAvailable': true,
        'rating': 5.0,
        'totalJobs': 0,
        'createdAt': FieldValue.serverTimestamp(),
      };

      // 3. Save to Firestore
      await FirebaseFirestore.instance
          .collection('providers')
          .doc(AuthService.currentUser?.uid)
          .set(providerData);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile submitted successfully!')),
        );
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const DashboardScreen()),
          (route) => false,
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final services = subServices[widget.category] ?? [];
    final categoryLabel = widget.category == 'Repair Tech' ? 'Repair works' : 
                         widget.category == 'Painters' ? 'Painting works' :
                         widget.category == 'Home Clean' ? 'Cleaning works' :
                         '${widget.category} works';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.secondary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          categoryLabel,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white.withOpacity(0.5)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Icon(Icons.location_on_outlined, color: Colors.white, size: 18),
                  SizedBox(width: 4),
                  Text(
                    'Chennai',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(24.0),
            child: Text(
              'Select the services you provide!',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D3139),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: services.length,
              itemBuilder: (context, index) {
                final service = services[index];
                final isSelected = _selectedServices.contains(service['name']);
                
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          _selectedServices.remove(service['name']);
                        } else {
                          _selectedServices.add(service['name']!);
                        }
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F7FA),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected ? AppColors.secondary : Colors.grey.shade300,
                          width: 1.0,
                        ),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              service['image']!,
                              width: 80,
                              height: 60,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Container(
                                width: 80,
                                height: 60,
                                color: Colors.grey.shade200,
                                child: const Icon(Icons.image, color: Colors.grey),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              service['name']!,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2D3139),
                              ),
                            ),
                          ),
                          Checkbox(
                            value: isSelected,
                            onChanged: (value) {
                              setState(() {
                                if (value == true) {
                                  _selectedServices.add(service['name']!);
                                } else {
                                  _selectedServices.remove(service['name']);
                                }
                              });
                            },
                            activeColor: AppColors.secondary,
                            // checkColor: Colors.white, // Removed as per instruction
                            side: const BorderSide(color: Colors.grey, width: 2),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24.0),
            child: Center(
              child: SizedBox(
                width: 120,
                height: 44,
                child: ElevatedButton(
                  onPressed: _isSubmitting ? null : _submitData,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondary,
                    disabledBackgroundColor: Colors.grey.shade300,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                  ),
                  child: _isSubmitting 
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        'SUBMIT',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1),
                      ),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.secondary,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home, 'Home', true),
                _buildNavItem(Icons.shopping_cart_outlined, 'Shopping', false),
                _buildNavItem(Icons.calendar_month_outlined, 'Booking', false),
                _buildNavItem(Icons.person_outline, 'Profile', false),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isSelected) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          color: isSelected ? Colors.white : Colors.white.withOpacity(0.6),
          size: 24,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white.withOpacity(0.6),
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
