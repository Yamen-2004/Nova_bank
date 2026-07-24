import 'timeline_step.dart';

/// Fields shown on the Application Status ("Track Your Request")
/// screen. Shaped to map directly onto a future
/// `GET /trackRestructureRequest` response — see BACKEND_REQUIREMENTS.md.
class TrackRequestModel {
  const TrackRequestModel({
    required this.loanName,
    required this.applicationStatus,
    required this.applicationReference,
    required this.submittedDateLabel,
    required this.estimatedCompletion,
    required this.timeline,
    required this.latestUpdateMessage,
    required this.lastUpdatedAt,
    required this.whatsNext,
  });

  final String loanName;
  final String applicationStatus;
  final String applicationReference;
  final String submittedDateLabel;
  final String estimatedCompletion;
  final List<TimelineStep> timeline;
  final String latestUpdateMessage;
  final String lastUpdatedAt;
  final List<String> whatsNext;
}
