import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/state/mocked_application_state.dart';
import '../../../core/utils/app_bottom_sheet.dart';
import '../../cancel_request/presentation/cancel_request_sheet.dart';
import '../../cancel_request/repositories/cancel_request_repository.dart';
import '../models/result_model.dart';
import '../repositories/result_repository.dart';

class ResultController extends GetxController {
  ResultController(this._repository, this._cancelRepository);

  /// No request-selection UI exists yet, so this mirrors the single
  /// application referenced throughout the restructuring flow. Reads
  /// the shared constant only — this controller does not depend on
  /// (or mutate) `MockedApplicationState`, per this feature's "no
  /// additional application state" scope.
  static const String _mockedRequestId = MockedApplicationState.mockedReferenceNumber;

  final ResultRepository _repository;
  final CancelRequestRepository _cancelRepository;

  final Rxn<ResultModel> result = Rxn<ResultModel>();
  final RxBool hasAgreedToTerms = false.obs;
  final RxBool isCancelling = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadResult();
  }

  Future<void> _loadResult() async {
    result.value = await _repository.getResult(_mockedRequestId);
  }

  void toggleAgreement(bool? value) => hasAgreedToTerms.value = value ?? false;

  /// The "Confirm Acceptance" modal and "Agreement Accepted" screen
  /// are a separate future feature — Approved/Rejected are the only
  /// final states in this feature's scope — so this is a no-op for
  /// now, wiring the real navigation later requires no changes here.
  void onAcceptNewTermsPressed() {}

  void onCancelRequestPressed() {
    showAppBottomSheet(
      CancelRequestSheet(
        isCancelling: isCancelling,
        onKeep: Get.back,
        onConfirm: confirmCancelRequest,
      ),
    );
  }

  Future<void> confirmCancelRequest() async {
    if (isCancelling.value) return;

    isCancelling.value = true;
    try {
      final cancelResult = await _cancelRepository.cancel(result.value!.requestId);
      Get.back(); // dismiss the confirmation sheet
      Get.offNamed(AppRoutes.requestCancelled, arguments: cancelResult);
    } finally {
      isCancelling.value = false;
    }
  }

  void onBackToHomePressed() => Get.offAllNamed(AppRoutes.home);

  void onViewLoanDetailsPressed() => Get.offNamed(AppRoutes.loanDetails);
}
