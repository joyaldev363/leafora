import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';

/// Minimal, elegant circular loading indicator styled for the Leafora splash screen.
class SplashLoadingIndicator extends StatelessWidget {
  const SplashLoadingIndicator({
    super.key,
    this.size = 24.0,
    this.strokeWidth = 2.5,
    this.color = AppColors.primaryGreen,
  });

  /// The diameter of the circular progress indicator.
  final double size;

  /// The stroke width of the progress indicator line.
  final double strokeWidth;

  /// The foreground color of the spinner.
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth,
        valueColor: AlwaysStoppedAnimation<Color>(color),
      ),
    );
  }
}
