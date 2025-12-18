import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/ui/blurry_snackbar.dart';
import '../../auth/data/supabase_profile_service.dart';
import '../data/supabase_mood_service.dart';
import '../../reflection/daily_reflection_screen.dart';

class MoodSetupScreen extends StatelessWidget {
  const MoodSetupScreen({super.key});

  Future<void> _selectMood(BuildContext context, String mood) async {
    final moodService = SupabaseMoodService();
    final profileService = SupabaseProfileService();

    try {
      await moodService.saveMood(mood);

      await profileService.markOnboarded();

      showBlurrySnackBar(message: 'Mood saved 🌸');

      await Future.delayed(const Duration(milliseconds: 400));

      if (!context.mounted) return;

      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => const DailyReflectionScreen(),
        ),
      );
    } catch (_) {
      showBlurrySnackBar(
        message: 'Could not save mood',
        icon: Icons.error_outline_rounded,
      );
    }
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
              const SizedBox(height: 36),
              SizedBox(
                height: 140,
                child: Lottie.asset(
                  'assets/animations/blum_happy.json',
                  repeat: true,
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'How are you feeling today?',
                style: AppTextStyles.title.copyWith(fontSize: 26),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 36),
              _NeonMoodCard(
                label: 'Calm',
                glowColor: Colors.greenAccent,
                onTap: () => _selectMood(context, 'calm'),
              ),
              _NeonMoodCard(
                label: 'Happy',
                glowColor: Colors.amberAccent,
                onTap: () => _selectMood(context, 'happy'),
              ),
              _NeonMoodCard(
                label: 'Heavy',
                glowColor: Colors.blueGrey,
                onTap: () => _selectMood(context, 'heavy'),
              ),
              _NeonMoodCard(
                label: 'Focused',
                glowColor: Colors.purpleAccent,
                onTap: () => _selectMood(context, 'focused'),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

class _NeonMoodCard extends StatefulWidget {
  final String label;
  final Color glowColor;
  final VoidCallback onTap;

  const _NeonMoodCard({
    required this.label,
    required this.glowColor,
    required this.onTap,
  });

  @override
  State<_NeonMoodCard> createState() => _NeonMoodCardState();
}

class _NeonMoodCardState extends State<_NeonMoodCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 18),
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: widget.glowColor.withValues(alpha: _pressed ? 0.35 : 0.22),
              blurRadius: _pressed ? 26 : 18,
              spreadRadius: 1,
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 12,
              offset: const Offset(0, 8),
            ),
          ],
          border: Border.all(
            color: widget.glowColor.withValues(alpha: 0.35),
          ),
        ),
        child: Center(
          child: Text(
            widget.label,
            style: AppTextStyles.body.copyWith(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ),
    );
  }
}
