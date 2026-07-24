import '../../../core/state/mocked_application_state.dart';
import '../../../core/utils/date_formatter.dart';
import '../models/cancel_request_result.dart';

/// Data source for cancelling a restructuring request.
///
/// Currently mocked because the backend is not available yet. Once
/// ready, this will call `POST /cancelRestructure` via Dio, keeping
/// the same method signature so [CancelRequestRepository] does not
/// need to change. See BACKEND_REQUIREMENTS.md for the documented
/// contract.
///
/// A successful cancellation also resets the shared
/// [MockedApplicationState] (loan -> Eligible for Restructuring again,
/// active request cleared) — this is the "explicit reset" the active
/// request otherwise stays available until.
class CancelRequestService {
  CancelRequestService(this._appState);

  final MockedApplicationState _appState;

  Future<CancelRequestResult> cancel(String requestId) async {
    final result = CancelRequestResult(
      applicationReference: requestId,
      status: 'Cancelled Successfully',
      cancellationDateLabel: DateFormatter.formatLong(DateTime.now()),
    );
    _appState.recordCancellation();
    return result;
  }
}
