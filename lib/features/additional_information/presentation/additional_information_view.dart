import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/detail_app_bar.dart';
import '../../../core/widgets/document_upload_card.dart';
import '../../../core/widgets/info_banner.dart';
import '../controllers/additional_information_controller.dart';
import '../widgets/action_required_card.dart';
import '../widgets/labeled_text_block.dart';

class AdditionalInformationView extends GetView<AdditionalInformationController> {
  const AdditionalInformationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DetailAppBar(title: 'Additional Information'),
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
                const ActionRequiredCard(
                  title: 'Additional Information Required',
                  message: 'Our loan specialists require additional '
                      'documentation before we can continue reviewing '
                      'your restructuring request.',
                ),
                const SizedBox(height: AppSpacing.xxl),
                Text('Request Details', style: AppTextStyles.titleLarge),
                const SizedBox(height: AppSpacing.lg),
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
                      LabeledTextBlock(
                        label: 'Requested Document',
                        value: request.requestedDocument,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      const Divider(height: 1),
                      const SizedBox(height: AppSpacing.md),
                      LabeledTextBlock(
                        label: 'Reason',
                        value: request.reason,
                        bold: false,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                Obx(
                  () => DocumentUploadCard(
                    title: 'Upload Requested Document',
                    typeChips: const ['PDF Only', 'Max 10 MB'],
                    placeholderTitle: 'Tap to upload your document',
                    placeholderSubtitle: 'PDF only · up to 10 MB',
                    selectedFile: controller.selectedDocument.value,
                    onTap: controller.pickDocument,
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                const InfoBanner(
                  message: 'Once submitted, your request will be reviewed '
                      'by Nova Bank. You may track its progress from the '
                      'Application Status screen.',
                ),
                const SizedBox(height: AppSpacing.xl),
                Obx(
                  () => ElevatedButton(
                    onPressed: controller.isFormValid && !controller.isSubmitting.value
                        ? controller.onSubmitPressed
                        : null,
                    child: controller.isSubmitting.value
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text('Submit Document'),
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
                    'You may cancel your restructuring request at any time '
                    'before a final decision is issued.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodySmall,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Center(
                  child: TextButton(
                    onPressed: controller.onBackToApplicationStatusPressed,
                    child: const Text('Back to Application Status'),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
