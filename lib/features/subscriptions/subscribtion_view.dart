import 'package:ai_humanizer/features/home_view/export.dart';
import 'package:ai_humanizer/features/subscriptions/controller/subscribtion_controller.dart';
import 'package:ai_humanizer/utils/app_assets.dart';
import 'package:sizer/sizer.dart';

import '../../utils/app_colors.dart';
import '../../widgets/app_buttons.dart';

class SubscribtionView extends GetView<SubscribtionController> {
  const SubscribtionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color((0xff010101)),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: -50,
              left: 0,
              right: 0,
              child: Image.asset(
                height: 60.h,
                AppAssets.subscribtionImage,
                fit: BoxFit.cover,
              ),
            ),
        Positioned(
          top: 2.h,
          left: 4.w,
          child: GestureDetector(
              onTap: () {
                Get.back();
              },
                child: Container(
                  width: 8.w,
                  height: 8.w,
                  decoration: BoxDecoration(
                    color: Color(0xff808182),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Icon(Icons.cancel_outlined, color: Colors.white),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 50.h,
              left: 0,
              right: 0,
              child: Container(

                height: 20.w,
                decoration: BoxDecoration(
                    color: Colors.transparent,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black,
                      offset: Offset(1, 10),
                      blurRadius: 20
                    )
                  ]
                ),
              ),
            ),
            Align(
              alignment: Alignment.center,

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 35.h),
                  AppText(
                    "Premium",
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                  SizedBox(
                    height: 65.w,
                    child: buildOfferCard(
                      title: "Get this exclusive limited offer!",
                      features: [
                        "Unlimited AI Humanizing",
                        "Fast AI Detection",
                        "Smart Grammar Checker",
                        "Ad-Free Experience",
                      ],
                    ),
                  ),
                  SizedBox(height: 1.w),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Obx(
                        () => buildPlanCard(
                          title: "Monthly",
                          price: "\$0.00/ month",
                          subtitle: "(No Free Trial)",
                          isSelected: controller.selectedIndex.value == 0,
                          onTap: () => controller.selectPlan(0),
                        ),
                      ),

                      Obx(
                        () => buildPlanCard(
                          title: "Yearly",
                          price: "\$0.00/ year",
                          subtitle: "",
                          badgeText: "-50%",
                          isSelected: controller.selectedIndex.value == 1,
                          onTap: () => controller.selectPlan(1),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 1.w,),
                  AppButtonWidget(
                      gradient: AppColors.primaryGradient,
                      onPressed: (){},
                      width: 80.w,
                      height: 14.w,
                      radius: 20,
                      fontSize: 16,
                      suffixIcon: Icon(Icons.arrow_forward_rounded,color: Colors.white,),
                      fontWeight: FontWeight.w700,
                      text: "Get Access"),
                  SizedBox(height: 2.w,),
                  AppText("*\$XX.XX billed annually. Cancel anytime.", fontSize: 14,fontWeight: FontWeight.w400,color: Colors.white,)
                  
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildPlanCard({
    required String title,
    required String price,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
    String? badgeText, // for yearly (-xx%)
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 42.w,
        padding: EdgeInsets.only(left: 16, top: 3.w),
        decoration: BoxDecoration(
          color: const Color(0xFF0B0B0B),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF5BE7C4) // selected green
                : Colors.white.withOpacity(0.2),
            width: 2,
          ),
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                /// Title
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? const Color(0xFF5BE7C4) : Colors.white,
                  ),
                ),

                const SizedBox(height: 8),

                /// Price
                Text(
                  price,
                  style: const TextStyle(fontSize: 16, color: Colors.white),
                ),

                const SizedBox(height: 6),

                /// Subtitle
                Padding(
                  padding: EdgeInsets.only(bottom: 3.w),
                  child: Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.6),
                    ),
                  ),
                ),
              ],
            ),

            /// Badge (Yearly)
            if (badgeText != null)
              Positioned(
                right: -5,
                bottom: -5,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: const BoxDecoration(
                    color: Color(0xFF5BE7C4),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(14),
                      bottomRight: Radius.circular(25),
                    ),
                  ),
                  child: Text(
                    badgeText,
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget buildOfferCard({
    required String title,
    required List<String> features,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF141414),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Title
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF5BE7C4), // greenish color
            ),
          ),

          const SizedBox(height: 16),

          /// Features List
          ...features.map(
            (feature) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset(AppIcons.check),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      feature,
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
