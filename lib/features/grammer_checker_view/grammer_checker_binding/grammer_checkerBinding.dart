import 'package:ai_humanizer/features/grammer_checker_view/grammer_checker_controller/grammer_checkerC.dart';
import 'package:ai_humanizer/features/home_view/export.dart';

class GrammerCheckerbinding  extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => GrammerCheckerc());
  }

}