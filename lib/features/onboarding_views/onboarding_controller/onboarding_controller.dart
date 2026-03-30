import 'package:ai_humanizer/core/routes_config/routes.dart';
import 'package:ai_humanizer/features/onboarding_views/model/onboarding_model.dart';
import 'package:ai_humanizer/utils/app_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController{
  final pageC = PageController();
  var   currentPage = 0.obs;
  bool get isLastPage => currentPage.value == pages.length - 1;
  List<OnboardingModel> pages = [
    OnboardingModel(
        image: AppAssets.onboarding1,
        titile: "Humanize AI Content",
        subtitle: "Convert AI-generated text into natural,human-like writing."),
    OnboardingModel(
        image: AppAssets.onboarding2,
        titile: "Detect Ai Instantly",
        subtitle: "Analyze and detect AI-written content with Accuracy."),
    OnboardingModel(
        image: AppAssets.onboarding3,
        titile: "Fix Grammar Easily",
        subtitle: "Improve your written with smart grammar corrections."),
  ];


  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void nextPage() {
    if (currentPage.value < pages.length - 1) {
      pageC.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    } else {
      getStarted();
    }
  }

  void skip() {
    getStarted();
  }

  void getStarted() {
    Get.offAllNamed(Routes.bottomNavView);
  }
}