import 'package:ai_humanizer/core/routes_config/routes.dart';
import 'package:ai_humanizer/features/home_view/export.dart';
import 'package:ai_humanizer/features/setting_view/model/setting_tiles_model.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingController extends GetxController {
  late List<SettingTilesModel> settingTiles = [
    SettingTilesModel(
      iconColor: Color(0xff0EC99E),
      title: "Restore Purchases",
      icon: SvgPicture.asset(AppIcons.restoreIcon),
      onpressed: () {
        // TODO: restore logic
      },
    ),
    SettingTilesModel(
      iconColor: Color(0xffFFD043),
      title: "Rate the App",
      icon: SvgPicture.asset(AppIcons.rateApp),
      onpressed: () {
        launchAppUrl("https://play.google.com/store/apps/details?id=YOUR_APP_ID");
      },
    ),
    SettingTilesModel(
      iconColor: Color(0xffF9046E),
      title: "Term and Conditions",
      icon: SvgPicture.asset(AppIcons.terms),
      onpressed: () {
        launchAppUrl("https://quiet-cheesecake-928e59.netlify.app/term");
      },
    ),
    SettingTilesModel(
      iconColor: Color(0xffF85A0F),
      title: "Privacy Policy",
      icon: SvgPicture.asset(AppIcons.privacyIcon),
      onpressed: () {
        launchAppUrl("https://quiet-cheesecake-928e59.netlify.app/privacy");
      },
    ),
    SettingTilesModel(
      iconColor: Color(0xff4088F7),
      title: "Share App",
      icon: SvgPicture.asset(AppIcons.share),
      onpressed: () {
        _shareApp();
      },
    ),
  ];

  Future<void> _shareApp() async {
    const String appLink =
        'google_playstore_link';
    await Share.share(
      'Check out this amazing AI Photo Generator app! $appLink',
    );
  }

  void onSubscribtion() {
    Get.toNamed(Routes.subscribtionView);
  }

  Future<void> launchAppUrl(String url) async {
    try {
      final Uri uri = Uri.parse(url);

      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        Get.snackbar("Error", "Could not open link");
      }
    } catch (e) {
      Get.snackbar("Error", "Invalid URL");
    }
  }

}
