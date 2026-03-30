import 'package:ai_humanizer/core/routes_config/routes.dart';
import 'package:ai_humanizer/features/ai_detect_view/ai_detect_binding/ai_detectBinding.dart';
import 'package:ai_humanizer/features/ai_detect_view/ai_detect_result_view.dart';
import 'package:ai_humanizer/features/ai_detect_view/ai_detect_view.dart';
import 'package:ai_humanizer/features/bottom_nav/bottom_nav_binding/binding.dart';
import 'package:ai_humanizer/features/bottom_nav/bottom_nav_view.dart';
import 'package:ai_humanizer/features/grammer_checker_view/grammer_checker_binding/grammer_checkerBinding.dart';
import 'package:ai_humanizer/features/grammer_checker_view/grammer_checker_view.dart';
import 'package:ai_humanizer/features/humanized_text_view/humanized_text_result.dart';
import 'package:ai_humanizer/features/humanized_text_view/humanizer_text_binding/humanizedBinding.dart';
import 'package:ai_humanizer/features/humanized_text_view/humanizer_text_view.dart';
import 'package:ai_humanizer/features/onboarding_views/onboarding_binding/onboard_binding.dart';
import 'package:ai_humanizer/features/onboarding_views/onboarding_view.dart';
import 'package:ai_humanizer/features/subscriptions/binding/subscribtion_binding.dart';
import 'package:ai_humanizer/features/subscriptions/subscribtion_view.dart';
import 'package:get/get.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: Routes.onBoardingView,
      page: () => OnboardingView(),
      binding: OnboardBinding(),
    ),
    GetPage(
      name: Routes.bottomNavView,
      page: () => BottomNavView(),
      binding: BottonNavBinding(),
    ),
    GetPage(
      name: Routes.humanizedView,
      page: () => HumanizerTextView(),
      binding: Humanizedbinding(),
    ),
    GetPage(
      name: Routes.humanizedTextResultView,
      page: () => HumanizedTextResult(),
      binding: Humanizedbinding(),
    ),
    GetPage(
      name: Routes.aiDetectView,
      page: () => AiDetectView(),
      binding: AiDetectBinding(),
    ),
    GetPage(
      name: Routes.aiDetectResult,
      page: () => AiDetectResultView(),
      binding: AiDetectBinding(),
    ),
    GetPage(
      name: Routes.grammarCheckerView,
      page: () => GrammerCheckerView(),
      binding: GrammerCheckerbinding(),
    ),
    GetPage(
      name: Routes.subscribtionView,
      page: () => SubscribtionView(),
      binding: SubscribtionBinding(),
    ),
  ];
}
