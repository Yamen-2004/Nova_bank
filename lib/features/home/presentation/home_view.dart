import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/widgets/app_bottom_nav_bar.dart';
import '../controllers/home_controller.dart';
import '../widgets/account_list_tile.dart';
import '../widgets/balance_summary_card.dart';
import '../widgets/quick_action_button.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          final dashboard = controller.dashboard.value;
          if (dashboard == null) {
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${dashboard.greeting},',
                          style: AppTextStyles.bodyMedium,
                        ),
                        Text(
                          dashboard.customerName,
                          style: AppTextStyles.headlineLarge,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          dashboard.dateLabel,
                          style: AppTextStyles.bodySmall,
                        ),
                      ],
                    ),
                    Container(
                      width: 44,
                      height: 44,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          const Icon(
                            Icons.notifications_outlined,
                            color: AppColors.textPrimary,
                          ),
                          Positioned(
                            right: -1,
                            top: -1,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: AppColors.error,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                Obx(
                  () => BalanceSummaryCard(
                    totalBalance: dashboard.totalBalance,
                    availableBalance: dashboard.availableBalance,
                    monthlySpending: dashboard.monthlySpending,
                    currency: dashboard.currency,
                    isBalanceVisible: controller.isBalanceVisible.value,
                    onToggleVisibility: controller.toggleBalanceVisibility,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                Text('Quick Actions', style: AppTextStyles.titleLarge),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    QuickActionButton(
                      icon: Icons.swap_horiz_rounded,
                      label: 'Transfer',
                    ),
                    QuickActionButton(
                      icon: Icons.receipt_long_outlined,
                      label: 'Pay Bills',
                    ),
                    QuickActionButton(
                      icon: Icons.qr_code_scanner_rounded,
                      label: 'Scan QR',
                    ),
                    QuickActionButton(
                      icon: Icons.history_rounded,
                      label: 'History',
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xxl),
                Text('My Accounts', style: AppTextStyles.titleLarge),
                const SizedBox(height: AppSpacing.lg),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: dashboard.accounts.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: AppSpacing.md),
                  itemBuilder: (context, index) =>
                      AccountListTile(account: dashboard.accounts[index]),
                ),
              ],
            ),
          );
        }),
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: 0,
        onTap: (index) {
          // Only Home and Loan Details exist so far; the "My Loans"
          // list is a future feature, so Loans jumps straight to the
          // single mocked loan's details. Cards/Profile stay inert.
          if (index == 1) Get.toNamed(AppRoutes.loanDetails);
        },
      ),
    );
  }
}
