import 'package:ai_humanizer/features/ai_detect_view/ai_detect_controller/ai_detectC.dart';
import 'package:ai_humanizer/features/home_view/export.dart';

class AiDetectBinding  extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(()=> AiDetectC());
  }

}