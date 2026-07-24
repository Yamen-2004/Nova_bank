import '../../../core/state/mocked_application_state.dart';
import '../models/additional_information_request.dart';

/// Data source for the Additional Information screen.
///
/// Currently mocked because the backend is not available yet. Once
/// ready, [fetchRequest] and [submit] will call the real endpoints via
/// Dio, keeping the same method signatures so
/// [AdditionalInformationRepository] does not need to change. See
/// BACKEND_REQUIREMENTS.md for the documented `POST
/// /additionalInformation` contract.
///
/// A successful [submit] moves the shared [MockedApplicationState]'s
/// active request back to Under Review — answering the specialist's
/// follow-up doesn't resolve the application, just unblocks it.
class AdditionalInformationService {
  AdditionalInformationService(this._appState);

  final MockedApplicationState _appState;

  Future<AdditionalInformationRequest> fetchRequest() async {
    return const AdditionalInformationRequest(
      requestedDocument: 'Updated Salary Statement (Last 30 Days)',
      reason: 'The previously submitted salary statement is outdated and '
          'cannot be used for verification.',
    );
  }

  Future<void> submit() async {
    _appState.recordAdditionalInformationSubmitted();
  }
}
