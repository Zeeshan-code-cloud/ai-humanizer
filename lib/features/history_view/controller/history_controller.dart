import 'package:ai_humanizer/core/services/storage_services/local_storage_services.dart';
import 'package:ai_humanizer/features/home_view/export.dart';
import '../../../core/model/history_model.dart';
import '../../home_view/model/history_cardModel.dart';

class HistoryController extends GetxController {
  LocalStorageService localStorageService  = LocalStorageService();

  RxList<HistoryModel> historyList = <HistoryModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadHistory(); //  yahan call hoga
  }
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

  Future<void> loadHistory() async {
    final data = await localStorageService.getHistory();
    historyList.value = data;
  }

  void onCopy() {

  }


}