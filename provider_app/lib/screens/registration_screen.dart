import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../utils/theme.dart';
import 'dashboard_screen.dart';

class ProviderRegistrationScreen extends StatefulWidget {
  final String? initialCategory;
  const ProviderRegistrationScreen({super.key, this.initialCategory});

  @override
  State<ProviderRegistrationScreen> createState() => _ProviderRegistrationScreenState();
}

class _ProviderRegistrationScreenState extends State<ProviderRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedCategory;
  final TextEditingController _experienceController = TextEditingController();
  final TextEditingController _hourlyRateController = TextEditingController();
  File? _aadhaarImage;
  File? _certImage;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickDocument(bool isAadhaar) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        if (isAadhaar) {
          _aadhaarImage = File(image.path);
        } else {
          _certImage = File(image.path);
        }
      });
    }
  }

  final List<String> _categories = [
    'Electrician', 'Plumber', 'Appliance Repair', 'Cleaning', 'Painting', 'AC Repair'
  ];

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Complete Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Tell us more about your skills',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              DropdownButtonFormField<String>(
                initialValue: _selectedCategory,
                decoration: const InputDecoration(labelText: 'Service Category'),
                items: _categories.map((cat) => DropdownMenuItem(value: cat, child: Text(cat))).toList(),
                onChanged: (val) => setState(() => _selectedCategory = val),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _experienceController,
                decoration: const InputDecoration(labelText: 'Years of Experience'),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _hourlyRateController,
                decoration: const InputDecoration(labelText: 'Standard Hourly Rate (₹)', prefixText: '₹ '),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 32),
              const Text(
                'Verification Documents',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              _buildUploadPlaceholder(
                'Aadhar Card / Identity Proof',
                _aadhaarImage,
                () => _pickDocument(true),
              ),
              const SizedBox(height: 12),
              _buildUploadPlaceholder(
                'Profession Certification (Optional)',
                _certImage,
                () => _pickDocument(false),
              ),
              const SizedBox(height: 48),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const DashboardScreen()),
                      (route) => false,
                    );
                  }
                },
                child: const Text('Get Started'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUploadPlaceholder(String label, File? selectedFile, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(12),
          color: selectedFile != null ? Colors.green.withOpacity(0.05) : Colors.grey[50],
        ),
        child: Row(
          children: [
            Icon(
              selectedFile != null ? Icons.check_circle : Icons.cloud_upload_outlined,
              color: selectedFile != null ? Colors.green : AppColors.primary,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                selectedFile != null ? 'File selected: ${selectedFile.path.split('/').last}' : label,
                style: TextStyle(color: selectedFile != null ? Colors.green[700] : Colors.grey, fontSize: 13),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Icon(Icons.add, size: 20),
          ],
        ),
      ),
    );
  }
}
