import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';

/// The "Nova Bank" icon + wordmark lockup that recurs across multiple
/// design screens (home dashboard header, agreement/status result
/// screens). Centralized here since it is reused across features.
class BrandMark extends StatelessWidget {
  const BrandMark({
    super.key,
    this.iconSize = 32,
    this.showWordmark = true,
  });

  final double iconSize;
  final bool showWordmark;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: iconSize,
          height: iconSize,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: AppRadius.smRadius,
          ),
          child: Icon(
            Icons.home_rounded,
            color: AppColors.textOnPrimary,
            size: iconSize * 0.6,
          ),
        ),
        if (showWordmark) ...[
          const SizedBox(width: AppSpacing.sm),
          Text('Nova Bank', style: AppTextStyles.titleLarge),
        ],
      ],
    );
  }
}
