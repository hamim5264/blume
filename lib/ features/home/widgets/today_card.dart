import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class TodaySummaryCard extends StatelessWidget {
  final Map<String, dynamic> data;

  const TodaySummaryCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentMuted.withOpacity(0.25),
            blurRadius: 28,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Today', style: AppTextStyles.subtitle),
          const SizedBox(height: 12),
          Text('Mood: ${data['mood'] ?? '—'}', style: AppTextStyles.body),
          const SizedBox(height: 6),
          Text('Focus: ${data['focus'] ?? '—'}', style: AppTextStyles.body),
          const SizedBox(height: 12),
          Text(
            data['reflection'] ?? '',
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.body.copyWith(fontSize: 14),
          ),
        ],
      ),
    );
  }
}
