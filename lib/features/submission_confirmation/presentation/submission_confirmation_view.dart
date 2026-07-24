import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/info_banner.dart';
import '../../../core/widgets/status_badge.dart';
import '../controllers/submission_confirmation_controller.dart';
import '../widgets/icon_info_row.dart';

class SubmissionConfirmationView extends GetView<SubmissionConfirmationController> {
  const SubmissionConfirmationView({super.key});

  @override
  Widget build(BuildContext context) {
    final result = controller.result;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.xl,
          ),
          child: Column(
            children: [
              Container(
                width: 120,
                height: 120,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.avatarBackground,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.description_outlined,
                  color: AppColors.primary,
                  size: 40,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.successBackground,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: AppColors.success,
                  size: 24,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'Request Submitted Successfully',
                style: AppTextStyles.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                "We've received your loan restructuring request and our "
                'team will begin reviewing it shortly.',
                style: AppTextStyles.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xl),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: AppRadius.lgRadius,
                  boxShadow: AppShadows.card,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Application Reference', style: AppTextStyles.bodySmall),
                            const SizedBox(height: 4),
                            Text(result.requestId, style: AppTextStyles.headlineLarge),
                          ],
                        ),
                        InkWell(
                          onTap: controller.copyReferenceNumber,
                          borderRadius: AppRadius.smRadius,
                          child: Container(
                            width: 36,
                            height: 36,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: AppColors.avatarBackground,
                              borderRadius: AppRadius.smRadius,
                            ),
                            child: const Icon(
                              Icons.copy_outlined,
                              color: AppColors.primary,
                              size: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    const Divider(height: 1),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Keep this reference number for future inquiries.',
                      style: AppTextStyles.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              Align(
                alignment: Alignment.centerLeft,
                child: Text('Review Information', style: AppTextStyles.titleLarge),
              ),
              const SizedBox(height: AppSpacing.lg),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: AppRadius.lgRadius,
                  boxShadow: AppShadows.card,
                ),
                child: Column(
                  children: [
                    IconInfoRow(
                      icon: Icons.access_time_rounded,
                      label: 'Estimated Review Time',
                      content: Text(result.estimatedReviewTime, style: AppTextStyles.titleMedium),
                    ),
                    const Divider(height: 1),
                    IconInfoRow(
                      icon: Icons.credit_card_rounded,
                      label: 'Current Status',
                      content: StatusBadge(label: result.status, variant: StatusBadgeVariant.info),
                    ),
                    const Divider(height: 1),
                    IconInfoRow(
                      icon: Icons.arrow_forward_rounded,
                      label: 'Next Step',
                      content: Text(result.nextStepMessage, style: AppTextStyles.bodyMedium),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              const InfoBanner(
                message: 'Once submitted, your request will be reviewed by '
                    'Nova Bank. You may track its progress from the '
                    'Application Status screen.',
              ),
              const SizedBox(height: AppSpacing.xl),
              ElevatedButton(
                onPressed: controller.onTrackApplicationPressed,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text('Track Application'),
                    SizedBox(width: AppSpacing.sm),
                    Icon(Icons.arrow_forward_rounded, size: 18),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              OutlinedButton(
                onPressed: controller.onBackToHomePressed,
                child: const Text('Back to Home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
