/// The review outcome details shown on the "Request Not Approved"
/// screen. Only present when [ResultModel.status] is
/// [ResultStatus.rejected].
class RejectionDetails {
  const RejectionDetails({required this.reason});

  final String reason;
}
