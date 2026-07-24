import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../models/account_model.dart';

/// A single account row in the Home dashboard's "My Accounts" list.
class AccountListTile extends StatelessWidget {
  const AccountListTile({super.key, required this.account, this.onTap});

  final AccountModel account;
  final VoidCallback? onTap;

  IconData get _icon {
    switch (account.type) {
      case AccountType.current:
        return Icons.credit_card_rounded;
      case AccountType.savings:
        return Icons.home_rounded;
    }
  }

  Color get _iconBackground {
    switch (account.type) {
      case AccountType.current:
        return AppColors.avatarBackground;
      case AccountType.savings:
        return AppColors.warningBackground;
    }
  }

  Color get _iconColor {
    switch (account.type) {
      case AccountType.current:
        return AppColors.primary;
      case AccountType.savings:
        return AppColors.warning;
    }
  }

  String _formatAmount(double value) {
    final wholeAndDecimal = value.toStringAsFixed(2).split('.');
    final whole = wholeAndDecimal[0];
    final buffer = StringBuffer();
    for (int i = 0; i < whole.length; i++) {
      final remaining = whole.length - i;
      if (i != 0 && remaining % 3 == 0) buffer.write(',');
      buffer.write(whole[i]);
    }
    return buffer.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: AppRadius.lgRadius,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.lgRadius,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            borderRadius: AppRadius.lgRadius,
            boxShadow: AppShadows.card,
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: _iconBackground,
                  borderRadius: AppRadius.mdRadius,
                ),
                child: Icon(_icon, color: _iconColor, size: 20),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(account.name, style: AppTextStyles.titleMedium),
                    const SizedBox(height: 2),
                    Text(account.maskedNumber, style: AppTextStyles.bodySmall),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Balance', style: AppTextStyles.bodySmall),
                  const SizedBox(height: 2),
                  Text(
                    '${_formatAmount(account.balance)} ${account.currency}',
                    style: AppTextStyles.titleMedium,
                  ),
                ],
              ),
              const SizedBox(width: AppSpacing.sm),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
