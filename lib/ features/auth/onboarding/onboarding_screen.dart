import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../home/data/home_repository.dart';
import '../../home/home_screen.dart';
import '../../reflection/daily_reflection_screen.dart';
import '../controller/auth_controller.dart';
import '../../mood/setup/mood_setup_screen.dart';
import '../data/supabase_profile_service.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  StreamSubscription<AuthState>? _authSubscription;

  @override
  void initState() {
    super.initState();
    debugPrint('🟢 Onboarding initState');

    _checkExistingSession();
    _listenToAuthChanges();
  }

  Future<void> _checkExistingSession() async {
    final session = Supabase.instance.client.auth.currentSession;

    if (session == null) {
      debugPrint('❌ No session found');
      return;
    }

    debugPrint('🔐 Existing session found');
    await _routeAfterLogin();
  }

  void _listenToAuthChanges() {
    _authSubscription =
        Supabase.instance.client.auth.onAuthStateChange.listen((data) async {
      if (data.event == AuthChangeEvent.signedIn) {
        debugPrint('✅ Signed in detected');
        await _routeAfterLogin();
      }
    });
  }

  Future<void> _routeAfterLogin() async {
    if (!mounted) return;

    final profileService = SupabaseProfileService();
    final homeRepo = HomeRepository();

    final onboarded = await profileService.isOnboarded();

    if (!mounted) return;

    if (!onboarded) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MoodSetupScreen()),
      );
      return;
    }

    final todayData = await homeRepo.fetchTodayData();

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => todayData == null
            ? const DailyReflectionScreen()
            : const HomeScreen(),
      ),
    );
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              const Spacer(),
              SizedBox(
                height: 220,
                child: Lottie.asset(
                  'assets/animations/blum_happy.json',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 32),
              Text(
                'BLUME',
                style: AppTextStyles.title.copyWith(
                  fontSize: 36,
                  color: AppColors.accentMuted,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'grow gently, every day',
                style: AppTextStyles.subtitle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Text(
                'A soft place for your daily focus\nand quiet reflection.',
                style: AppTextStyles.body.copyWith(
                  fontSize: 15,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              _GoogleButton(
                onTap: () async {
                  debugPrint('🔐 Starting Google Sign-In');
                  await ref.read(authControllerProvider).signInWithGoogle();
                },
              ),
              const SizedBox(height: 16),
              Text(
                'No spam. No pressure. Just you.',
                style: AppTextStyles.subtitle.copyWith(fontSize: 13),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _GoogleButton extends StatelessWidget {
  final VoidCallback onTap;

  const _GoogleButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              'https://developers.google.com/identity/images/g-logo.png',
              height: 20,
            ),
            const SizedBox(width: 12),
            Text(
              'Continue with Google',
              style: AppTextStyles.body.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
