import 'package:ai_humanizer/features/home_view/export.dart';

class SettingTilesModel {
  Widget icon;
  String title;
  VoidCallback onpressed;
  Color iconColor;
  SettingTilesModel({
    required this.title,
    required this.icon,
    required this.onpressed,
    required this.iconColor
});
}