
import 'package:flutter/material.dart';

class HistoryCardmodel {
  final String title;
  final String description;
  final String date;

  final Color dotColor;
  const HistoryCardmodel({
    required this.title,
    required this.dotColor,
    required this.description,
    required this.date,
  });
}