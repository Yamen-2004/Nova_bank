import '../models/additional_information_request.dart';
import '../services/additional_information_service.dart';

/// Mediates between [AdditionalInformationController] and the data
/// source. Kept as a thin pass-through today; once the backend is
/// ready, this is the layer that will handle caching, error mapping,
/// etc. without the controller needing to change.
class AdditionalInformationRepository {
  AdditionalInformationRepository(this._service);

  final AdditionalInformationService _service;

  Future<AdditionalInformationRequest> getRequest() => _service.fetchRequest();

  Future<void> submit() => _service.submit();
}
