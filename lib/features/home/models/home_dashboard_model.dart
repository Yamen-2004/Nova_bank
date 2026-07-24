import 'account_model.dart';

/// Aggregate data required to render the Home dashboard screen.
/// Shaped to map directly onto a future `GET /home/dashboard` response.
class HomeDashboardModel {
  const HomeDashboardModel({
    required this.customerName,
    required this.greeting,
    required this.dateLabel,
    required this.totalBalance,
    required this.availableBalance,
    required this.monthlySpending,
    required this.currency,
    required this.accounts,
  });

  final String customerName;
  final String greeting;
  final String dateLabel;
  final double totalBalance;
  final double availableBalance;
  final double monthlySpending;
  final String currency;
  final List<AccountModel> accounts;
}
