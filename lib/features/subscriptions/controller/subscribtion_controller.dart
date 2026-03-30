import 'package:ai_humanizer/features/home_view/export.dart';

class SubscribtionController   extends GetxController{

  RxInt selectedIndex = 0.obs;

  void selectPlan(int index) {
    selectedIndex.value = index;
  }

}