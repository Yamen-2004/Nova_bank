/// The updated loan terms shown on the "Loan Restructuring Approved"
/// screen. Only present when [ResultModel.status] is
/// [ResultStatus.approved].
class ApprovedLoanTerms {
  const ApprovedLoanTerms({
    required this.monthlyPayment,
    required this.interestRate,
    required this.remainingTermMonths,
    required this.effectiveDate,
    required this.currency,
  });

  final double monthlyPayment;
  final double interestRate;
  final int remainingTermMonths;
  final DateTime effectiveDate;
  final String currency;
}
