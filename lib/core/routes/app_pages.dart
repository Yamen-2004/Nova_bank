import 'package:get/get.dart';
import '../../features/additional_information/controllers/additional_information_controller.dart';
import '../../features/additional_information/presentation/additional_information_view.dart';
import '../../features/additional_information/repositories/additional_information_repository.dart';
import '../../features/additional_information/services/additional_information_service.dart';
import '../../features/cancel_request/controllers/cancel_request_result_controller.dart';
import '../../features/cancel_request/presentation/cancel_request_result_view.dart';
import '../../features/cancel_request/repositories/cancel_request_repository.dart';
import '../../features/cancel_request/services/cancel_request_service.dart';
import '../../features/home/controllers/home_controller.dart';
import '../../features/home/presentation/home_view.dart';
import '../../features/home/repositories/home_repository.dart';
import '../../features/home/services/home_service.dart';
import '../../features/loan_details/controllers/loan_details_controller.dart';
import '../../features/loan_details/presentation/loan_details_view.dart';
import '../../features/loan_details/repositories/loan_details_repository.dart';
import '../../features/loan_details/services/loan_details_service.dart';
import '../../features/request_restructure/controllers/request_restructure_controller.dart';
import '../../features/request_restructure/presentation/request_restructure_view.dart';
import '../../features/request_restructure/repositories/request_restructure_repository.dart';
import '../../features/request_restructure/services/request_restructure_service.dart';
import '../../features/required_authorizations/controllers/required_authorizations_controller.dart';
import '../../features/required_authorizations/presentation/required_authorizations_view.dart';
import '../../features/result/controllers/result_controller.dart';
import '../../features/result/presentation/result_view.dart';
import '../../features/result/repositories/result_repository.dart';
import '../../features/result/services/result_service.dart';
import '../../features/splash/controllers/splash_controller.dart';
import '../../features/splash/presentation/splash_view.dart';
import '../../features/submission_confirmation/controllers/submission_confirmation_controller.dart';
import '../../features/submission_confirmation/presentation/submission_confirmation_view.dart';
import '../../features/track_request/controllers/track_request_controller.dart';
import '../../features/track_request/presentation/track_request_view.dart';
import '../../features/track_request/repositories/track_request_repository.dart';
import '../../features/track_request/services/track_request_service.dart';
import 'app_routes.dart';

/// GetX page registry. Add a [GetPage] entry here whenever a feature
/// screen is built and wire its route name into [AppRoutes].
abstract class AppPages {
  AppPages._();

  static final List<GetPage> pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: BindingsBuilder(() {
        Get.put(SplashController());
      }),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: BindingsBuilder(() {
        Get.put(HomeService());
        Get.put(HomeRepository(Get.find()));
        Get.put(HomeController(Get.find()));
      }),
    ),
    GetPage(
      name: AppRoutes.loanDetails,
      page: () => const LoanDetailsView(),
      binding: BindingsBuilder(() {
        Get.put(LoanDetailsService(Get.find()));
        Get.put(LoanDetailsRepository(Get.find()));
        Get.put(LoanDetailsController(Get.find(), Get.find()));
      }),
    ),
    GetPage(
      name: AppRoutes.requiredAuthorizations,
      page: () => const RequiredAuthorizationsView(),
      binding: BindingsBuilder(() {
        Get.put(RequiredAuthorizationsController());
      }),
    ),
    GetPage(
      name: AppRoutes.requestRestructure,
      page: () => const RequestRestructureView(),
      binding: BindingsBuilder(() {
        Get.put(RequestRestructureService(Get.find()));
        Get.put(RequestRestructureRepository(Get.find()));
        Get.put(RequestRestructureController(Get.find()));
      }),
    ),
    GetPage(
      name: AppRoutes.submissionConfirmation,
      page: () => const SubmissionConfirmationView(),
      binding: BindingsBuilder(() {
        Get.put(SubmissionConfirmationController());
      }),
    ),
    GetPage(
      name: AppRoutes.trackRequest,
      page: () => const TrackRequestView(),
      binding: BindingsBuilder(() {
        Get.put(TrackRequestService(Get.find()));
        Get.put(TrackRequestRepository(Get.find()));
        Get.put(CancelRequestService(Get.find()));
        Get.put(CancelRequestRepository(Get.find()));
        Get.put(TrackRequestController(Get.find(), Get.find(), Get.find()));
      }),
    ),
    GetPage(
      name: AppRoutes.requestCancelled,
      page: () => const CancelRequestResultView(),
      binding: BindingsBuilder(() {
        Get.put(CancelRequestResultController());
      }),
    ),
    GetPage(
      name: AppRoutes.additionalInformation,
      page: () => const AdditionalInformationView(),
      binding: BindingsBuilder(() {
        Get.put(AdditionalInformationService(Get.find()));
        Get.put(AdditionalInformationRepository(Get.find()));
        Get.put(CancelRequestService(Get.find()));
        Get.put(CancelRequestRepository(Get.find()));
        Get.put(AdditionalInformationController(Get.find(), Get.find(), Get.find()));
      }),
    ),
    GetPage(
      name: AppRoutes.result,
      page: () => const ResultView(),
      binding: BindingsBuilder(() {
        Get.put(ResultService());
        Get.put(ResultRepository(Get.find()));
        Get.put(CancelRequestService(Get.find()));
        Get.put(CancelRequestRepository(Get.find()));
        Get.put(ResultController(Get.find(), Get.find()));
      }),
    ),
  ];
}
