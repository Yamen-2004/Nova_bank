import 'request_tracking_stage.dart';

/// A snapshot of the single active restructuring request in this
/// mocked session, held by `MockedApplicationState.activeRequest`.
/// `null` when no request has been submitted (or after one has been
/// cancelled).
class RestructuringRequestSnapshot {
  const RestructuringRequestSnapshot({
    required this.referenceNumber,
    required this.submittedAt,
    required this.trackingStage,
  });

  final String referenceNumber;
  final DateTime submittedAt;
  final RequestTrackingStage trackingStage;
}
