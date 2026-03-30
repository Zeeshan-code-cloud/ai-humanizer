import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:sizer/sizer.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_icons.dart';
import 'bottom_nav_controller/controller.dart';

class DashboardNavbar extends StatelessWidget {
  const DashboardNavbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 8.h,
      padding: EdgeInsets.symmetric(horizontal: 1.w,),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
          border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.grey, 
            offset: Offset(1.2, 12.1)
          )
        ]

      ),
      child: Row(
        children:  [
          Expanded(child: DashboardNavItem(icon: AppIcons.homeIcons, index: 0)),
          Expanded(child: DashboardNavItem(icon: AppIcons.historyIcons,  index: 1)),
          Expanded(child: DashboardNavItem(icon: AppIcons.settingIcons,  index: 2)),
        ],
      ),
    );
  }
}

class DashboardNavItem extends StatelessWidget {
  const DashboardNavItem({
    super.key,
    required this.icon,
    required this.index,
  });

  final String icon;
  final int index;

  @override
  Widget build(BuildContext context) {
    final dashboardC = Get.find<BottomNavController>();

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () => dashboardC.index.value = index,
      child: Obx(() {
        final isSelected = dashboardC.index.value == index;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          // padding: EdgeInsets.symmetric(vertical: 1.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),

          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedScale(
                duration: const Duration(milliseconds: 220),
                scale: isSelected ? 1.06 : 1,
                child: SvgPicture.asset(
                  icon,
                  height: 3.h,
                  colorFilter: ColorFilter.mode(
                    isSelected ? Color(0xff0FD09D) : AppColors.textSecondary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              SizedBox(height: 8,),
              isSelected ?
              Container(
                width: 7.w,
                height: 2.w,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(20)
                ),
              ) : SizedBox.shrink()
            ],
          ),
        );
      }),
    );
  }
}