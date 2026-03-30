import 'package:ai_humanizer/features/onboarding_views/components/Onboarding_page.dart';
import 'package:ai_humanizer/features/onboarding_views/onboarding_controller/onboarding_controller.dart';
import 'package:ai_humanizer/utils/app_colors.dart';
import 'package:ai_humanizer/widgets/app_buttons.dart';
import 'package:ai_humanizer/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onboarding_bg_color,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 2.w),
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: controller.pageC,
                  onPageChanged: controller.onPageChanged,
                  itemCount: controller.pages.length,
                  itemBuilder: (context, index) {
                    final item = controller.pages[index];
                    return OnboardingPage(
                      image: item.image,
                      title: item.subtitle,
                      subtitle: item.titile,
                    );
                  },
                ),
              ),
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    controller.pages.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: controller.currentPage.value == index ? 40 : 8,
                      height: 10,
                      decoration: BoxDecoration(
                        color: controller.currentPage.value == index
                            ? AppColors.gradientStart
                            : AppColors.textGrey,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10.w,),
              Obx(() => AppButtonWidget(
                onPressed: controller.nextPage,
                width: 80.w,
                height: 6.h,
                isGradient: true,
                gradient: AppColors.primaryGradient,
                text: controller.isLastPage ? "Get Started" : "Next", // ✅ CHANGE
              )),
              SizedBox(height: 2.w,),

              Obx(() {
                if (controller.isLastPage) {
                  return const SizedBox(); //  hide
                }

                return GestureDetector(
                  onTap: controller.skip,
                  child: AppText(
                    "Skip",
                    color: Colors.black87,
                    fontWeight: FontWeight.w800,
                  ),
                );
              }),
              SizedBox(height: 3.w,),

            ],
          ),
        ),
      ),
    );
  }
}
