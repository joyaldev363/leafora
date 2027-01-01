import 'package:flutter/material.dart';
import '../../../../core/constants/asset_paths.dart';

/// Renders the Leafora logo with configurable dimensions and aspect ratio preservation.
///
/// Gracefully handles missing assets without displaying unrelated fallback icons.
class SplashLogo extends StatelessWidget {
  const SplashLogo({
    super.key,
    this.width = 120.0,
    this.height = 120.0,
    this.fit = BoxFit.contain,
  });

  /// The width constraint for the logo.
  final double width;

  /// The height constraint for the logo.
  final double height;

  /// How to inscribe the logo image into the space allocated during layout.
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Image.asset(
        AssetPaths.logo,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (
          BuildContext context,
          Object error,
          StackTrace? stackTrace,
        ) {
          debugPrint(
            'SplashLogo: Failed to load asset at "${AssetPaths.logo}": $error',
          );
          // Graceful silent handling without displaying unrelated placeholder icons
          return SizedBox(
            width: width,
            height: height,
          );
        },
      ),
    );
  }
}
