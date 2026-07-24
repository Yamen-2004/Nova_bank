import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../models/cancel_request_result.dart';

class CancelRequestResultController extends GetxController {
  late final CancelRequestResult result;

  @override
  void onInit() {
    super.onInit();
    result = Get.arguments as CancelRequestResult;
  }

  void onBackToHomePressed() => Get.offAllNamed(AppRoutes.home);

  void onViewLoanDetailsPressed() => Get.offNamed(AppRoutes.loanDetails);
}
