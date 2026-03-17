import 'package:flutter/material.dart';
import '../utils/theme.dart';
import 'home_screen.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() => _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  String _selectedLanguage = 'Select';
  final List<String> _languages = ['Select', 'Tamil', 'English'];
  bool _isDropdownOpen = false;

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
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  const Text(
                    'Select Your Language',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3139),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'You can change your language\non this screen or anytime in Help',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 40),
                  const Text(
                    'Language',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3139),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Custom Dropdown
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _isDropdownOpen = !_isDropdownOpen;
                      });
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFF2D3139), width: 1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _selectedLanguage,
                            style: TextStyle(
                              fontSize: 16,
                              fontStyle: _selectedLanguage == 'Select' ? FontStyle.italic : FontStyle.normal,
                              color: _selectedLanguage == 'Select' ? Colors.grey : const Color(0xFF2D3139),
                            ),
                          ),
                          Icon(
                            _isDropdownOpen ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                            color: const Color(0xFF2D3139),
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  if (_isDropdownOpen)
                    Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        border: Border(
                          left: BorderSide(color: Color(0xFF2D3139), width: 1),
                          right: BorderSide(color: Color(0xFF2D3139), width: 1),
                          bottom: BorderSide(color: Color(0xFF2D3139), width: 1),
                        ),
                      ),
                      child: Column(
                        children: _languages.where((l) => l != 'Select').map((lang) {
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedLanguage = lang;
                                _isDropdownOpen = false;
                              });
                            },
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              decoration: const BoxDecoration(
                                border: Border(top: BorderSide(color: Color(0xFF2D3139), width: 0.5)),
                              ),
                              child: Text(
                                lang,
                                style: const TextStyle(fontSize: 16, color: Color(0xFF2D3139)),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                ],
              ),
            ),
            
            // Next Button
            Positioned(
              bottom: 40,
              right: 24,
              child: ElevatedButton(
                onPressed: _selectedLanguage == 'Select' 
                  ? null 
                  : () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => const HomeScreen()),
                        (route) => false,
                      );
                    },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondary,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: AppColors.secondary.withValues(alpha: 0.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  minimumSize: const Size(80, 40),
                ),
                child: const Text(
                  'Next',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
