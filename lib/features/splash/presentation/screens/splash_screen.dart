import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/storage/local_storage_service.dart';
import '../../../../services/supabase_service.dart';
import '../widgets/splash_brand_name.dart';
import '../widgets/splash_loading_indicator.dart';
import '../widgets/splash_logo.dart';

/// Production Splash Screen for Leafora.
///
/// Features a minimal, centered layout with a subtle fade-in animation for
/// the brand mark and typography, accompanied by a quiet loading indicator.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _fadeAnimation;
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    );

    _animationController.forward();
    _initializeApp();
  }

  /// Coordinates asynchronous initialization and navigation.
  ///
  /// Checks whether onboarding is completed and whether the user possesses
  /// an active authenticated Supabase session.
  Future<void> _initializeApp() async {
    try {
      final storage = LocalStorageServiceImpl();
      await storage.init();

      if (!mounted || _hasNavigated) return;

      final hasCompletedOnboarding = storage.get<bool>(
            AppConstants.userPreferencesBox,
            AppConstants.onboardingCompletedKey,
            defaultValue: false,
          ) ??
          false;

      _hasNavigated = true;

      if (!hasCompletedOnboarding) {
        context.go(RouteNames.onboarding);
        return;
      }

      // Check whether user is authenticated in Supabase
      bool isAuthenticated = false;
      try {
        if (SupabaseService.instance.isInitialized) {
          isAuthenticated =
              SupabaseService.instance.client.auth.currentUser != null;
        }
      } catch (e) {
        debugPrint('SplashScreen: Notice during session verification: $e');
      }

      if (isAuthenticated) {
        context.go(RouteNames.home);
      } else {
        context.go(RouteNames.login);
      }
    } catch (e) {
      debugPrint('SplashScreen: Error during initialization: $e');
      if (!mounted || _hasNavigated) return;
      _hasNavigated = true;
      context.go(RouteNames.onboarding);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.warmIvory,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: AppSpacing.screenPaddingHorizontal,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SplashLogo(
                        width: 110.0,
                        height: 110.0,
                      ),
                      SizedBox(height: AppSpacing.space16),
                      SplashBrandName(),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.space32),
                const SplashLoadingIndicator(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
