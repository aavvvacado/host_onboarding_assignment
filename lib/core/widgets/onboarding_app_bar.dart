import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import 'wavy_progress_indicator.dart';

class OnboardingAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onBack;
  final VoidCallback? onClose;
  final double progress; // 0..1
  final Color? progressColor;

  const OnboardingAppBar({
    super.key,
    this.onBack,
    this.onClose,
    this.progress = 0.0,
    this.progressColor,
  });

  @override
  Size get preferredSize => const Size.fromHeight(120);

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Container(
        height: preferredSize.height,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF1C1C1E).withValues(alpha: 0.7),
              const Color(0xFF1C1C1E).withValues(alpha: 0.5),
            ],
          ),
          border: Border(
            bottom: BorderSide(
              color: Colors.white.withValues(alpha: 0.05),
              width: 0.5,
            ),
          ),
        ),
        padding: const EdgeInsets.only(
          top: 44, // Status bar space
          left: 16,
          right: 16,
          bottom: 12,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Back button
            IconButton(
              onPressed: onBack ?? () => Navigator.of(context).maybePop(),
              icon: const Icon(Icons.arrow_back, size: 22),
              color: Colors.white,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            ),

            const SizedBox(width: 16),

            // Wavy progress (track + progress)
            Expanded(
              child: Stack(
                children: [
                  // Track (full length, low-contrast gray)
                  WavyProgressIndicator(
                    progress: 1.0,
                    height: 3,
                    progressColor: AppColors.text3,
                  ),
                  // Progress (colored)
                  Positioned.fill(
                    child: WavyProgressIndicator(
                      progress: progress.clamp(0.0, 1.0),
                      height: 3,
                      progressColor: AppColors.primaryAccent,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 16),

            // Close button
            IconButton(
              onPressed: onClose ?? () => Navigator.of(context).maybePop(),
              icon: const Icon(Icons.close, size: 22),
              color: Colors.white,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            ),
          ],
        ),
      ),
    );
  }
}
