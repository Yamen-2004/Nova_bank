import '../models/home_dashboard_model.dart';
import '../services/home_service.dart';

/// Mediates between [HomeController] and the data source. Kept as a
/// thin pass-through today; once the backend is ready, this is the
/// layer that will handle caching, error mapping, etc. without the
/// controller needing to change.
class HomeRepository {
  HomeRepository(this._service);

  final HomeService _service;

  Future<HomeDashboardModel> getDashboard() => _service.fetchDashboard();
}
