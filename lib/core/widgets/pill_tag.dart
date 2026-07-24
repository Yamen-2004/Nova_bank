import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';

/// A small, dot-less pill label used for lightweight tags such as
/// "Required" / "Optional" / file-type chips ("PDF", "Max 10 MB").
/// Distinct from [StatusBadge], which always shows a status dot.
class PillTag extends StatelessWidget {
  const PillTag({
    super.key,
    required this.label,
    this.foreground = AppColors.textSecondary,
    this.background = AppColors.divider,
  });

  const PillTag.required({super.key})
      : label = 'Required',
        foreground = AppColors.error,
        background = AppColors.errorBackground;

  const PillTag.optional({super.key})
      : label = 'Optional',
        foreground = AppColors.textSecondary,
        background = AppColors.divider;

  final String label;
  final Color foreground;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: AppRadius.pillRadius,
      ),
      child: Text(
        label,
        style: AppTextStyles.labelSmall.copyWith(color: foreground),
      ),
    );
  }
}
