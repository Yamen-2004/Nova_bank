import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';

/// Displays the brand mark briefly, then hands off to Home.
/// The Design folder has no dedicated Welcome screen, so Splash
/// navigates straight to Home.
class SplashController extends GetxController {
  static const Duration _displayDuration = Duration(milliseconds: 1400);

  @override
  void onReady() {
    super.onReady();
    _goToHome();
  }

  Future<void> _goToHome() async {
    await Future.delayed(_displayDuration);
    Get.offAllNamed(AppRoutes.home);
  }
}
