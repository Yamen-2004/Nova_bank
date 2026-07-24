import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/brand_mark.dart';
import '../../../core/widgets/info_banner.dart';
import '../../../core/widgets/key_value_row.dart';
import '../../../core/widgets/status_badge.dart';
import '../controllers/cancel_request_result_controller.dart';

class CancelRequestResultView extends GetView<CancelRequestResultController> {
  const CancelRequestResultView({super.key});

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
              const BrandMark(),
              const SizedBox(height: AppSpacing.xl),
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
              const StatusBadge(label: 'Cancelled', variant: StatusBadgeVariant.neutral),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'Request Cancelled',
                style: AppTextStyles.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Your loan restructuring request has been cancelled '
                'successfully. Your existing loan agreement remains '
                'unchanged.',
                style: AppTextStyles.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xl),
              Align(
                alignment: Alignment.centerLeft,
                child: Text('Application Details', style: AppTextStyles.titleLarge),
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
                    KeyValueRow(
                      label: 'Application Reference',
                      value: result.applicationReference,
                    ),
                    const Divider(height: 1),
                    KeyValueRow(label: 'Status', value: result.status),
                    const Divider(height: 1),
                    KeyValueRow(
                      label: 'Cancellation Date',
                      value: result.cancellationDateLabel,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              const InfoBanner(
                title: "What's Next?",
                message: 'You may submit a new loan restructuring request '
                    'at any time through the Loans section if your '
                    'financial needs change.',
              ),
              const SizedBox(height: AppSpacing.xl),
              ElevatedButton(
                onPressed: controller.onBackToHomePressed,
                child: const Text('Back to Home'),
              ),
              const SizedBox(height: AppSpacing.md),
              OutlinedButton(
                onPressed: controller.onViewLoanDetailsPressed,
                child: const Text('View Loan Details'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
