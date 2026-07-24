import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/state/loan_status.dart';
import '../../../core/state/mocked_application_state.dart';
import '../../../core/state/request_tracking_stage.dart';
import '../models/loan_details_model.dart';
import '../repositories/loan_details_repository.dart';

class LoanDetailsController extends GetxController {
  LoanDetailsController(this._repository, this._appState);

  /// No loan-selection screen (My Loans list) exists yet, so this
  /// mirrors the single loan shown in the design's Loan Details mockup.
  static const String _mockedLoanId = 'loan-home-001';

  final LoanDetailsRepository _repository;
  final MockedApplicationState _appState;

  final Rxn<LoanDetailsModel> loan = Rxn<LoanDetailsModel>();

  @override
  void onInit() {
    super.onInit();
    _loadLoanDetails();
  }

  Future<void> _loadLoanDetails() async {
    loan.value = await _repository.getLoanDetails(_mockedLoanId);
  }

  /// Hook for the primary action button ("Restructure Loan" /
  /// "Track Restructuring"), routing to Required Authorizations or
  /// Application Status depending on the loan's status. When the
  /// active request has been flagged as needing more information,
  /// "Track Restructuring" goes to Additional Information instead of
  /// Track Your Request.
  void onPrimaryActionPressed() {
    switch (loan.value?.status) {
      case LoanStatus.eligibleForRestructuring:
        Get.toNamed(AppRoutes.requiredAuthorizations);
      case LoanStatus.underReview:
        final needsInfo = _appState.activeRequest.value?.trackingStage ==
            RequestTrackingStage.additionalInformationRequired;
        Get.toNamed(needsInfo ? AppRoutes.additionalInformation : AppRoutes.trackRequest);
      case null:
        break;
    }
  }
}
