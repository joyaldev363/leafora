import 'package:flutter/material.dart';
import '../../../../app/theme/app_spacing.dart';

/// Full-width Sign Out button with subtle light red background and confirmation dialog.
class LogoutButton extends StatelessWidget {
  const LogoutButton({
    super.key,
    required this.isLoading,
    required this.onConfirmedSignOut,
  });

  final bool isLoading;
  final VoidCallback onConfirmedSignOut;

  void _showConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Sign Out',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        content: const Text(
          'Are you sure you want to sign out of your Leafora account? Your plant data and reminders will be safely preserved.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFC81E1E),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              Navigator.of(ctx).pop();
              onConfirmedSignOut();
            },
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50.0,
      child: OutlinedButton.icon(
        onPressed: isLoading ? null : () => _showConfirmation(context),
        icon: isLoading
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFC81E1E)),
                ),
              )
            : const Icon(
                Icons.logout_rounded,
                size: 20,
                color: Color(0xFFC81E1E),
              ),
        label: Text(
          isLoading ? 'Signing Out...' : 'Sign Out',
          style: const TextStyle(
            color: Color(0xFFC81E1E),
            fontWeight: FontWeight.w700,
            fontSize: 15.0,
          ),
        ),
        style: OutlinedButton.styleFrom(
          backgroundColor: const Color(0xFFFDE8E8),
          side: BorderSide(
            color: const Color(0xFFC81E1E).withValues(alpha: 0.25),
            width: 1.0,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.0),
          ),
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.space12),
        ),
      ),
    );
  }
}
