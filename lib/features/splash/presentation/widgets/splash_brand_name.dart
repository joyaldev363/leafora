import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/constants/app_constants.dart';

/// Renders the Leafora brand name typography with Dark Green styling.
class SplashBrandName extends StatelessWidget {
  const SplashBrandName({
    super.key,
    this.name = AppConstants.appName,
    this.fontSize,
  });

  /// The brand name to display. Defaults to [AppConstants.appName].
  final String name;

  /// Optional custom font size. Defaults to the style defined in [AppTextStyles.headingLarge].
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    final effectiveStyle = AppTextStyles.headingLarge.copyWith(
      color: AppColors.darkGreen,
      fontSize: fontSize,
    );

    return Text(
      name,
      style: effectiveStyle,
      textAlign: TextAlign.center,
    );
  }
}
