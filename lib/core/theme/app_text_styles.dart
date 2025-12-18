import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  static final body = GoogleFonts.nunito(
    color: AppColors.textPrimary,
    fontSize: 16,
  );

  static final subtitle = GoogleFonts.nunito(
    color: AppColors.textSecondary,
    fontSize: 14,
  );

  static final title = GoogleFonts.playfairDisplay(
    color: AppColors.textPrimary,
    fontSize: 28,
    fontWeight: FontWeight.w600,
  );
}
