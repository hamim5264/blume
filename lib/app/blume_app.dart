import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../ features/auth/onboarding/onboarding_screen.dart';
import '../core/theme/app_theme.dart';

class BlumeApp extends StatelessWidget {
  const BlumeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Blume',
      theme: AppTheme.light(),
      home: const OnboardingScreen(),
    );
  }
}
