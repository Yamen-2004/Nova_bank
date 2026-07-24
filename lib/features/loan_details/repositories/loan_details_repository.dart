import '../models/loan_details_model.dart';
import '../services/loan_details_service.dart';

/// Mediates between [LoanDetailsController] and the data source. Kept
/// as a thin pass-through today; once the backend is ready, this is
/// the layer that will handle caching, error mapping, etc. without
/// the controller needing to change.
class LoanDetailsRepository {
  LoanDetailsRepository(this._service);

  final LoanDetailsService _service;

  Future<LoanDetailsModel> getLoanDetails(String loanId) =>
      _service.fetchLoanDetails(loanId);
}
