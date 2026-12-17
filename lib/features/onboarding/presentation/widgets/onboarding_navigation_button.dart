import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

/// Full-width navigation action button for onboarding screens.
///
/// Displays "Next →" on initial pages and switches to "Get Started →" on the final page.
class OnboardingNavigationButton extends StatelessWidget {
  const OnboardingNavigationButton({
    super.key,
    required this.isLastPage,
    required this.onPressed,
  });

  /// Whether the active page is the last step in the onboarding flow.
  final bool isLastPage;

  /// Callback executed when the button is pressed.
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: AppSpacing.buttonHeight,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryGreen,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          ),
        ),
        child: Text(
          isLastPage ? 'Get Started →' : 'Next →',
          style: AppTextStyles.button.copyWith(
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
