import '../models/result_model.dart';
import '../services/result_service.dart';

/// Mediates between [ResultController] and the data source. Kept as a
/// thin pass-through today; once the backend is ready, this is the
/// layer that will handle caching, error mapping, etc. without the
/// controller needing to change.
class ResultRepository {
  ResultRepository(this._service);

  final ResultService _service;

  Future<ResultModel> getResult(String requestId) => _service.getResult(requestId);
}
