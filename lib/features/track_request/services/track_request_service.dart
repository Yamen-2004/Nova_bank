import '../../../core/state/mocked_application_state.dart';
import '../../../core/utils/date_formatter.dart';
import '../models/timeline_step.dart';
import '../models/track_request_model.dart';

/// Data source for the Application Status / Track Your Request screen.
///
/// Currently returns local mocked data because the backend is not
/// available yet. Once ready, this will call
/// `GET /trackRestructureRequest` via Dio, keeping the same method
/// signature so [TrackRequestRepository] does not need to change.
///
/// The submitted date is read from the shared [MockedApplicationState]
/// (set when the request was actually submitted) rather than a fixed
/// literal, so it reflects the real mocked lifecycle. The rest of this
/// screen's copy (estimated completion, latest update, what's next) is
/// static mock content — the design doesn't evidence it varying.
class TrackRequestService {
  TrackRequestService(this._appState);

  final MockedApplicationState _appState;

  Future<TrackRequestModel> fetchTrackingStatus(String requestId) async {
    final submittedAt = _appState.activeRequest.value!.submittedAt;

    return TrackRequestModel(
      loanName: 'Home Loan',
      applicationStatus: 'Under Review',
      applicationReference: requestId,
      submittedDateLabel: DateFormatter.formatLong(submittedAt),
      estimatedCompletion: '3-5 Business Days',
      timeline: [
        TimelineStep(
          title: 'Request Submitted',
          status: TimelineStepStatus.completed,
          badgeLabel: 'Completed',
          subtitle: DateFormatter.formatShort(submittedAt),
        ),
        const TimelineStep(
          title: 'Under Review',
          status: TimelineStepStatus.current,
          badgeLabel: 'Current Step',
          subtitle: 'Your restructuring request is currently being '
              'reviewed by our loan specialists.',
        ),
        const TimelineStep(
          title: 'Decision Pending',
          status: TimelineStepStatus.upcoming,
          badgeLabel: 'Waiting',
          subtitle: "We'll notify you once a final decision has been made.",
        ),
      ],
      latestUpdateMessage: 'Your application is currently under review. '
          'No action is required from you at this time.',
      lastUpdatedAt: 'Today, 2:35 PM',
      whatsNext: const [
        'Our team reviews your submitted information.',
        'Additional documents may be requested if needed.',
        "You'll receive a notification once a decision has been made.",
      ],
    );
  }
}
