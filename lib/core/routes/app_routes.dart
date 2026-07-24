/// Route name constants for GetX navigation.
///
/// Only add a constant here once its corresponding screen actually
/// exists and is registered in [AppPages] — do not pre-declare routes
/// for unbuilt features.
abstract class AppRoutes {
  AppRoutes._();

  static const String splash = '/splash';
  static const String home = '/home';
  static const String loanDetails = '/loan-details';
  static const String requiredAuthorizations = '/required-authorizations';
  static const String requestRestructure = '/request-restructure';
  static const String submissionConfirmation = '/submission-confirmation';
  static const String trackRequest = '/track-request';
  static const String requestCancelled = '/request-cancelled';
  static const String additionalInformation = '/additional-information';
  static const String result = '/result';
}
