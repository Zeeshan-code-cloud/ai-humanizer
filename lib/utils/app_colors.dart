
import 'package:flutter/material.dart';

class AppColors {
  static const Color gradientStart = Color(0xff56CC9D); // left side
  static const Color gradientEnd = Color(0xff3AAFA9);   // right side
  static const Color onboarding_title = Color(0xff0BD19B);   // right side
  static const Color onboarding_bg_color = Color(0xffFBFDFC);   // right side
  // right side

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [
      gradientStart,
      gradientEnd,
    ],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
  // Typography (now tuned for light surfaces)
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textSecondaryDark = Color(0xFF475569);
  static const Color hintTextGrey = Color(0xFF94A3B8);
  static const Color textGrey = Color(0xFF98A2BE);
  static const Color textGrey1 = Color(0xFFCBD5E1);
  static const Color textGrey2 = Color(0xFF64748B);

  // Typography - Light
  static const Color textPrimaryLight = Color(0xFF0F172A);
  static const Color textSecondaryLight = Color(0xFF64748B);
  static const Color hintTextGreyLight = Color(0xFF94A3B8);
}