import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../model/history_model.dart';

class LocalStorageService {
  static const String _key = "ai_history";

  /// 🔹 Save History
  Future<void> saveHistory(HistoryModel model) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> historyList = prefs.getStringList(_key) ?? [];

    historyList.add(jsonEncode(model.toJson()));

    await prefs.setStringList(_key, historyList);
  }

  /// 🔹 Get All History
  Future<List<HistoryModel>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();

    final List<String> historyList =
        prefs.getStringList(_key) ?? [];

    return historyList
        .map((e) => HistoryModel.fromJson(jsonDecode(e)))
        .toList()
        .reversed
        .toList();
  }

  /// 🔹 Clear All
  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }

  /// 🔹 Delete Single Item
  Future<void> deleteItem(int index) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> historyList = prefs.getStringList(_key) ?? [];

    historyList.removeAt(index);

    await prefs.setStringList(_key, historyList);
  }
}