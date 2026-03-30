import 'package:ai_humanizer/features/history_view/controller/history_controller.dart';
import 'package:ai_humanizer/features/home_view/export.dart';

class HistoryBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => HistoryController());
  }

}