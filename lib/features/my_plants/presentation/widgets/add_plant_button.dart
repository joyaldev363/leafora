import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';

/// Floating action button to initiate the Add Plant 3-step workflow.
class AddPlantFloatingButton extends StatelessWidget {
  const AddPlantFloatingButton({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: onPressed,
      backgroundColor: AppColors.primaryGreen,
      foregroundColor: Colors.white,
      elevation: 3,
      icon: const Icon(Icons.add_rounded, size: 24),
      label: const Text(
        'Add Plant',
        style: TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w600,
          fontSize: 15.0,
        ),
      ),
    );
  }
}
