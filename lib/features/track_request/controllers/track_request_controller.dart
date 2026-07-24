import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/state/mocked_application_state.dart';
import '../../../core/utils/app_bottom_sheet.dart';
import '../../cancel_request/presentation/cancel_request_sheet.dart';
import '../../cancel_request/repositories/cancel_request_repository.dart';
import '../models/track_request_model.dart';
import '../repositories/track_request_repository.dart';

class TrackRequestController extends GetxController {
  TrackRequestController(this._repository, this._cancelRepository, this._appState);

  final TrackRequestRepository _repository;
  final CancelRequestRepository _cancelRepository;
  final MockedApplicationState _appState;

  final Rxn<TrackRequestModel> request = Rxn<TrackRequestModel>();
  final RxBool isCancelling = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadTrackingStatus();
  }

  Future<void> _loadTrackingStatus() async {
    final requestId = _appState.activeRequest.value!.referenceNumber;
    request.value = await _repository.getTrackingStatus(requestId);
  }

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
      final requestId = _appState.activeRequest.value!.referenceNumber;
      final result = await _cancelRepository.cancel(requestId);
      Get.back(); // dismiss the confirmation sheet
      Get.offNamed(AppRoutes.requestCancelled, arguments: result);
    } finally {
      isCancelling.value = false;
    }
  }

  void onBackToLoanDetailsPressed() => Get.offNamed(AppRoutes.loanDetails);
}
