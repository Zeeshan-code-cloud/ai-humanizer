import 'package:flutter/material.dart';

class HighlightFirstWordText extends StatelessWidget {
  final String text;
  final Color highlightColor;
  final Color normalColor;
  final double fontSize;
  final FontWeight fontWeight;

  const HighlightFirstWordText({
    super.key,
    required this.text,
    this.highlightColor = Colors.green,
    this.normalColor = Colors.white,
    this.fontSize = 18,
    this.fontWeight = FontWeight.w600,
  });

  @override
  Widget build(BuildContext context) {
    final words = text.split(" ");

    return RichText(
      text: TextSpan(
        children: [
          /// First Word
          TextSpan(
            text: words.isNotEmpty ? "${words[0]} " : "",
            style: TextStyle(
              color: highlightColor,
              fontSize: fontSize,
              fontWeight: fontWeight,
            ),
          ),

          /// Remaining Text
          TextSpan(
            text: words.length > 1
                ? words.sublist(1).join(" ")
                : "",
            style: TextStyle(
              color: Colors.black,
              fontSize: fontSize,
              fontWeight: fontWeight,
            ),
          ),
        ],
      ),
    );
  }
}