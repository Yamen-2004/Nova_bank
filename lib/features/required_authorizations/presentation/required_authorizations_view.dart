import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/checkbox_card.dart';
import '../../../core/widgets/detail_app_bar.dart';
import '../../../core/widgets/info_banner.dart';
import '../controllers/required_authorizations_controller.dart';

class RequiredAuthorizationsView extends GetView<RequiredAuthorizationsController> {
  const RequiredAuthorizationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DetailAppBar(title: 'Loan Restructuring'),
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
              Center(
                child: SizedBox(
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
                        child: const Icon(
                          Icons.description_outlined,
                          color: AppColors.primary,
                          size: 40,
                        ),
                      ),
                      Positioned(
                        right: 28,
                        bottom: 28,
                        child: Container(
                          width: 24,
                          height: 24,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check_rounded,
                            color: Colors.white,
                            size: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'Loan Restructuring',
                style: AppTextStyles.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.sm),
              SizedBox(
                width: double.infinity,
                child: Text(
                  'Restructuring your loan may help adjust your repayment '
                  'plan based on your current financial situation. Please '
                  'review the required authorizations below before '
                  'continuing.',
                  style: AppTextStyles.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Text('Required Authorizations', style: AppTextStyles.titleLarge),
              const SizedBox(height: AppSpacing.lg),
              Obx(
                () => CheckboxCard(
                  title: 'Credit Report Authorization',
                  description: 'I authorize Nova Bank to access my CRIF '
                      'credit report for the purpose of reviewing my loan '
                      'restructuring request.',
                  value: controller.creditReportAuthorized.value,
                  onChanged: controller.toggleCreditReportAuthorization,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Obx(
                () => CheckboxCard(
                  title: 'Social Security Verification',
                  description: 'I confirm that I am registered with the '
                      'Social Security Corporation and authorize Nova Bank '
                      'to verify my registration.',
                  value: controller.socialSecurityAuthorized.value,
                  onChanged: controller.toggleSocialSecurityAuthorization,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              const InfoBanner(
                message: 'Your information will only be used to evaluate '
                    'your restructuring request and handled securely '
                    'according to Nova Bank\'s privacy policy.',
              ),
              const SizedBox(height: AppSpacing.xl),
              Obx(
                () => ElevatedButton(
                  onPressed: controller.isFormValid ? controller.onContinuePressed : null,
                  child: const Text('Continue'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
