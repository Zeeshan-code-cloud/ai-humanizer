import 'package:ai_humanizer/features/home_view/export.dart';

import '../../home_view/model/history_cardModel.dart';

class HistoryController extends GetxController {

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