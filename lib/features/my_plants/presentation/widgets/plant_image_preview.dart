import 'dart:io';
import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

/// Image preview container displaying the captured or chosen leaf photo.
class PlantImagePreview extends StatelessWidget {
  const PlantImagePreview({
    super.key,
    required this.imagePath,
    required this.onRetake,
  });

  final String imagePath;
  final VoidCallback onRetake;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20.0),
          child: Image.file(
            File(imagePath),
            height: 280.0,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              height: 280.0,
              color: AppColors.sageGreen,
              child: const Center(
                child: Icon(
                  Icons.eco_rounded,
                  size: 64.0,
                  color: AppColors.primaryGreen,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.space12),
        TextButton.icon(
          onPressed: onRetake,
          icon: const Icon(
            Icons.refresh_rounded,
            color: AppColors.primaryGreen,
            size: 20,
          ),
          label: Text(
            'Retake or Change Photo',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.primaryGreen,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
