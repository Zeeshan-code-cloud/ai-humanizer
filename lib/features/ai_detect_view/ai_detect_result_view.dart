import 'package:ai_humanizer/features/ai_detect_view/ai_detect_controller/ai_detectC.dart';
import 'package:ai_humanizer/features/humanized_text_view/export.dart';
import 'package:sizer/sizer.dart';

class AiDetectResultView extends GetView<AiDetectC> {
  const AiDetectResultView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 2.w,),
          child: Column(
            children: [
              Custom_Appbar(title: "Result"),
              SizedBox(height: 2.w,),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 3.w),
                child: Column(children: [
                  Row(
                    children: [
                      SvgPicture.asset(AppIcons.searchIcon, height: 8.w,),
                      SizedBox(width: 2.w,),
                      AppText("Ai Content Detection", fontSize: 18,fontWeight: FontWeight.w800,color: Colors.black,)
                    ],
                  ),
                  SizedBox(width: 2.w,),
                  buildAnalyzedTextCard(text: controller.promptC.text),

                  SizedBox(height: 4.w,),
                  Row(
                    children: [
                      SvgPicture.asset(AppIcons.aiIcons, color: AppColors.onboarding_title,height: 5.w,),
                      SizedBox(width: 2.w,),
                      AppText("Detection Results", fontSize: 18,fontWeight: FontWeight.w600,color: AppColors.onboarding_title,)
                    ],
                  ),
                  SizedBox(height: 4.w,),
                  buildAiResultSummaryCard(
                    aiPercentage: 0,
                    humanSentences: 1,
                    aiSentences: 0,
                    confidence: 70,
                  ),
                  SizedBox(height: 4.w,),
                  buildAiScoreCard(score: 0.5, improvedPercent: 95),
                  SizedBox(height: 4.w,),
                  AppButtonWidget(
                    onPressed: controller.onNewDetection,
                    text: "New Detection",
                    gradient: AppColors.primaryGradient,
                    width: 90.w,
                    height: 13.w,
                    radius: 15,
                    textColor: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ]),
              ),


            ],
          ),
        ),
      ),
    );
  }

  Widget buildAiScoreCard({
    required double score, // e.g. 0.05 for 5%
    required int improvedPercent, // e.g. 95
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // 🔵 Circular AI Score
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 40,
                height: 40,
                child: CircularProgressIndicator(
                  value: score,
                  strokeWidth: 6,
                  backgroundColor: Colors.grey.shade300,
                  valueColor: const AlwaysStoppedAnimation(Color(0xFF63C7A6)),
                ),
              ),
              const Text(
                "AI",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),

          const SizedBox(width: 14),

          //  Text Section
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "AI Content Probability",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(
                "${(score * 100).toInt()}% Probability",
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF63C7A6),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

        ],
      ),
    );
  }

  Widget buildAnalyzedTextCard({
    required String text,
  }) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔹 Title Row
          Row(
            children: [
              const Icon(
                Icons.description_outlined,
                size: 20,
                color: Colors.black87,
              ),
              const SizedBox(width: 8),
              SingleChildScrollView(
                child: const Text(
                  "Analyzed Text",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),

                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// 🔹 Inner Text Box
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.6),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black54,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );


  }
  Widget buildAiResultSummaryCard({
    required int aiPercentage,
    required int humanSentences,
    required int aiSentences,
    required int confidence,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFDDEBE4), // light green bg
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF63C7A6),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔹 Title
          Text(
            "Low Probability this text was generated by AI ($aiPercentage%)",
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 16),

          /// 🔹 Chips
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _buildChip("Human Sentence: $humanSentences"),
              _buildChip("AI Sentence: $aiSentences"),
              _buildChip("Confidence: $confidence%"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF63C7A6).withOpacity(0.15),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: const Color(0xFF63C7A6),
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF2E9F7E),
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

}
