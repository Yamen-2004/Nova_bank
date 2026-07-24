import '../models/account_model.dart';
import '../models/home_dashboard_model.dart';

/// Data source for the Home dashboard.
///
/// Currently returns local mocked data because the backend is not
/// available yet. Once ready, this class will be replaced with an
/// implementation that calls the real API via Dio, while keeping the
/// same method signature so [HomeRepository] does not need to change.
class HomeService {
  Future<HomeDashboardModel> fetchDashboard() async {
    return const HomeDashboardModel(
      customerName: 'Naser',
      greeting: 'Good Morning',
      dateLabel: 'Tuesday, July 21',
      totalBalance: 23450.75,
      availableBalance: 18900,
      monthlySpending: 4550,
      currency: 'JOD',
      accounts: [
        AccountModel(
          id: 'acc-current-4589',
          name: 'Current Account',
          maskedNumber: '•••• 4589',
          balance: 12400,
          currency: 'JOD',
          type: AccountType.current,
        ),
        AccountModel(
          id: 'acc-savings-9032',
          name: 'Savings Account',
          maskedNumber: '•••• 9032',
          balance: 11050,
          currency: 'JOD',
          type: AccountType.savings,
        ),
      ],
    );
  }
}
