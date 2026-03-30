import 'package:ai_humanizer/features/onboarding_views/onboarding_controller/onboarding_controller.dart';
import 'package:get/get.dart';

class OnboardBinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(()=> OnboardingController());
  }

}