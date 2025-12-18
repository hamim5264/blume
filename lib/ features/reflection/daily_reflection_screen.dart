import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/ui/blurry_snackbar.dart';
import '../focus/data/supabase_daily_focus_service.dart';
import '../home/home_screen.dart';
import 'data/supabase_reflection_service.dart';

class DailyReflectionScreen extends StatefulWidget {
  const DailyReflectionScreen({super.key});

  @override
  State<DailyReflectionScreen> createState() => _DailyReflectionScreenState();
}

class _DailyReflectionScreenState extends State<DailyReflectionScreen> {
  final _reflectionCtrl = TextEditingController();
  final _focusCtrl = TextEditingController();

  bool _loading = false;

  final List<String> reflectionSuggestions = [
    'I feel calm but thoughtful.',
    'Today felt a little heavy.',
    'Grateful for small things.',
    'Mind feels noisy today.',
  ];

  final List<String> focusSuggestions = [
    'Stay present',
    'Finish one task',
    'Be kind to myself',
    'Move my body',
  ];

  Future<void> _saveAll() async {
    if (_loading) return;

    if (_reflectionCtrl.text.trim().isEmpty || _focusCtrl.text.trim().isEmpty) {
      showBlurrySnackBar(message: 'You can also tap a suggestion ✨');
      return;
    }

    setState(() => _loading = true);

    try {
      await SupabaseReflectionService()
          .saveReflection(_reflectionCtrl.text.trim());

      await SupabaseDailyFocusService().saveFocus(_focusCtrl.text.trim());

      showBlurrySnackBar(message: 'Saved gently 🌸');

      await Future.delayed(const Duration(milliseconds: 450));

      if (!mounted) return;

      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
        (_) => false,
      );
    } catch (_) {
      showBlurrySnackBar(
        message: 'Something felt heavy. Try again.',
        icon: Icons.error_outline_rounded,
      );
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 24),
                    Text(
                      'Take a moment 🌿',
                      style: AppTextStyles.title.copyWith(fontSize: 24),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'A few words are enough.',
                      style: AppTextStyles.subtitle,
                    ),
                    const SizedBox(height: 28),
                    _SoftInput(
                      controller: _reflectionCtrl,
                      hint: 'What’s on your mind?',
                      maxLines: 4,
                    ),
                    const SizedBox(height: 12),
                    _SuggestionRow(
                      suggestions: reflectionSuggestions,
                      onSelect: (text) => _reflectionCtrl.text = text,
                    ),
                    const SizedBox(height: 28),
                    _SoftInput(
                      controller: _focusCtrl,
                      hint: 'One gentle focus for today',
                      maxLines: 2,
                    ),
                    const SizedBox(height: 12),
                    _SuggestionRow(
                      suggestions: focusSuggestions,
                      onSelect: (text) => _focusCtrl.text = text,
                    ),
                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
              child: GestureDetector(
                onTap: _loading ? null : _saveAll,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: AppColors.accentMuted,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Center(
                    child: Text(
                      _loading ? 'Saving…' : 'Save & Continue',
                      style: AppTextStyles.body.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SoftInput extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final int maxLines;

  const _SoftInput({
    required this.controller,
    required this.hint,
    required this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
        ),
        style: AppTextStyles.body,
      ),
    );
  }
}

class _SuggestionRow extends StatelessWidget {
  final List<String> suggestions;
  final ValueChanged<String> onSelect;

  const _SuggestionRow({
    required this.suggestions,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: suggestions.map((text) {
        return GestureDetector(
          onTap: () => onSelect(text),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border),
            ),
            child: Text(
              text,
              style: AppTextStyles.body.copyWith(fontSize: 13),
            ),
          ),
        );
      }).toList(),
    );
  }
}
