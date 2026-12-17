import 'package:flutter/material.dart';

/// Renders the illustration for an onboarding page with aspect ratio maintenance
/// and graceful fallback handling.
class OnboardingIllustration extends StatelessWidget {
  const OnboardingIllustration({
    super.key,
    required this.imagePath,
    this.height = 300.0,
    this.width,
    this.fit = BoxFit.contain,
  });

  /// The asset path of the illustration.
  final String imagePath;

  /// The height constraint for the illustration.
  final double height;

  /// Optional width constraint for the illustration.
  final double? width;

  /// How to fit the illustration within its allocated bounding box.
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width ?? double.infinity,
      child: Image.asset(
        imagePath,
        height: height,
        width: width,
        fit: fit,
        errorBuilder: (
          BuildContext context,
          Object error,
          StackTrace? stackTrace,
        ) {
          debugPrint(
            'OnboardingIllustration: Failed to load asset at "$imagePath": $error',
          );
          // Graceful handling without displaying unrelated placeholder icons
          return SizedBox(
            height: height,
            width: width,
          );
        },
      ),
    );
  }
}
