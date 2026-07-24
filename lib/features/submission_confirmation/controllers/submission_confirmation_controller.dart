import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../request_restructure/models/restructure_submission_result.dart';

class SubmissionConfirmationController extends GetxController {
  late final RestructureSubmissionResult result;

  @override
  void onInit() {
    super.onInit();
    result = Get.arguments as RestructureSubmissionResult;
  }

  void copyReferenceNumber() {
    Clipboard.setData(ClipboardData(text: result.requestId));
    Get.snackbar('Copied', 'Reference number copied to clipboard.');
  }

  void onTrackApplicationPressed() {
    Get.toNamed(AppRoutes.trackRequest);
  }

  void onBackToHomePressed() {
    Get.offAllNamed(AppRoutes.home);
  }
}
