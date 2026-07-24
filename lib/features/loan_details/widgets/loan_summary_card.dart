import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../core/state/loan_status.dart';

/// Top card on Loan Details: loan icon + name + status badge, then
/// the remaining balance.
class LoanSummaryCard extends StatelessWidget {
  const LoanSummaryCard({
    super.key,
    required this.name,
    required this.status,
    required this.remainingBalance,
    required this.currency,
  });

  final String name;
  final LoanStatus status;
  final double remainingBalance;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final isEligible = status == LoanStatus.eligibleForRestructuring;

    return Container(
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
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.avatarBackground,
                  borderRadius: AppRadius.mdRadius,
                ),
                child: const Icon(
                  Icons.home_rounded,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(name, style: AppTextStyles.titleMedium),
              ),
              const SizedBox(width: AppSpacing.sm),
              StatusBadge(
                label: isEligible ? 'Eligible for Restructuring' : 'Under Review',
                variant: isEligible
                    ? StatusBadgeVariant.success
                    : StatusBadgeVariant.warning,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          const Divider(height: 1),
          const SizedBox(height: AppSpacing.lg),
          Text('Remaining Balance', style: AppTextStyles.bodyMedium),
          const SizedBox(height: AppSpacing.xs),
          Text.rich(
            TextSpan(
              text: CurrencyFormatter.format(remainingBalance),
              style: AppTextStyles.displayLarge,
              children: [
                TextSpan(
                  text: ' $currency',
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
