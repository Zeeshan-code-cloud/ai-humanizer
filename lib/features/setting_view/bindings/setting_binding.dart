import 'package:ai_humanizer/features/home_view/export.dart';
import 'package:ai_humanizer/features/setting_view/controller/setting_controller.dart';

class SettingBinding  extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => SettingController());
  }

}