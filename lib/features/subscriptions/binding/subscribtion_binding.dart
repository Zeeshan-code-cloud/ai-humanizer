import 'package:ai_humanizer/features/home_view/export.dart';
import 'package:ai_humanizer/features/subscriptions/controller/subscribtion_controller.dart';

class SubscribtionBinding  extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => SubscribtionController());
  }

}