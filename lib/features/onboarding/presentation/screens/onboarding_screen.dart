import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/storage/local_storage_service.dart';
import '../../data/onboarding_content.dart';
import '../widgets/onboarding_illustration.dart';
import '../widgets/onboarding_navigation_button.dart';
import '../widgets/onboarding_page_content.dart';
import '../widgets/onboarding_page_indicator.dart';
import '../widgets/onboarding_skip_button.dart';

/// Production-ready 3-page onboarding screen for Leafora.
///
/// Features horizontal swipe navigation, persistent progress indication,
/// and local storage integration for the first-launch completion state.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;
  int _currentPage = 0;
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  /// Persists onboarding completion flag and routes to the main application flow.
  Future<void> _completeOnboarding() async {
    if (_hasNavigated) return;
    _hasNavigated = true;

    try {
      final storage = LocalStorageServiceImpl();
      await storage.init();
      await storage.put<bool>(
        AppConstants.userPreferencesBox,
        AppConstants.onboardingCompletedKey,
        true,
      );
    } catch (e) {
      debugPrint('OnboardingScreen: Failed to persist completion flag: $e');
    }

    if (!mounted) return;
    context.go(RouteNames.login);
  }

  @override
  Widget build(BuildContext context) {
    final pages = OnboardingContent.pages;
    final isLastPage = _currentPage == pages.length - 1;

    return Scaffold(
      backgroundColor: AppColors.warmIvory,
      body: SafeArea(
        child: Column(
          children: [
            // Top App Bar with Skip Button
            Padding(
              padding: const EdgeInsets.only(
                top: AppSpacing.space8,
                right: AppSpacing.screenPadding,
              ),
              child: Align(
                alignment: Alignment.centerRight,
                child: OnboardingSkipButton(
                  isVisible: !isLastPage,
                  onPressed: _completeOnboarding,
                ),
              ),
            ),

            // Middle Section: PageView with illustration and content
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final page = pages[index];
                  return LayoutBuilder(
                    builder: (context, constraints) {
                      // Dynamically adjust height to prevent overflow on small screens
                      final illustrationHeight =
                          (constraints.maxHeight * 0.52).clamp(180.0, 360.0);

                      return SingleChildScrollView(
                        physics: const ClampingScrollPhysics(),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: constraints.maxHeight,
                          ),
                          child: IntrinsicHeight(
                            child: Padding(
                              padding: AppSpacing.screenPaddingHorizontal,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  OnboardingIllustration(
                                    imagePath: page.imagePath,
                                    height: illustrationHeight,
                                  ),
                                  const SizedBox(height: AppSpacing.space24),
                                  OnboardingPageContent(
                                    title: page.title,
                                    description: page.description,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            // Bottom Section: Animated Indicators & Navigation Button
            Padding(
              padding: AppSpacing.screenPaddingHorizontal.copyWith(
                top: AppSpacing.space16,
                bottom: AppSpacing.space24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  OnboardingPageIndicator(
                    currentPage: _currentPage,
                    pageCount: pages.length,
                  ),
                  const SizedBox(height: AppSpacing.space24),
                  OnboardingNavigationButton(
                    isLastPage: isLastPage,
                    onPressed: () {
                      if (!isLastPage) {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        _completeOnboarding();
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
