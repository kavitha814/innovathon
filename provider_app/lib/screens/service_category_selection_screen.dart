import 'package:flutter/material.dart';
import '../utils/theme.dart';
import 'onboarding_steps_screen.dart';

class ServiceCategorySelectionScreen extends StatelessWidget {
  final String userName;
  const ServiceCategorySelectionScreen({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Choose How You Want to\nEarn With ServiceHub',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D3139),
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 30),
              _buildCategoryCard(
                context,
                title: 'Electric Works',
                description: 'Electrical work involves installing, repairing, and maintaining wiring and systems.',
                imageUrl: 'https://images.unsplash.com/photo-1621905251189-08b45d6a269e?q=80&w=2069&auto=format&fit=crop',
                categoryValue: 'Electrician',
              ),
              _buildCategoryCard(
                context,
                title: 'Plumbing Works',
                description: 'Plumbing involves installing, repairing pipes, fixtures, and water systems.',
                imageUrl: 'https://images.unsplash.com/photo-1581244277943-fe4a9c777189?q=80&w=2070&auto=format&fit=crop',
                categoryValue: 'Plumber',
              ),
              _buildCategoryCard(
                context,
                title: 'Technician Works',
                description: 'Technicians diagnose, repair, and maintain equipment, machinery, and systems.',
                imageUrl: 'https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?q=80&w=2070&auto=format&fit=crop',
                categoryValue: 'Appliance Repair',
                borderColor: Colors.blue.shade400,
              ),
              _buildCategoryCard(
                context,
                title: 'Painting Works',
                description: 'Painting involves surface preparation, applying paint, and finishing walls or structures.',
                imageUrl: 'https://images.unsplash.com/photo-1589939705384-5185137a7f0f?q=80&w=2070&auto=format&fit=crop',
                categoryValue: 'Painting',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCard(
    BuildContext context, {
    required String title,
    required String description,
    required String imageUrl,
    required String categoryValue,
    Color? borderColor,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => OnboardingStepsScreen(
              userName: userName,
              selectedCategory: categoryValue,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        height: 180,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: borderColor != null ? Border.all(color: borderColor, width: 3) : Border.all(color: Colors.grey.shade300, width: 2),
          image: DecorationImage(
            image: NetworkImage(imageUrl),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withValues(alpha: 0.5),
              BlendMode.darken,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
