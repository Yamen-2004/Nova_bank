import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/detail_app_bar.dart';
import '../controllers/loan_details_controller.dart';
import '../../../core/state/loan_status.dart';
import '../widgets/loan_info_card.dart';
import '../widgets/loan_summary_card.dart';

class LoanDetailsView extends GetView<LoanDetailsController> {
  const LoanDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DetailAppBar(title: 'Loan Details'),
      body: SafeArea(
        top: false,
        child: Obx(() {
          final loan = controller.loan.value;
          if (loan == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final isEligible = loan.status == LoanStatus.eligibleForRestructuring;

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.lg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LoanSummaryCard(
                  name: loan.name,
                  status: loan.status,
                  remainingBalance: loan.remainingBalance,
                  currency: loan.currency,
                ),
                const SizedBox(height: AppSpacing.xxl),
                Text('Loan Information', style: AppTextStyles.titleLarge),
                const SizedBox(height: AppSpacing.lg),
                LoanInfoCard(loan: loan),
                const SizedBox(height: AppSpacing.xxl),
                ElevatedButton(
                  onPressed: controller.onPrimaryActionPressed,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(isEligible ? 'Restructure Loan' : 'Track Restructuring'),
                      const SizedBox(width: AppSpacing.sm),
                      const Icon(Icons.arrow_forward_rounded, size: 18),
                    ],
                  ),
                ),
                if (!isEligible) ...[
                  const SizedBox(height: AppSpacing.md),
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      'Your restructuring request is currently being reviewed by our team.',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodySmall,
                    ),
                  ),
                ],
              ],
            ),
          );
        }),
      ),
    );
  }
}
