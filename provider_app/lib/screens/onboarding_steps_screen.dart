import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/theme.dart';
import '../models/onboarding_provider.dart';
import 'license_verification_screen.dart';
import 'profile_photo_screen.dart';
import 'aadhaar_verification_screen.dart';
import 'contact_info_screen.dart';
import 'service_selection_screen.dart';

class OnboardingStepsScreen extends StatelessWidget {
  final String userName;
  final String selectedCategory;

  const OnboardingStepsScreen({
    super.key,
    required this.userName,
    required this.selectedCategory,
  });

  @override
  Widget build(BuildContext context) {
    bool isElectrician = selectedCategory == 'Electrician';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.secondary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'ServiceHub',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: Consumer<OnboardingProvider>(
        builder: (context, provider, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome, $userName',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D3139),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "Here's what you need to do to\nset up your account.",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView(
                  children: [
                    if (isElectrician)
                      _buildStepItem(
                        context: context,
                        title: 'TNEL Board-Front',
                        subtitle: 'Recommended next step',
                        isCompleted: provider.isLicenseVerified,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    const LicenseVerificationScreen()),
                          );
                        },
                        isRecommended: true,
                      ),
                    _buildStepItem(
                      context: context,
                      title: 'Profile photo',
                      isCompleted: provider.isProfilePhotoUploaded,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const ProfilePhotoScreen()),
                        );
                      },
                    ),
                    _buildStepItem(
                      context: context,
                      title: 'Aadhaar Card',
                      isCompleted: provider.isAadhaarVerified,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const AadhaarVerificationScreen()),
                        );
                      },
                    ),
                    _buildStepItem(
                      context: context,
                      title: 'Contact info',
                      isCompleted: provider.isContactInfoCompleted,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const ContactInfoScreen()),
                        );
                      },
                    ),
                  ],
                ),
              ),
              if (provider.isAllVerified(isElectrician))
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ServiceSelectionScreen(
                              category: selectedCategory),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 56),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),
                    child: const Text(
                      'CONTINUE',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStepItem({
    required BuildContext context,
    required String title,
    String? subtitle,
    required bool isCompleted,
    required VoidCallback onTap,
    bool isRecommended = false,
  }) {
    return Column(
      children: [
        ListTile(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          title: Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Color(0xFF2D3139),
            ),
          ),
          subtitle: subtitle != null
              ? Text(
                  subtitle,
                  style: TextStyle(
                    color: isRecommended ? Colors.cyan.shade600 : Colors.grey,
                    fontSize: 14,
                  ),
                )
              : null,
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isCompleted)
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.secondary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 18,
                  ),
                )
              else
                const SizedBox.shrink(),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
            ],
          ),
          onTap: onTap,
        ),
        const Divider(height: 1, indent: 24, endIndent: 24, color: Color(0xFFEEEEEE)),
      ],
    );
  }
}
