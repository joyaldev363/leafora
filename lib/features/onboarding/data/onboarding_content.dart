import '../../../core/constants/asset_paths.dart';

/// Data model representing an onboarding step in the Leafora app.
class OnboardingContent {
  const OnboardingContent({
    required this.title,
    required this.description,
    required this.imagePath,
  });

  /// The headline for the onboarding step.
  final String title;

  /// The descriptive explanatory text for the step.
  final String description;

  /// The asset path for the illustration.
  final String imagePath;

  /// The list of onboarding pages.
  static const List<OnboardingContent> pages = [
    OnboardingContent(
      title: 'A healthier plant, happier you',
      description: 'Track, care and grow your plants with ease.',
      imagePath: AssetPaths.onboarding1,
    ),
    OnboardingContent(
      title: 'Smart reminders for every plant',
      description:
          'Get personalized care schedules and never miss a watering day.',
      imagePath: AssetPaths.onboarding2,
    ),
    OnboardingContent(
      title: 'Identify plants with AI',
      description:
          'Take a photo and let AI identify your plant and guide you with care tips.',
      imagePath: AssetPaths.onboarding3,
    ),
  ];
}
