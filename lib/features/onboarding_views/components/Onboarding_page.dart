import 'package:ai_humanizer/utils/app_colors.dart';
import 'package:ai_humanizer/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../widgets/HighlightFirstWordText.dart';

class OnboardingPage extends StatelessWidget {
  String image;
  String title;
  String subtitle;
  OnboardingPage({
    super.key,
    required this.image,
    required this.subtitle,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(image, fit: BoxFit.contain),

        HighlightFirstWordText(
          fontSize: 30,
          text: subtitle,
          highlightColor: Color(0xff5ED8A5), // gradient wala feel
        ),
        SizedBox(height: 3.w),
        Expanded(
          child: AppText(
            title,
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppColors.textGrey,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
