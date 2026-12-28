import 'dart:io';
import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';

/// Reusable profile avatar displaying network image, local file, or botanical fallback.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    this.avatarUrl,
    this.imageFile,
    this.radius = 44.0,
    this.backgroundColor,
    this.iconColor,
  });

  final String? avatarUrl;
  final File? imageFile;
  final double radius;
  final Color? backgroundColor;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    if (imageFile != null) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: backgroundColor ?? AppColors.sageGreen,
        backgroundImage: FileImage(imageFile!),
      );
    }

    if (avatarUrl != null && avatarUrl!.trim().isNotEmpty) {
      if (avatarUrl!.startsWith('http://') || avatarUrl!.startsWith('https://')) {
        return CircleAvatar(
          radius: radius,
          backgroundColor: backgroundColor ?? AppColors.sageGreen,
          backgroundImage: NetworkImage(avatarUrl!),
          onBackgroundImageError: (_, _) {},
          child: null,
        );
      } else {
        final localFile = File(avatarUrl!);
        if (localFile.existsSync()) {
          return CircleAvatar(
            radius: radius,
            backgroundColor: backgroundColor ?? AppColors.sageGreen,
            backgroundImage: FileImage(localFile),
          );
        }
      }
    }

    return CircleAvatar(
      radius: radius,
      backgroundColor: backgroundColor ?? AppColors.sageGreen,
      child: Icon(
        Icons.person_rounded,
        size: radius * 1.1,
        color: iconColor ?? AppColors.primaryGreen,
      ),
    );
  }
}
