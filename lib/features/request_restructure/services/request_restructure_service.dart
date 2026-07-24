import '../../../core/state/mocked_application_state.dart';
import '../models/restructure_request_payload.dart';
import '../models/restructure_submission_result.dart';

/// Data source for submitting a restructuring request.
///
/// Currently mocked because the backend is not available yet. Once
/// ready, this will call `POST /requestRestructure` via Dio, keeping
/// the same method signature so [RequestRestructureRepository] does
/// not need to change. See BACKEND_REQUIREMENTS.md for the documented
/// contract — the request body must only ever contain
/// [RestructureRequestPayload]'s two fields; document files are never
/// passed to this layer.
///
/// A successful submission also updates the shared
/// [MockedApplicationState] (loan -> Under Review, new active
/// request) — simulating what a real backend call would cause, so
/// every other feature reading that shared state reflects it too.
class RequestRestructureService {
  RequestRestructureService(this._appState);

  final MockedApplicationState _appState;

  Future<RestructureSubmissionResult> submit(
    RestructureRequestPayload payload,
  ) async {
    final snapshot = _appState.recordSubmission();
    return RestructureSubmissionResult(
      requestId: snapshot.referenceNumber,
      submittedAt: snapshot.submittedAt,
      status: 'Submitted',
      estimatedReviewTime: '3-5 Business Days',
      nextStepMessage: 'Our loan specialists will review your request and '
          'notify you if additional information is required.',
    );
  }
}
