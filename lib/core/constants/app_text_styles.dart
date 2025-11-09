import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Text style constants extracted from Figma design
/// Font Family: Space Grotesk
class AppTextStyles {
  AppTextStyles._();

  // Heading/H1-bold
  // Font Size: 28px, Line Height: 36px, Font Weight: Bold, Letter Spacing: -3%
  static const TextStyle heading1Bold = TextStyle(
    fontFamily: 'SpaceGrotesk',
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.text1,
    height: 36 / 28, // 36px line height / 28px font size
    letterSpacing: -0.84, // -3% of 28px = -0.84px
  );

  // Heading/H1-regular
  // Font Size: 28px, Line Height: 36px, Font Weight: Regular, Letter Spacing: -3%
  static const TextStyle heading1Regular = TextStyle(
    fontFamily: 'SpaceGrotesk',
    fontSize: 28,
    fontWeight: FontWeight.normal,
    color: AppColors.text1,
    height: 36 / 28,
    letterSpacing: -0.84,
  );

  // Heading/H2-bold
  // Font Size: 24px, Line Height: 30px, Font Weight: Bold, Letter Spacing: -2%
  static const TextStyle heading2Bold = TextStyle(
    fontFamily: 'SpaceGrotesk',
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.text1,
    height: 30 / 24,
    letterSpacing: -0.48, // -2% of 24px = -0.48px
  );

  // Heading/H2-regular
  // Font Size: 24px, Line Height: 30px, Font Weight: Regular, Letter Spacing: -2%
  static const TextStyle heading2Regular = TextStyle(
    fontFamily: 'SpaceGrotesk',
    fontSize: 24,
    fontWeight: FontWeight.normal,
    color: AppColors.text1,
    height: 30 / 24,
    letterSpacing: -0.48,
  );

  // Heading/H3-bold
  // Font Size: 20px, Line Height: 26px, Font Weight: Bold, Letter Spacing: -1%
  static TextStyle heading3Bold = TextStyle(
    fontFamily: 'SpaceGrotesk',
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.text1,
    height: 26 / 20,
    letterSpacing: -0.20, // -1% of 20px = -0.20px
  );

  // Heading/H3-regular
  // Font Size: 20px, Line Height: 28px, Font Weight: Regular, Letter Spacing: -1%
  static TextStyle heading3Regular = TextStyle(
    fontFamily: 'SpaceGrotesk',
    fontSize: 20,
    fontWeight: FontWeight.w400, // 400 = Regular
    color: AppColors.text1,
    height: 28 / 20, // 28px line height / 20px font size
    letterSpacing: -0.20, // -1% of 20px = -0.20px
  );

  // Body/B1-bold
  // Font Size: 16px, Line Height: 24px, Font Weight: Bold, Letter Spacing: 0%
  static TextStyle body1Bold = TextStyle(
    fontFamily: 'SpaceGrotesk',
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.text1,
    height: 24 / 16,
    letterSpacing: 0,
  );

  // Body/B1-regular
  // Font Size: 16px, Line Height: 24px, Font Weight: Regular, Letter Spacing: 0%
  static TextStyle body1Regular = TextStyle(
    fontFamily: 'SpaceGrotesk',
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.text1,
    height: 24 / 16,
    letterSpacing: 0,
  );

  // Body/B2-bold
  // Font Size: 14px, Line Height: 20px, Font Weight: Bold, Letter Spacing: 0%
  static TextStyle body2Bold = TextStyle(
    fontFamily: 'SpaceGrotesk',
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: AppColors.text1,
    height: 20 / 14,
    letterSpacing: 0,
  );

  // Body/B2-regular
  // Font Size: 14px, Line Height: 20px, Font Weight: Regular, Letter Spacing: 0%
  static final TextStyle body2Regular = TextStyle(
    fontFamily: 'SpaceGrotesk',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.text3,
    height: 20 / 14,
    letterSpacing: 0,
  );

  // Subtext/B1-bold
  // Font Size: 12px, Line Height: 16px, Font Weight: Regular, Letter Spacing: 0%
  static TextStyle subtext1Bold = TextStyle(
    fontFamily: 'SpaceGrotesk',
    fontSize: 12,
    fontWeight: FontWeight.bold,
    color: AppColors.text1,
    height: 16 / 12,
    letterSpacing: 0,
  );

  // Subtext/B1-regular
  // Font Size: 12px, Line Height: 16px, Font Weight: Regular, Letter Spacing: 0%
  static TextStyle subtext1Regular = TextStyle(
    fontFamily: 'SpaceGrotesk',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.text3,
    height: 16 / 12,
    letterSpacing: 0,
  );

  // Subtext/B2
  // Font Size: 10px, Line Height: 12px, Font Weight: Regular, Letter Spacing: 0%
  static TextStyle subtext2 = TextStyle(
    fontFamily: 'SpaceGrotesk',
    fontSize: 10,
    fontWeight: FontWeight.normal,
    color: AppColors.text3,
    height: 12 / 10,
    letterSpacing: 0,
  );

  // Legacy aliases for backward compatibility
  static const TextStyle heading1 = heading1Bold;
  static const TextStyle heading2 = heading2Bold;
  static TextStyle heading3 = heading3Bold;
  static TextStyle bodyLarge = body1Regular;
  static TextStyle bodyMedium = body2Regular;
  static TextStyle bodySmall = subtext1Regular;

  // Button text
  static TextStyle buttonLarge = body1Bold;
  static TextStyle buttonMedium = body2Bold;

  // Card text
  static TextStyle cardTitle = heading3Bold;
  static TextStyle cardDescription = body2Regular;

  // Text field - using Heading/H3-regular
  // Font Size: 20px, Line Height: 28px, Font Weight: 400, Letter Spacing: -1%
  static TextStyle textField = heading3Regular;
  static TextStyle textFieldHint = TextStyle(
    fontFamily: 'SpaceGrotesk',
    fontSize: 20,
    fontWeight: FontWeight.w400, // 400 = Regular
    color: AppColors.text1.withValues(
      alpha: 0.15,
    ), // Dull faded light gray - 15% opacity for muted appearance
    height: 28 / 20, // 28px line height / 20px font size
    letterSpacing: -0.20, // -1% of 20px = -0.20px
  );
  static TextStyle textFieldCounter = subtext1Regular;
}
