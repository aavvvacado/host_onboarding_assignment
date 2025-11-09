import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_dimensions.dart';

class NextButtonAnimated extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isEnabled;
  final double width;

  const NextButtonAnimated({
    super.key,
    this.onPressed,
    this.isEnabled = true,
    this.width = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      width: width,
      height: AppDimensions.buttonHeight,
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: isEnabled ? AppColors.base2 : AppColors.surfaceBlack3,
          disabledBackgroundColor: AppColors.surfaceBlack3,
          foregroundColor: isEnabled ? AppColors.text1 : AppColors.text3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.buttonBorderRadius),
          ),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Next',
              style: AppTextStyles.buttonLarge,
            ),
            const SizedBox(width: AppSpacing.xs),
            // Diamond icon
            Icon(
              Icons.diamond,
              size: 16,
              color: isEnabled ? AppColors.text1 : AppColors.text3,
            ),
            const SizedBox(width: AppSpacing.xs),
            // Arrow icon
            Icon(
              Icons.arrow_forward,
              size: 16,
              color: isEnabled ? AppColors.text1 : AppColors.text3,
            ),
          ],
        ),
      ),
    );
  }
}

