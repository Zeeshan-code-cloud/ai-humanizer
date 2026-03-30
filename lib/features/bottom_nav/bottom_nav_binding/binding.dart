import 'package:ai_humanizer/features/bottom_nav/bottom_nav_controller/controller.dart';
import 'package:ai_humanizer/features/history_view/controller/history_controller.dart';
import 'package:ai_humanizer/features/home_view/home_controller/home_controller.dart';
import 'package:ai_humanizer/features/setting_view/controller/setting_controller.dart';
import 'package:get/get.dart';

class BottonNavBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => BottomNavController());
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => HistoryController());
    Get.lazyPut(() => SettingController());
  }


}