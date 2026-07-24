import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';

/// Pure consent-screen state — no data to fetch, no backend call to
/// make (explicitly out of scope for this feature), so there is no
/// service/repository layer here, unlike every other feature.
class RequiredAuthorizationsController extends GetxController {
  final RxBool creditReportAuthorized = false.obs;
  final RxBool socialSecurityAuthorized = false.obs;

  /// Only Credit Report Authorization is required; Social Security
  /// Verification is optional and doesn't gate Continue.
  bool get isFormValid => creditReportAuthorized.value;

  void toggleCreditReportAuthorization(bool? value) =>
      creditReportAuthorized.value = value ?? false;

  void toggleSocialSecurityAuthorization(bool? value) =>
      socialSecurityAuthorized.value = value ?? false;

  void onContinuePressed() {
    if (!isFormValid) return;
    Get.toNamed(AppRoutes.requestRestructure);
  }
}
