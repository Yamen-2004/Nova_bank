/// The mocked confirmation returned after cancelling a restructuring
/// request. Shaped to map onto a future `POST /cancelRestructure`
/// response — see BACKEND_REQUIREMENTS.md. Rendered by the
/// "Request Cancelled" screen.
class CancelRequestResult {
  const CancelRequestResult({
    required this.applicationReference,
    required this.status,
    required this.cancellationDateLabel,
  });

  final String applicationReference;
  final String status;
  final String cancellationDateLabel;
}
