import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';

/// Semantic color grouping for [StatusBadge], matching the recurring
/// pill-shaped status labels used throughout the design (e.g.
/// "Eligible for Restructuring", "Under Review", "Approved", "Rejected").
enum StatusBadgeVariant { success, warning, error, neutral, info }

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.label, required this.variant});

  final String label;
  final StatusBadgeVariant variant;

  Color get _foreground {
    switch (variant) {
      case StatusBadgeVariant.success:
        return AppColors.success;
      case StatusBadgeVariant.warning:
        return AppColors.warning;
      case StatusBadgeVariant.error:
        return AppColors.error;
      case StatusBadgeVariant.neutral:
        return AppColors.textSecondary;
      case StatusBadgeVariant.info:
        return AppColors.infoText;
    }
  }

  Color get _background {
    switch (variant) {
      case StatusBadgeVariant.success:
        return AppColors.successBackground;
      case StatusBadgeVariant.warning:
        return AppColors.warningBackground;
      case StatusBadgeVariant.error:
        return AppColors.errorBackground;
      case StatusBadgeVariant.neutral:
        return AppColors.divider;
      case StatusBadgeVariant.info:
        return AppColors.infoBackground;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: _background,
        borderRadius: AppRadius.pillRadius,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: _foreground, shape: BoxShape.circle),
          ),
          const SizedBox(width: AppSpacing.xs),
          Text(label, style: AppTextStyles.labelMedium.copyWith(color: _foreground)),
        ],
      ),
    );
  }
}
