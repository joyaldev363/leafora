import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';

/// Notification icon button with an active indicator badge.
class NotificationButton extends StatelessWidget {
  const NotificationButton({
    super.key,
    this.hasUnread = true,
    this.onPressed,
  });

  final bool hasUnread;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          icon: const Icon(
            Icons.notifications_none_rounded,
            color: AppColors.darkGreen,
            size: 26,
          ),
          onPressed: onPressed ?? () {},
          tooltip: 'Notifications',
        ),
        if (hasUnread)
          Positioned(
            top: 10,
            right: 10,
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Color(0xFFE05252),
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }
}
