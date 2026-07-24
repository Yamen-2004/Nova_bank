import 'package:get/get.dart';
import '../models/home_dashboard_model.dart';
import '../repositories/home_repository.dart';

class HomeController extends GetxController {
  HomeController(this._repository);

  final HomeRepository _repository;

  final Rxn<HomeDashboardModel> dashboard = Rxn<HomeDashboardModel>();
  final RxBool isBalanceVisible = true.obs;

  @override
  void onInit() {
    super.onInit();
    _loadDashboard();
  }

  Future<void> _loadDashboard() async {
    dashboard.value = await _repository.getDashboard();
  }

  void toggleBalanceVisibility() => isBalanceVisible.toggle();
}
