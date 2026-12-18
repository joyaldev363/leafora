import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';

/// Minimal text button placed at the top-right of onboarding screens to bypass the tutorial.
class OnboardingSkipButton extends StatelessWidget {
  const OnboardingSkipButton({
    super.key,
    required this.onPressed,
    this.isVisible = true,
  });

  /// Action invoked when the Skip button is tapped.
  final VoidCallback onPressed;

  /// Whether the button is visible.
  final bool isVisible;

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: isVisible ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 200),
      child: TextButton(
        onPressed: isVisible ? onPressed : null,
        style: TextButton.styleFrom(
          foregroundColor: AppColors.secondaryText,
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        ),
        child: Text(
          'Skip',
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.secondaryText,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
