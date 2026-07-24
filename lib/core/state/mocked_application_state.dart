import 'package:get/get.dart';
import 'loan_status.dart';
import 'request_tracking_stage.dart';
import 'restructuring_request_snapshot.dart';

/// The shared, in-memory mocked application state for the current
/// session — the single source of truth for the demo customer's loan
/// status and restructuring request, so every feature reflects the
/// same lifecycle instead of each mocking its own independent copy.
///
/// Registered once as a permanent GetX service (see `main.dart`) so
/// it survives navigation for the lifetime of the app session. Never
/// persisted to disk — it intentionally resets on a fresh app launch.
///
/// This is where a real backend integration would stop being needed:
/// once `POST /requestRestructure` etc. are real, [recordSubmission]
/// and [recordCancellation] go away and every feature's service reads
/// the loan/request state from the API response instead.
class MockedApplicationState extends GetxService {
  static const String mockedReferenceNumber = 'LR-2026-004582';

  final Rx<LoanStatus> loanStatus = LoanStatus.eligibleForRestructuring.obs;
  final Rxn<RestructuringRequestSnapshot> activeRequest =
      Rxn<RestructuringRequestSnapshot>();

  /// Called after a successful (mocked) `POST /requestRestructure`.
  /// Moves the loan to Under Review and starts tracking a new request.
  RestructuringRequestSnapshot recordSubmission() {
    final snapshot = RestructuringRequestSnapshot(
      referenceNumber: mockedReferenceNumber,
      submittedAt: DateTime.now(),
      trackingStage: RequestTrackingStage.underReview,
    );
    loanStatus.value = LoanStatus.underReview;
    activeRequest.value = snapshot;
    return snapshot;
  }

  /// Called after a successful (mocked) `POST /cancelRestructure` —
  /// the explicit reset a request stays available until: the loan
  /// becomes eligible again and the active request is cleared.
  void recordCancellation() {
    loanStatus.value = LoanStatus.eligibleForRestructuring;
    activeRequest.value = null;
  }

  /// Simulates the (mocked) backend flagging the active request as
  /// needing more information from the customer. No admin UI in this
  /// build calls this — it's the integration point a real backend
  /// notification/poll would eventually drive.
  void flagAdditionalInformationRequired() {
    final current = activeRequest.value;
    if (current == null) return;
    activeRequest.value = RestructuringRequestSnapshot(
      referenceNumber: current.referenceNumber,
      submittedAt: current.submittedAt,
      trackingStage: RequestTrackingStage.additionalInformationRequired,
    );
  }

  /// Called after a successful (mocked) `POST /additionalInformation`.
  /// The request returns to Under Review — it does not resolve the
  /// application, just answers the specialist's follow-up.
  void recordAdditionalInformationSubmitted() {
    final current = activeRequest.value;
    if (current == null) return;
    activeRequest.value = RestructuringRequestSnapshot(
      referenceNumber: current.referenceNumber,
      submittedAt: current.submittedAt,
      trackingStage: RequestTrackingStage.underReview,
    );
  }
}
