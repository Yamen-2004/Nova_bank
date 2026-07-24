import '../../../core/state/loan_status.dart';

/// Fields shown on the Loan Details screen. Shaped to map directly
/// onto a future `GET /loans/details/{id}` response.
class LoanDetailsModel {
  const LoanDetailsModel({
    required this.id,
    required this.name,
    required this.status,
    required this.remainingBalance,
    required this.originalLoanAmount,
    required this.interestRate,
    required this.monthlyPayment,
    required this.remainingTermMonths,
    required this.nextPaymentDate,
    required this.loanStartDate,
    required this.currency,
  });

  final String id;
  final String name;
  final LoanStatus status;
  final double remainingBalance;
  final double originalLoanAmount;
  final double interestRate;
  final double monthlyPayment;
  final int remainingTermMonths;
  final DateTime nextPaymentDate;
  final DateTime loanStartDate;
  final String currency;
}
