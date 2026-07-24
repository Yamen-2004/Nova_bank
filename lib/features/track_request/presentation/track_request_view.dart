import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/detail_app_bar.dart';
import '../../../core/widgets/key_value_row.dart';
import '../../../core/widgets/status_badge.dart';
import '../controllers/track_request_controller.dart';
import '../widgets/bullet_item.dart';
import '../widgets/request_timeline.dart';

class TrackRequestView extends GetView<TrackRequestController> {
  const TrackRequestView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DetailAppBar(title: 'Application Status'),
      body: SafeArea(
        top: false,
        child: Obx(() {
          final request = controller.request.value;
          if (request == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.lg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Loan', style: AppTextStyles.bodySmall),
                              const SizedBox(height: 2),
                              Text(request.loanName, style: AppTextStyles.titleMedium),
                            ],
                          ),
                          StatusBadge(
                            label: request.applicationStatus,
                            variant: StatusBadgeVariant.warning,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      const Divider(height: 1),
                      KeyValueRow(
                        label: 'Application Reference',
                        value: request.applicationReference,
                      ),
                      KeyValueRow(label: 'Submitted Date', value: request.submittedDateLabel),
                      KeyValueRow(
                        label: 'Estimated Completion',
                        value: request.estimatedCompletion,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                Text('Application Timeline', style: AppTextStyles.titleLarge),
                const SizedBox(height: AppSpacing.lg),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: AppRadius.lgRadius,
                    boxShadow: AppShadows.card,
                  ),
                  child: RequestTimeline(steps: request.timeline),
                ),
                const SizedBox(height: AppSpacing.xxl),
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
                      Text('Latest Update', style: AppTextStyles.titleLarge),
                      const SizedBox(height: AppSpacing.sm),
                      Text(request.latestUpdateMessage, style: AppTextStyles.bodyMedium),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        'Last updated: ${request.lastUpdatedAt}',
                        style: AppTextStyles.bodySmall,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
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
                      Text("What's Next?", style: AppTextStyles.titleLarge),
                      const SizedBox(height: AppSpacing.sm),
                      for (final item in request.whatsNext) BulletItem(text: item),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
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
                    'You may cancel your request before the final decision is issued.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodySmall,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                ElevatedButton(
                  onPressed: controller.onBackToLoanDetailsPressed,
                  child: const Text('Back to Loan Details'),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
