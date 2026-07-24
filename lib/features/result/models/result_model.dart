import 'approved_loan_terms.dart';
import 'rejection_details.dart';
import 'result_status.dart';

/// The final decision on a restructuring request. Shaped to map
/// directly onto a future `GET /restructureRequests/{id}/result`
/// response — a discriminated union: exactly one of [approvedTerms] /
/// [rejectionDetails] is non-null, matching [status]. See
/// BACKEND_REQUIREMENTS.md for the full contract.
class ResultModel {
  const ResultModel({
    required this.requestId,
    required this.status,
    required this.decidedAt,
    this.approvedTerms,
    this.rejectionDetails,
  });

  final String requestId;
  final ResultStatus status;
  final DateTime decidedAt;
  final ApprovedLoanTerms? approvedTerms;
  final RejectionDetails? rejectionDetails;
}
