import '../../../core/state/mocked_application_state.dart';
import '../models/loan_details_model.dart';

/// Data source for the Loan Details screen.
///
/// Currently returns local mocked data because the backend is not
/// available yet. Once ready, this will call `GET /loans/details/{id}`
/// via Dio, keeping the same method signature so [LoanDetailsRepository]
/// does not need to change. See BACKEND_REQUIREMENTS.md for the
/// documented contract.
///
/// `status` is read from the shared [MockedApplicationState] rather
/// than hardcoded, so this screen reflects the loan's real current
/// state (e.g. after a restructuring request has been submitted or
/// cancelled) instead of always mocking the same value.
class LoanDetailsService {
  LoanDetailsService(this._appState);

  final MockedApplicationState _appState;

  Future<LoanDetailsModel> fetchLoanDetails(String loanId) async {
    return LoanDetailsModel(
      id: loanId,
      name: 'Home Loan',
      status: _appState.loanStatus.value,
      remainingBalance: 15000,
      originalLoanAmount: 20000,
      interestRate: 5.25,
      monthlyPayment: 420,
      remainingTermMonths: 48,
      nextPaymentDate: DateTime(2026, 8, 25),
      loanStartDate: DateTime(2023, 1, 12),
      currency: 'JOD',
    );
  }
}
