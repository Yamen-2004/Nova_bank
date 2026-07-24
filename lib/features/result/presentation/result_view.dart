import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/widgets/brand_mark.dart';
import '../../../core/widgets/checkbox_card.dart';
import '../../../core/widgets/detail_app_bar.dart';
import '../../../core/widgets/info_banner.dart';
import '../../../core/widgets/status_badge.dart';
import '../controllers/result_controller.dart';
import '../models/result_model.dart';
import '../models/result_status.dart';
import '../widgets/detail_row.dart';

class ResultView extends GetView<ResultController> {
  const ResultView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final result = controller.result.value;
      if (result == null) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }

      return result.status == ResultStatus.approved
          ? _ApprovedResult(result: result, controller: controller)
          : _RejectedResult(result: result, controller: controller);
    });
  }
}

class _StatusIcon extends StatelessWidget {
  const _StatusIcon({required this.badgeColor, required this.badgeIcon, this.badgeOutlined = false});

  final Color badgeColor;
  final IconData badgeIcon;
  final bool badgeOutlined;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      height: 120,
      child: Stack(
        children: [
          Container(
            width: 120,
            height: 120,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.avatarBackground,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.description_outlined, color: AppColors.primary, size: 40),
          ),
          Positioned(
            right: 28,
            bottom: 28,
            child: Container(
              width: 24,
              height: 24,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: badgeOutlined ? AppColors.surface : badgeColor,
                shape: BoxShape.circle,
                border: badgeOutlined ? Border.all(color: AppColors.border, width: 1.5) : null,
              ),
              child: Icon(
                badgeIcon,
                color: badgeOutlined ? AppColors.textMuted : Colors.white,
                size: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ApprovedResult extends StatelessWidget {
  const _ApprovedResult({required this.result, required this.controller});

  final ResultModel result;
  final ResultController controller;

  @override
  Widget build(BuildContext context) {
    final terms = result.approvedTerms!;

    return Scaffold(
      appBar: const DetailAppBar(title: 'Loan Restructuring Approved'),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: _StatusIcon(badgeColor: AppColors.success, badgeIcon: Icons.check_rounded),
              ),
              const SizedBox(height: AppSpacing.md),
              const Center(
                child: StatusBadge(label: 'Approved', variant: StatusBadgeVariant.success),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text('Congratulations!', style: AppTextStyles.headlineMedium, textAlign: TextAlign.center),
              const SizedBox(height: AppSpacing.sm),
              SizedBox(
                width: double.infinity,
                child: Text(
                  'Your loan restructuring request has been approved. '
                  'Please review your updated loan terms before making '
                  'your decision.',
                  style: AppTextStyles.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Text('Updated Loan Terms', style: AppTextStyles.titleLarge),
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
                    DetailRow(
                      label: 'Monthly Payment',
                      value: '${terms.monthlyPayment.toStringAsFixed(0)} ${terms.currency}',
                      valueColor: AppColors.primary,
                    ),
                    const Divider(height: 1),
                    DetailRow(label: 'Interest Rate', value: '${terms.interestRate.toStringAsFixed(2)}%'),
                    const Divider(height: 1),
                    DetailRow(label: 'Remaining Term', value: '${terms.remainingTermMonths} Months'),
                    const Divider(height: 1),
                    DetailRow(
                      label: 'Effective Date',
                      value: DateFormatter.formatLong(terms.effectiveDate),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              const InfoBanner(
                message: 'Please review your updated loan terms carefully. '
                    'Once accepted, your previous loan agreement will be '
                    'replaced with the new repayment agreement.',
              ),
              const SizedBox(height: AppSpacing.xl),
              Obx(
                () => CheckboxCard(
                  description: 'I have read and understood the updated loan '
                      'terms and I agree to proceed with the new repayment '
                      'agreement.',
                  value: controller.hasAgreedToTerms.value,
                  onChanged: controller.toggleAgreement,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Obx(
                () => ElevatedButton(
                  onPressed: controller.hasAgreedToTerms.value ? controller.onAcceptNewTermsPressed : null,
                  child: const Text('Accept New Terms'),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              OutlinedButton(
                onPressed: controller.onCancelRequestPressed,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.error,
                  side: const BorderSide(color: AppColors.error),
                ),
                child: const Text('Cancel Request'),
              ),
              const SizedBox(height: AppSpacing.sm),
              SizedBox(
                width: double.infinity,
                child: Text(
                  'You may cancel your restructuring request instead of '
                  'accepting the new loan agreement.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodySmall,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RejectedResult extends StatelessWidget {
  const _RejectedResult({required this.result, required this.controller});

  final ResultModel result;
  final ResultController controller;

  @override
  Widget build(BuildContext context) {
    final rejection = result.rejectionDetails!;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.xl),
          child: Column(
            children: [
              const BrandMark(),
              const SizedBox(height: AppSpacing.xl),
              const _StatusIcon(
                badgeColor: AppColors.textMuted,
                badgeIcon: Icons.access_time_rounded,
                badgeOutlined: true,
              ),
              const SizedBox(height: AppSpacing.md),
              const StatusBadge(label: 'Rejected', variant: StatusBadgeVariant.error),
              const SizedBox(height: AppSpacing.lg),
              Text('Request Not Approved', style: AppTextStyles.headlineMedium, textAlign: TextAlign.center),
              const SizedBox(height: AppSpacing.sm),
              SizedBox(
                width: double.infinity,
                child: Text(
                  'Unfortunately, your loan restructuring request could not '
                  'be approved after reviewing your submitted information.',
                  style: AppTextStyles.bodyMedium,
                  textAlign: TextAlign.center,
                ),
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
                    DetailRow(label: 'Application Reference', value: result.requestId),
                    const Divider(height: 1),
                    DetailRow(
                      label: 'Review Outcome',
                      value: 'Not Approved',
                      valueColor: AppColors.error,
                    ),
                    const Divider(height: 1),
                    DetailRow(label: 'Reason', value: rejection.reason),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              const InfoBanner(
                title: "What's Next?",
                message: 'You may submit a new restructuring request in the '
                    'future if your financial situation changes. If you '
                    'have any questions, please contact Nova Bank Support.',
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
