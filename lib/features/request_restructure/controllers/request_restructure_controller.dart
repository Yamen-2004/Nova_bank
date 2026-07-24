import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../models/restructure_request_payload.dart';
import '../repositories/request_restructure_repository.dart';

class RequestRestructureController extends GetxController {
  RequestRestructureController(this._repository);

  static const int _salaryStatementMaxBytes = 10 * 1024 * 1024;
  static const List<String> supportingDocumentExtensions = [
    'pdf', 'jpg', 'jpeg', 'png', 'docx',
  ];
  static const List<String> salaryStatementExtensions = ['pdf'];

  /// "Easy Pay" is the only restructuring type evidenced in the design
  /// (shown as the selected value on the Review Request screen).
  static const List<String> restructuringTypes = ['Easy Pay', 'Fast Pay'];

  final RequestRestructureRepository _repository;

  final RxnString restructuringType = RxnString();
  final RxString reason = ''.obs;
  final Rxn<PlatformFile> supportingDocument = Rxn<PlatformFile>();
  final Rxn<PlatformFile> salaryStatement = Rxn<PlatformFile>();
  final RxBool isSubmitting = false.obs;

  bool get isFormValid =>
      restructuringType.value != null &&
      reason.value.trim().isNotEmpty &&
      salaryStatement.value != null;

  void selectRestructuringType(String? value) => restructuringType.value = value;

  void updateReason(String value) => reason.value = value;

  Future<void> pickSupportingDocument() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: supportingDocumentExtensions,
    );
    if (result == null || result.files.isEmpty) return;
    supportingDocument.value = result.files.single;
  }

  Future<void> pickSalaryStatement() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: salaryStatementExtensions,
    );
    if (result == null || result.files.isEmpty) return;

    final file = result.files.single;
    if (file.size > _salaryStatementMaxBytes) {
      Get.snackbar('File too large', 'Salary statement must be 10 MB or smaller.');
      return;
    }
    salaryStatement.value = file;
  }

  /// Validates and submits the request, then hands off to the
  /// Submission Confirmation screen with the mocked result.
  Future<void> onContinuePressed() async {
    if (!isFormValid || isSubmitting.value) return;

    isSubmitting.value = true;
    try {
      final result = await _repository.submit(
        RestructureRequestPayload(
          restructuringType: restructuringType.value!,
          reasonOfRestructure: reason.value.trim(),
        ),
      );
      Get.offNamed(AppRoutes.submissionConfirmation, arguments: result);
    } finally {
      isSubmitting.value = false;
    }
  }
}
