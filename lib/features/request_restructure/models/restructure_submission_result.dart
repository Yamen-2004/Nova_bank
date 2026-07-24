/// The mocked confirmation returned after submitting a restructuring
/// request. Shaped to map onto a future `POST /requestRestructure`
/// response — see BACKEND_REQUIREMENTS.md. Rendered by the Submission
/// Confirmation screen.
class RestructureSubmissionResult {
  const RestructureSubmissionResult({
    required this.requestId,
    required this.submittedAt,
    required this.status,
    required this.estimatedReviewTime,
    required this.nextStepMessage,
  });

  final String requestId;
  final DateTime submittedAt;
  final String status;
  final String estimatedReviewTime;
  final String nextStepMessage;
}
