import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/state/mocked_application_state.dart';
import '../../../core/utils/app_bottom_sheet.dart';
import '../../../core/utils/pdf_document_picker.dart';
import '../../cancel_request/presentation/cancel_request_sheet.dart';
import '../../cancel_request/repositories/cancel_request_repository.dart';
import '../models/additional_information_request.dart';
import '../repositories/additional_information_repository.dart';

class AdditionalInformationController extends GetxController {
  AdditionalInformationController(this._repository, this._cancelRepository, this._appState);

  static const int _maxDocumentBytes = 10 * 1024 * 1024;

  final AdditionalInformationRepository _repository;
  final CancelRequestRepository _cancelRepository;
  final MockedApplicationState _appState;

  final Rxn<AdditionalInformationRequest> request = Rxn<AdditionalInformationRequest>();
  final Rxn<PlatformFile> selectedDocument = Rxn<PlatformFile>();
  final RxBool isSubmitting = false.obs;
  final RxBool isCancelling = false.obs;

  bool get isFormValid => selectedDocument.value != null;

  @override
  void onInit() {
    super.onInit();
    _loadRequest();
  }

  Future<void> _loadRequest() async {
    request.value = await _repository.getRequest();
  }

  Future<void> pickDocument() async {
    final file = await PdfDocumentPicker.pick(maxBytes: _maxDocumentBytes);
    if (file != null) selectedDocument.value = file;
  }

  /// Submits the customer's response. The request returns to Under
  /// Review, so this hands off to Track Your Request — the design has
  /// no dedicated success screen for this action.
  Future<void> onSubmitPressed() async {
    if (!isFormValid || isSubmitting.value) return;

    isSubmitting.value = true;
    try {
      await _repository.submit();
      Get.offNamed(AppRoutes.trackRequest);
    } finally {
      isSubmitting.value = false;
    }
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

  void onBackToApplicationStatusPressed() => Get.offNamed(AppRoutes.trackRequest);
}
