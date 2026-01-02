import 'package:get/get.dart';
import '../modules/onboarding/onboarding_view.dart';
import '../modules/onboarding/onboarding_controller.dart';
import '../modules/dental_tips/dental_tips_view.dart';
import '../modules/dental_tips/dental_tips_controller.dart';
import '../modules/dental_tips/dental_tip_detail_view.dart';
import '../modules/settings/settings_view.dart';
import '../modules/settings/theme_controller.dart';

/// App routes configuration with GetX
class AppRoutes {
  // Route names
  static const String onboarding = '/onboarding';
  static const String dentalTips = '/dental-tips';
  static const String dentalTipDetail = '/dental-tip-detail';
  static const String settings = '/settings';
  
  /// Get initial route based on onboarding status
  static String getInitialRoute() {
    return OnboardingController.hasSeenOnboarding()
        ? dentalTips
        : onboarding;
  }
  
  /// List of all app routes with bindings
  static List<GetPage> routes = [
    GetPage(
      name: onboarding,
      page: () => const OnboardingView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => OnboardingController());
      }),
      transition: Transition.fade,
    ),
    GetPage(
      name: dentalTips,
      page: () => const DentalTipsView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => DentalTipsController());
        Get.lazyPut(() => ThemeController());
      }),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: dentalTipDetail,
      page: () => const DentalTipDetailView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: settings,
      page: () => const SettingsView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ThemeController());
      }),
      transition: Transition.rightToLeft,
    ),
  ];
}
