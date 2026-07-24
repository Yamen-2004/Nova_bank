import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/detail_app_bar.dart';
import '../controllers/request_restructure_controller.dart';
import '../../../core/widgets/document_upload_card.dart';

class RequestRestructureView extends GetView<RequestRestructureController> {
  const RequestRestructureView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DetailAppBar(title: 'Restructuring Request'),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.lg,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Please provide the required information below to help us '
                'evaluate your loan restructuring request.',
                style: AppTextStyles.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.xl),
              Text('Restructuring Type', style: AppTextStyles.titleMedium),
              const SizedBox(height: AppSpacing.sm),
              Obx(
                () => DropdownButtonFormField<String>(
                  initialValue: controller.restructuringType.value,
                  hint: const Text('Select restructuring type'),
                  items: [
                    for (final type in RequestRestructureController.restructuringTypes)
                      DropdownMenuItem(value: type, child: Text(type)),
                  ],
                  onChanged: controller.selectRestructuringType,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Text('Tell us about your situation', style: AppTextStyles.titleMedium),
              const SizedBox(height: AppSpacing.sm),
              TextFormField(
                maxLines: 4,
                onChanged: controller.updateReason,
                decoration: const InputDecoration(
                  hintText: "Briefly explain why you're requesting loan restructuring...",
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Obx(
                () => DocumentUploadCard(
                  title: 'Additional Supporting Documents',
                  isRequired: false,
                  helperText: 'Upload any additional documents that may support your request.',
                  typeChips: const ['PDF', 'JPG', 'PNG', 'DOCX'],
                  placeholderTitle: 'Tap to upload or drag and drop files',
                  placeholderSubtitle: 'PDF, JPG, PNG or DOCX',
                  selectedFile: controller.supportingDocument.value,
                  onTap: controller.pickSupportingDocument,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Obx(
                () => DocumentUploadCard(
                  title: 'Salary Statement',
                  isRequired: true,
                  helperText: 'Upload your latest salary statement in PDF format.',
                  typeChips: const ['PDF Only', 'Max 10 MB'],
                  placeholderTitle: 'Tap to upload salary statement',
                  placeholderSubtitle: 'PDF only · up to 10 MB',
                  selectedFile: controller.salaryStatement.value,
                  onTap: controller.pickSalaryStatement,
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              Obx(
                () => ElevatedButton(
                  onPressed: controller.isFormValid && !controller.isSubmitting.value
                      ? controller.onContinuePressed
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
                      : const Text('Continue'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
