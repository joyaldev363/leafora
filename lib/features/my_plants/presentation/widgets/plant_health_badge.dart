import 'package:flutter/material.dart';
import '../../../../app/theme/app_text_styles.dart';

/// Small visual status badge rendering plant health conditions.
class PlantHealthBadge extends StatelessWidget {
  const PlantHealthBadge({
    super.key,
    required this.status,
  });

  final String status;

  Color _resolveColor(String status) {
    final lower = status.toLowerCase();
    if (lower.contains('healthy') || lower.contains('thriving')) {
      return const Color(0xFF2E7D32);
    }
    if (lower.contains('water')) {
      return const Color(0xFF1976D2);
    }
    return const Color(0xFFED6C02);
  }

  @override
  Widget build(BuildContext context) {
    final color = _resolveColor(status);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6.0,
            height: 6.0,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4.0),
          Text(
            status,
            style: AppTextStyles.caption.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
              fontSize: 11.0,
            ),
          ),
        ],
      ),
    );
  }
}
