import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/admin_main_screen.dart';

void main() {
  runApp(const AdminHubApp());
}

class AdminHubApp extends StatelessWidget {
  const AdminHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ServiceHub Admin',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme, // Using shared premium theme
      home: const AdminMainScreen(),
    );
  }
}
