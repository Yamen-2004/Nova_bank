import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';

/// The light-blue informational notice box (navy circle "i" icon +
/// body text) that recurs across many screens in the design (loan
/// restructuring notices, submission confirmations, agreement notes).
/// Some occurrences (e.g. "What's Next?") include a bold [title] line
/// above the message.
class InfoBanner extends StatelessWidget {
  const InfoBanner({super.key, required this.message, this.title});

  final String? title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.infoBackground,
        borderRadius: AppRadius.mdRadius,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 18,
            height: 18,
            margin: const EdgeInsets.only(top: 2),
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.infoText,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.info_outline, color: Colors.white, size: 12),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null) ...[
                  Text(
                    title!,
                    style: AppTextStyles.titleMedium.copyWith(color: AppColors.infoText),
                  ),
                  const SizedBox(height: 2),
                ],
                Text(
                  message,
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.infoText),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
