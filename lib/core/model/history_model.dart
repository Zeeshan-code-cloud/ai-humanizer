import 'dart:ui';

class HistoryModel {
  final String input;
  final String title;
  final String output;
  final String date;
  final String time;
  final String dotColor;

  HistoryModel(
      {
        required this.dotColor,
  required this.title,
    required this.input,
    required this.output,
    required this.date,
    required this.time,
  });

  Map<String, dynamic> toJson() => {
    "input": input,
    "output": output,
    "date": date,
    "time": time,
    "title" : title,
    "dotColor" : dotColor,
  };

  factory HistoryModel.fromJson(Map<String, dynamic> json) {
    return HistoryModel(
      input: json["input"],
      output: json["output"],
      date: json["date"],
      time: json["time"],
      title: json["title"],
      dotColor: json["dotColor"]
    );
  }
}