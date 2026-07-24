import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';

/// The navy "Total Balance" card shown at the top of the Home dashboard.
class BalanceSummaryCard extends StatelessWidget {
  const BalanceSummaryCard({
    super.key,
    required this.totalBalance,
    required this.availableBalance,
    required this.monthlySpending,
    required this.currency,
    required this.isBalanceVisible,
    required this.onToggleVisibility,
  });

  final double totalBalance;
  final double availableBalance;
  final double monthlySpending;
  final String currency;
  final bool isBalanceVisible;
  final VoidCallback onToggleVisibility;

  String _formatAmount(double value) {
    final wholeAndDecimal = value.toStringAsFixed(2).split('.');
    final whole = wholeAndDecimal[0];
    final buffer = StringBuffer();
    for (int i = 0; i < whole.length; i++) {
      final remaining = whole.length - i;
      if (i != 0 && remaining % 3 == 0) buffer.write(',');
      buffer.write(whole[i]);
    }
    return '${buffer.toString()}.${wholeAndDecimal[1]}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: AppRadius.xlRadius,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: -40,
            top: -40,
            child: Container(
              width: 140,
              height: 140,
              decoration: const BoxDecoration(
                color: Colors.white10,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total Balance',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: Colors.white70,
                    ),
                  ),
                  GestureDetector(
                    onTap: onToggleVisibility,
                    child: Container(
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      decoration: const BoxDecoration(
                        color: Colors.white24,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isBalanceVisible
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text.rich(
                TextSpan(
                  text: isBalanceVisible
                      ? _formatAmount(totalBalance)
                      : '••••••',
                  style: AppTextStyles.displayLarge.copyWith(
                    color: Colors.white,
                  ),
                  children: [
                    TextSpan(
                      text: ' $currency',
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              const Divider(color: Colors.white24, height: 1),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  Expanded(
                    child: _SummaryStat(
                      dotColor: AppColors.success,
                      label: 'Available Balance',
                      value: isBalanceVisible
                          ? '${_formatAmount(availableBalance)} $currency'
                          : '•••• $currency',
                      alignment: CrossAxisAlignment.start,
                    ),
                  ),
                  Expanded(
                    child: _SummaryStat(
                      dotColor: AppColors.warningBorder,
                      label: 'This Month Spending',
                      value: isBalanceVisible
                          ? '${_formatAmount(monthlySpending)} $currency'
                          : '•••• $currency',
                      alignment: CrossAxisAlignment.end,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryStat extends StatelessWidget {
  const _SummaryStat({
    required this.dotColor,
    required this.label,
    required this.value,
    required this.alignment,
  });

  final Color dotColor;
  final String label;
  final String value;
  final CrossAxisAlignment alignment;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignment,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
            ),
            const SizedBox(width: AppSpacing.xs),
            Text(
              label,
              style: AppTextStyles.bodySmall.copyWith(color: Colors.white70),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          value,
          style: AppTextStyles.titleMedium.copyWith(color: Colors.white),
        ),
      ],
    );
  }
}
