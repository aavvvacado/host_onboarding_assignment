import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import 'wavy_progress_indicator.dart';

/// Custom AppBar matching Figma design
/// Includes: back arrow, progress indicator, and close button
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onBack;
  final VoidCallback? onClose;
  final double progress; // 0.0 to 1.0
  final Color? progressColor;

  const CustomAppBar({
    super.key,
    this.onBack,
    this.onClose,
    this.progress = 0.0,
    this.progressColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.background,
        // Background blur effect (bg-blur80)
        // Note: Flutter doesn't have direct blur on container, using BackdropFilter if needed
      ),
      child: Stack(
        children: [
          // Main content
          Padding(
            padding: const EdgeInsets.only(
              top: 56, // Top padding: 56px
              left: 16, // Left padding: 16px
              right: 16, // Right padding: 16px
              bottom: 24, // Bottom padding: 24px
            ),
            child: Center(
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween, // Justify: space-between
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Back arrow - left aligned
                  IconButton(
                    icon: Icon(
                      Icons.arrow_back,
                      color: AppColors.text1,
                      size: 20,
                    ),
                    onPressed: onBack ?? () => Navigator.of(context).pop(),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  // Progress bar - centered, expands to fill space
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: WavyProgressIndicator(
                        progress: progress,
                        progressColor: progressColor,
                        height: 4,
                      ),
                    ),
                  ),
                  // Close button - right aligned
                  IconButton(
                    icon: Icon(Icons.close, color: AppColors.text1, size: 20),
                    onPressed: onClose ?? () => Navigator.of(context).pop(),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),
          ),
          // White overlay with 2% opacity (Surface/white1: #FFFFFF, 2%)
          Positioned.fill(
            child: Container(color: Colors.white.withValues(alpha: 0.02)),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(100); // 100px height
}
