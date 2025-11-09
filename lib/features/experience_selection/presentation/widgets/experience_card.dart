import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/experience_entity.dart';

class ExperienceCard extends StatelessWidget {
  final ExperienceEntity experience;
  final bool isSelected;
  final VoidCallback onTap;
  final double rotation; // Rotation angle in degrees

  const ExperienceCard({
    super.key,
    required this.experience,
    required this.isSelected,
    required this.onTap,
    this.rotation = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    const cardWidth = 100.0;
    const cardHeight = 100.0;

    return GestureDetector(
      onTap: onTap,
      child: Transform.rotate(
        angle: rotation * 3.14159 / 180,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          width: cardWidth,
          height: cardHeight,

          child: ClipRRect(
            child: Stack(
              children: [
                // Background: Full postage stamp image
                ColorFiltered(
                  colorFilter: isSelected
                      ? const ColorFilter.mode(
                          Colors.transparent,
                          BlendMode.multiply,
                        )
                      : const ColorFilter.matrix(<double>[
                          0.2126, 0.7152, 0.0722, 0, 0, // Red channel
                          0.2126, 0.7152, 0.0722, 0, 0, // Green channel
                          0.2126, 0.7152, 0.0722, 0, 0, // Blue channel
                          0, 0, 0, 1, 0, // Alpha channel
                        ]),
                  child: CachedNetworkImage(
                    imageUrl: experience.imageUrl, // Full stamp image
                    width: cardWidth,
                    height: cardHeight,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: AppColors.base2,
                      child: const Center(child: CircularProgressIndicator()),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: AppColors.base2,
                      child: const Icon(Icons.error),
                    ),
                  ),
                ),

                // Optional: Add subtle vignette/shadow for unselected state
                if (!isSelected)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.3),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
