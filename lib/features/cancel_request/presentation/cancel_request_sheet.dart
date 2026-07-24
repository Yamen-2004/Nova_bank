import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';

/// The "Cancel Request?" confirmation bottom sheet. Shown from any
/// screen that offers a "Cancel Request" action (Track Your Request,
/// Additional Information) — driven entirely by the passed-in
/// [isCancelling] flag and callbacks rather than a specific
/// controller, so it isn't tied to one screen.
class CancelRequestSheet extends StatelessWidget {
  const CancelRequestSheet({
    super.key,
    required this.isCancelling,
    required this.onKeep,
    required this.onConfirm,
  });

  final RxBool isCancelling;
  final VoidCallback onKeep;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.xl,
        right: AppSpacing.xl,
        top: AppSpacing.sm,
        bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.xxl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 4,
            margin: const EdgeInsets.only(bottom: AppSpacing.lg),
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: AppRadius.pillRadius,
            ),
          ),
          Container(
            width: 56,
            height: 56,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.errorBackground,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.error_outline_rounded, color: AppColors.error, size: 28),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Cancel Request?', style: AppTextStyles.headlineMedium),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Are you sure you want to cancel your loan restructuring '
            'request? This action cannot be undone.',
            style: AppTextStyles.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.xl),
          OutlinedButton(
            onPressed: onKeep,
            child: const Text('Keep Request'),
          ),
          const SizedBox(height: AppSpacing.md),
          Obx(
            () => ElevatedButton(
              onPressed: isCancelling.value ? null : onConfirm,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error,
                disabledBackgroundColor: AppColors.error,
              ),
              child: isCancelling.value
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                    )
                  : const Text('Yes, Cancel Request'),
            ),
          ),
        ],
      ),
    );
  }
}
