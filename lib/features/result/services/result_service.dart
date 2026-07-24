import '../models/approved_loan_terms.dart';
import '../models/result_model.dart';
import '../models/result_status.dart';

/// Data source for the Final Result screen.
///
/// A temporary, simple mocked placeholder — the backend does not
/// exist yet. Its single method mirrors the exact contract documented
/// for `GET /restructureRequests/{id}/result` in
/// BACKEND_REQUIREMENTS.md. When the backend is ready, swapping this
/// class for a `ResultApiService` that calls that endpoint via Dio
/// should be the only change required — [ResultRepository] and
/// [ResultController] don't need to change, since they only depend on
/// this method's signature and [ResultModel]'s shape.
///
/// No new mocked workflow or shared application state is introduced
/// here — this mock is self-contained and doesn't read or write
/// `MockedApplicationState`.
class ResultService {
  Future<ResultModel> getResult(String requestId) async {
    return ResultModel(
      requestId: requestId,
      status: ResultStatus.approved,
      decidedAt: DateTime(2026, 8, 1),
      approvedTerms: ApprovedLoanTerms(
        monthlyPayment: 320,
        interestRate: 4.80,
        remainingTermMonths: 60,
        effectiveDate: DateTime(2026, 8, 1),
        currency: 'JOD',
      ),
    );
  }
}
