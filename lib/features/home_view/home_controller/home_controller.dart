import 'package:ai_humanizer/core/routes_config/routes.dart';
import 'package:ai_humanizer/features/home_view/model/custom_toolModel.dart';
import 'package:ai_humanizer/features/home_view/model/history_cardModel.dart';
import 'package:ai_humanizer/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  List<CustomToolmodel> customToolCards = [
    CustomToolmodel(
      title: "Humanize Text Tool",
      image: AppAssets.homeCard1,
      voidCallback: () {
        Get.toNamed(Routes.humanizedView);
      },
    ),
    CustomToolmodel(
      title: "AI Detector",
      image: AppAssets.homeCard2,
      voidCallback: () {
        Get.toNamed(Routes.aiDetectView);
      },
    ),
    CustomToolmodel(
      title: "Grammer Checker",
      image: AppAssets.homeCard3,
      voidCallback: () {
        Get.toNamed(Routes.grammarCheckerView);
      },
    ),
  ];

  List<HistoryCardmodel> HistoryCardModel = [
    HistoryCardmodel(
      dotColor: Colors.redAccent,
      title: "Grammar Checker",
      description: "The impact of global warming on polar regions has accelerated significantly…",
      date: "26 March 2026",

    ),
    HistoryCardmodel(
      dotColor: Colors.redAccent,
      title: "Humanize Text",
      description: "The impact of global warming on polar regions has accelerated significantly…",
      date: "26 March 2026",

    ),
    HistoryCardmodel(
      dotColor: Colors.greenAccent,
      title: "AI Detect",
      description: "The impact of global warming on polar regions has accelerated significantly…",
      date: "26 March 2026",

    ),
  ];

  void onCopy() {

  }
  void on_Delete() {

  }
}
