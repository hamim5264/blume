import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class HomeActionChip extends StatefulWidget {
  final String label;
  final IconData icon;
  final Color glowColor;
  final VoidCallback onTap;

  const HomeActionChip({
    super.key,
    required this.label,
    required this.icon,
    required this.glowColor,
    required this.onTap,
  });

  @override
  State<HomeActionChip> createState() => _HomeActionChipState();
}

class _HomeActionChipState extends State<HomeActionChip> {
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
        duration: const Duration(milliseconds: 140),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: widget.glowColor.withValues(alpha: 0.3),
          ),
          boxShadow: [
            BoxShadow(
              color: widget.glowColor.withValues(
                alpha: _pressed ? 0.28 : 0.18,
              ),
              blurRadius: _pressed ? 18 : 12,
              spreadRadius: 1,
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              widget.icon,
              size: 16,
              color: widget.glowColor,
            ),
            const SizedBox(width: 6),
            Text(
              widget.label,
              style: AppTextStyles.body.copyWith(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
