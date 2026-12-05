import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../splash/presentation/widgets/splash_logo.dart';
import 'notification_button.dart';

/// Compact, elegant home top header displaying logo, brand name, tagline,
/// notifications, and user avatar.
///
/// NOTE: Greetings ("Good morning") and introductory descriptions are removed.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    this.userAvatarUrl,
    this.hasUnreadNotifications = true,
  });

  final String? userAvatarUrl;
  final bool hasUnreadNotifications;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenPadding,
        vertical: AppSpacing.space12,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Logo Mark
          const SplashLogo(
            width: 38.0,
            height: 38.0,
          ),
          const SizedBox(width: AppSpacing.space12),

          // Brand Title and Tagline
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Leafora',
                  style: AppTextStyles.headingMedium.copyWith(
                    color: AppColors.darkGreen,
                    fontWeight: FontWeight.w700,
                    fontSize: 22.0,
                    height: 1.15,
                  ),
                ),
                Text(
                  'Your little green world',
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.secondaryText,
                    fontSize: 12.0,
                  ),
                ),
              ],
            ),
          ),

          // Notification Action Button
          NotificationButton(
            hasUnread: hasUnreadNotifications,
            onPressed: () {},
          ),
          const SizedBox(width: AppSpacing.space8),

          // User Profile Avatar Action
          GestureDetector(
            onTap: () => context.push(RouteNames.profile),
            child: CircleAvatar(
              radius: 18.0,
              backgroundColor: AppColors.sageGreen,
              backgroundImage: userAvatarUrl != null
                  ? NetworkImage(userAvatarUrl!)
                  : null,
              child: userAvatarUrl == null
                  ? const Icon(
                      Icons.person_rounded,
                      color: AppColors.primaryGreen,
                      size: 22.0,
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
