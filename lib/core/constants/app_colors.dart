import 'package:flutter/material.dart';

/// Color constants extracted from Figma design
class AppColors {
  AppColors._();

  // Text Colors
  static const Color text1 = Color(0xFFFFFFFF); // #ffffff with 100% opacity
  static Color text2 = const Color(0xFFFFFFFF).withValues(alpha: 0.72);
  static Color text3 = const Color(0xFFFFFFFF).withValues(alpha: 0.48);
  static Color text4 = const Color(0xFFFFFFFF).withValues(alpha: 0.24);
  static Color text5 = const Color(0xFFFFFFFF).withValues(alpha: 0.24);

  // Base Colors
  static const Color base1 = Color(0xFF101010);
  static const Color base2 = Color(0xFF151515);

  // Surface Colors
  static Color surfaceWhite1 = const Color(0xFFFFFFFF).withValues(alpha: 0.02);
  static Color surfaceWhite2 = const Color(0xFFFFFFFF).withValues(alpha: 0.05);
  static Color surfaceBlack1 = const Color(0xFF101010).withValues(alpha: 0.90);
  static Color surfaceBlack2 = const Color(0xFF101010).withValues(alpha: 0.70);
  static Color surfaceBlack3 = const Color(0xFF101010).withValues(alpha: 0.50);

  // Accent Colors
  static const Color primaryAccent = Color(0xFF9196FF);
  static const Color secondaryAccent = Color(0xFF5961FF);
  static const Color positive = Color(0xFFFE5BDB); // Note: Hex shows pink but design shows green
  static const Color negative = Color(0xFFC22743);

  // Border Colors
  static Color border1 = const Color(0xFFFFFFFF).withValues(alpha: 0.08);
  static Color border2 = const Color(0xFFFFFFFF).withValues(alpha: 0.16);
  static Color border3 = const Color(0xFFFFFFFF).withValues(alpha: 0.24);

  // Background
  static const Color background = Color(0xFF000000);
}

