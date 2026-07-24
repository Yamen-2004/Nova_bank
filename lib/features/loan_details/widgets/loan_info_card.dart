import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/widgets/key_value_row.dart';
import '../models/loan_details_model.dart';

/// The "Loan Information" card: original amount, rate, payment, term
/// and dates, each separated by a divider.
class LoanInfoCard extends StatelessWidget {
  const LoanInfoCard({super.key, required this.loan});

  final LoanDetailsModel loan;

  @override
  Widget build(BuildContext context) {
    final rows = [
      KeyValueRow(
        label: 'Original Loan Amount',
        value: '${CurrencyFormatter.format(loan.originalLoanAmount)} ${loan.currency}',
      ),
      KeyValueRow(
        label: 'Interest Rate',
        value: '${loan.interestRate.toStringAsFixed(2)}%',
      ),
      KeyValueRow(
        label: 'Monthly Payment',
        value: '${CurrencyFormatter.format(loan.monthlyPayment)} ${loan.currency}',
      ),
      KeyValueRow(
        label: 'Remaining Term',
        value: '${loan.remainingTermMonths} Months',
      ),
      KeyValueRow(
        label: 'Next Payment Date',
        value: DateFormatter.formatLong(loan.nextPaymentDate),
      ),
      KeyValueRow(
        label: 'Loan Start Date',
        value: DateFormatter.formatLong(loan.loanStartDate),
      ),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.lgRadius,
        boxShadow: AppShadows.card,
      ),
      child: Column(
        children: [
          for (int i = 0; i < rows.length; i++) ...[
            rows[i],
            if (i != rows.length - 1) const Divider(height: 1),
          ],
        ],
      ),
    );
  }
}
