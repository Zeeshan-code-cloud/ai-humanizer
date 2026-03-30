import 'package:ai_humanizer/features/home_view/export.dart';
import 'package:ai_humanizer/features/humanized_text_view/humanizer_text_controller/controller.dart';

class Humanizedbinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => HumanizedController());
  }

}