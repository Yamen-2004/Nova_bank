import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/routes/app_pages.dart';
import 'core/routes/app_routes.dart';
import 'core/state/mocked_application_state.dart';
import 'core/theme/app_theme.dart';

void main() {
  // Session-scoped shared mocked state — the single source of truth
  // for the demo customer's loan/restructuring-request lifecycle.
  // In-memory only, registered once for the app's lifetime.
  Get.put(MockedApplicationState(), permanent: true);
  runApp(const NovaBankApp());
}

class NovaBankApp extends StatelessWidget {
  const NovaBankApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Nova Bank',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
    );
  }
}
