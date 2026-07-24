/// What the (mocked) loan specialist is asking the customer for,
/// shown on the Additional Information screen. Shaped to map
/// directly onto a future `GET` for the flagged request's details.
class AdditionalInformationRequest {
  const AdditionalInformationRequest({
    required this.requestedDocument,
    required this.reason,
  });

  final String requestedDocument;
  final String reason;
}
