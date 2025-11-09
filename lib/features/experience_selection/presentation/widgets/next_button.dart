import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_spacing.dart';

class NextButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isEnabled;

  const NextButton({super.key, this.onPressed, this.isEnabled = true});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: AppDimensions.buttonHeight,
      child: Stack(
        children: [
          // Gradient border for active state
          if (isEnabled)
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  AppDimensions.buttonBorderRadius,
                ),
                gradient: LinearGradient(
                  // 319.95deg in CSS: Convert to Flutter alignment
                  // CSS: 0° = right, 90° = bottom, 180° = left, 270° = top
                  // 319.95° = 360° - 40.05° = going from top-left towards bottom-right
                  // Convert to radians: 319.95° = 5.582 radians
                  // For Flutter Alignment: use calculated direction
                  // Direction vector: (cos(319.95°), sin(319.95°))
                  // cos(319.95°) ≈ 0.766, sin(319.95°) ≈ -0.643
                  // This gives direction from top-left to bottom-right
                  begin: const Alignment(-0.766, -0.643), // Top-left direction
                  end: const Alignment(0.766, 0.643), // Bottom-right direction
                  // Gradient stops: 6.76% and 94.07%
                  stops: const [0.0676, 0.9407],
                  colors: [
                    const Color(
                      0x80101010,
                    ), // rgba(16, 16, 16, 0.5) = #101010 with 50% opacity
                    const Color(
                      0x80FFFFFF,
                    ), // rgba(255, 255, 255, 0.5) = #FFFFFF with 50% opacity
                  ],
                ),
              ),
              child: Container(
                margin: const EdgeInsets.all(1), // Border width (1px solid)
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    AppDimensions.buttonBorderRadius,
                  ),
                  // Radial gradient background
                  // CSS: radial-gradient(96.63% 295.53% at 0% 8.04%, ...)
                  // Size: 96.63% width, 295.53% height (elliptical)
                  // Position: 0% horizontal (center), 8.04% vertical from top
                  // Colors: rgba(34, 34, 34, 0.4) 0%, rgba(153, 153, 153, 0.4) 49.87%, rgba(34, 34, 34, 0.4) 100%
                  gradient: RadialGradient(
                    // Center position: 0% horizontal (center), 8.04% from top
                    // Alignment: -1.0 = top, 0.0 = center, 1.0 = bottom
                    // 8.04% from top = -1.0 + (0.0804 * 2) = -0.8392
                    // 0% horizontal = 0.0 (center)
                    center: const Alignment(-0.8492, -0.8392),
                    // Radius: Using 96.63% as base (elliptical gradients need custom painter for exact match)
                    // For approximation, using the horizontal radius
                    radius: 0.9663,
                    // Gradient stops: 0%, 49.87%, 100%
                    stops: const [0.0, 0.4987, 1.0],
                    colors: [
                      const Color(
                        0x66222222,
                      ), // rgba(34, 34, 34, 0.4) = #222222 with 40% opacity
                      const Color(
                        0x66999999,
                      ), // rgba(153, 153, 153, 0.4) = #999999 with 40% opacity
                      const Color(
                        0x66222222,
                      ), // rgba(34, 34, 34, 0.4) = #222222 with 40% opacity
                    ],
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(
                    AppDimensions.buttonBorderRadius,
                  ),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
                    child: Container(
                      // Transparent container to allow backdrop filter to work
                      decoration: BoxDecoration(color: Colors.transparent),
                    ),
                  ),
                ),
              ),
            )
          else
            // Inactive state - same gradients but with 30% opacity
            Opacity(
              opacity: 0.3, // 30% opacity as per Figma
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    AppDimensions.buttonBorderRadius,
                  ),
                  // Linear gradient border (same as active)
                  gradient: LinearGradient(
                    // 319.95deg in CSS: Convert to Flutter alignment
                    begin: const Alignment(
                      -0.766,
                      -0.643,
                    ), // Top-left direction
                    end: const Alignment(
                      0.766,
                      0.643,
                    ), // Bottom-right direction
                    // Gradient stops: 6.76% and 94.07%
                    stops: const [0.0676, 0.9407],
                    colors: [
                      const Color(
                        0x80101010,
                      ), // rgba(16, 16, 16, 0.5) = #101010 with 50% opacity
                      const Color(
                        0x80FFFFFF,
                      ), // rgba(255, 255, 255, 0.5) = #FFFFFF with 50% opacity
                    ],
                  ),
                ),
                child: Container(
                  margin: const EdgeInsets.all(1), // Border width (1px solid)
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      AppDimensions.buttonBorderRadius,
                    ),
                    // Radial gradient background (same as active)
                    gradient: RadialGradient(
                      // Center position: 0% horizontal (center), 8.04% from top
                      center: const Alignment(-0.8392, -0.8392),
                      // Radius: Using 96.63% as base
                      radius: 0.9663,
                      // Gradient stops: 0%, 49.87%, 100%
                      stops: const [0.0, 0.4987, 1.0],
                      colors: [
                        const Color(
                          0x66222222,
                        ), // rgba(34, 34, 34, 0.4) = #222222 with 40% opacity
                        const Color(
                          0x66999999,
                        ), // rgba(153, 153, 153, 0.4) = #999999 with 40% opacity
                        const Color(
                          0x66222222,
                        ), // rgba(34, 34, 34, 0.4) = #222222 with 40% opacity
                      ],
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      AppDimensions.buttonBorderRadius,
                    ),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
                      child: Container(
                        // Transparent container to allow backdrop filter to work
                        decoration: BoxDecoration(color: Colors.transparent),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          // Button content
          ElevatedButton(
            onPressed: isEnabled ? onPressed : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              disabledBackgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              foregroundColor: isEnabled ? AppColors.text1 : AppColors.text3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  AppDimensions.buttonBorderRadius,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Next',
                  style: TextStyle(
                    fontFamily: 'SpaceGrotesk',
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                    fontSize: 18,
                    height: 20 / 16,
                    letterSpacing: 0,
                    color: isEnabled ? AppColors.text1 : AppColors.text3,
                  ),
                ),
                const SizedBox(width: AppSpacing.xs + 5),
                // Arrow icon from SVG
                SvgPicture.asset(
                  'assets/icons/arrow-big-right-dash.svg',
                  width: 26,
                  height: 26,
                  colorFilter: ColorFilter.mode(
                    isEnabled ? AppColors.text1 : AppColors.text3,
                    BlendMode.srcIn,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
