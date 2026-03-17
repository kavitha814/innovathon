import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/theme.dart';
import '../models/onboarding_provider.dart';

class ContactInfoScreen extends StatefulWidget {
  const ContactInfoScreen({super.key});

  @override
  State<ContactInfoScreen> createState() => _ContactInfoScreenState();
}

class _ContactInfoScreenState extends State<ContactInfoScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _buildingController = TextEditingController();
  final TextEditingController _streetController = TextEditingController();
  final TextEditingController _pincodeController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();

  bool _isFormValid = false;

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_validateForm);
    _phoneController.addListener(_validateForm);
    _buildingController.addListener(_validateForm);
    _streetController.addListener(_validateForm);
    _pincodeController.addListener(_validateForm);
    _stateController.addListener(_validateForm);
    _cityController.addListener(_validateForm);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _buildingController.dispose();
    _streetController.dispose();
    _pincodeController.dispose();
    _stateController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  void _validateForm() {
    final isValid = _nameController.text.isNotEmpty &&
        _phoneController.text.isNotEmpty &&
        _buildingController.text.isNotEmpty &&
        _streetController.text.isNotEmpty &&
        _pincodeController.text.isNotEmpty &&
        _stateController.text.isNotEmpty &&
        _cityController.text.isNotEmpty;
    if (isValid != _isFormValid) {
      setState(() {
        _isFormValid = isValid;
      });
    }
  }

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
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Contact Information',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D3139),
              ),
            ),
            const SizedBox(height: 30),

            _buildTextField(_nameController, 'Enter Your Name'),
            const SizedBox(height: 16),
            _buildTextField(_phoneController, 'Enter your mobile number',
                keyboardType: TextInputType.phone),
            const SizedBox(height: 16),
            _buildTextField(_buildingController, 'House no, Building name/door no'),
            const SizedBox(height: 16),
            _buildTextField(_streetController, 'Road name, Area/street/colony'),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                    child: _buildTextField(_pincodeController, 'Pincode\n(Required)*')),
                const SizedBox(width: 16),
                Expanded(
                  child: Container(
                    height: 56,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.location_on,
                            color: AppColors.secondary, size: 20),
                        SizedBox(width: 4),
                        Text(
                          'Live\nLocation',
                          style:
                              TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                    child: _buildTextField(_stateController, 'State\n(Required)*')),
                const SizedBox(width: 16),
                Expanded(
                    child: _buildTextField(_cityController, 'City\n(Required)*')),
              ],
            ),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: _isFormValid
                  ? () {
                      context.read<OnboardingProvider>().completeContactInfo(
                            name: _nameController.text,
                            phone: _phoneController.text,
                            bld: _buildingController.text,
                            str: _streetController.text,
                            pin: _pincodeController.text,
                            st: _stateController.text,
                            ct: _cityController.text,
                          );
                      Navigator.pop(context);
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.secondary,
                disabledBackgroundColor: Colors.grey.shade300,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
              child: const Text(
                'Submit',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint,
      {TextInputType? keyboardType}) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
        filled: true,
        fillColor: const Color(0xFFF5F7FA),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }
}
