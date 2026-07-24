import '../models/cancel_request_result.dart';
import '../services/cancel_request_service.dart';

/// Mediates between the calling controller and the data source. Kept
/// as a thin pass-through today; once the backend is ready, this is
/// the layer that will handle caching, error mapping, etc. without
/// callers needing to change.
class CancelRequestRepository {
  CancelRequestRepository(this._service);

  final CancelRequestService _service;

  Future<CancelRequestResult> cancel(String requestId) => _service.cancel(requestId);
}
