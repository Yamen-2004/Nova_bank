import '../models/restructure_request_payload.dart';
import '../models/restructure_submission_result.dart';
import '../services/request_restructure_service.dart';

/// Mediates between [RequestRestructureController] and the data
/// source. Kept as a thin pass-through today; once the backend is
/// ready, this is the layer that will handle caching, error mapping,
/// etc. without the controller needing to change.
class RequestRestructureRepository {
  RequestRestructureRepository(this._service);

  final RequestRestructureService _service;

  Future<RestructureSubmissionResult> submit(
    RestructureRequestPayload payload,
  ) =>
      _service.submit(payload);
}
