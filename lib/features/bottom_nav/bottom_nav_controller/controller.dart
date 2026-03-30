import 'package:ai_humanizer/features/history_view/history_view.dart';
import 'package:ai_humanizer/features/home_view/home_view.dart';
import 'package:ai_humanizer/features/setting_view/setting_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class BottomNavController extends GetxController {

  final RxInt index = 0.obs;
  List<Widget> views = [
    HomeView(),
    HistoryView(),
    SettingView()
  ];

  void setIndex(int value) {
    index.value = value;
  }


  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

}