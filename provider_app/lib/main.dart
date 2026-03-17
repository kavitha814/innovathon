import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/onboarding_provider.dart';
import 'utils/theme.dart';
import 'screens/login_screen.dart';

import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint("Firebase initialization failed: $e");
  }
  runApp(
    ChangeNotifierProvider(
      create: (context) => OnboardingProvider(),
      child: const ProviderApp(),
    ),
  );
}

class ProviderApp extends StatelessWidget {
  const ProviderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ServiceHub Provider',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const ProviderLoginScreen(),
    );
  }
}
