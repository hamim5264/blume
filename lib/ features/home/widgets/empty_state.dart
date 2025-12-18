import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class EmptyTodayCard extends StatelessWidget {
  final VoidCallback onTap;

  const EmptyTodayCard({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.border),
        ),
        child: Text(
          'You haven’t checked in today.\nTap gently when ready.',
          style: AppTextStyles.body.copyWith(fontSize: 15),
        ),
      ),
    );
  }
}
