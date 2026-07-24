import '../models/track_request_model.dart';
import '../services/track_request_service.dart';

/// Mediates between [TrackRequestController] and the data source. Kept
/// as a thin pass-through today; once the backend is ready, this is
/// the layer that will handle caching, error mapping, etc. without
/// the controller needing to change.
class TrackRequestRepository {
  TrackRequestRepository(this._service);

  final TrackRequestService _service;

  Future<TrackRequestModel> getTrackingStatus(String requestId) =>
      _service.fetchTrackingStatus(requestId);
}
