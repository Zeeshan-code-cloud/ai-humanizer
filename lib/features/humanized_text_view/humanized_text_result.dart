import 'package:sizer/sizer.dart';
import 'export.dart';


class HumanizedTextResult extends GetView<HumanizedController> {
  const HumanizedTextResult({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.w),
            child: Column(
              children: [
                Custom_Appbar(title: "Result"),
                SizedBox(height: 3.w),
                Row(
                  children: [
                    SvgPicture.asset(AppIcons.humanizedIcon),
                    SizedBox(width: 2.w),
                    AppText(
                      "Text Humanized",
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ],
                ),
                SizedBox(height: 3.w),
                buildHumanizeToggle(),
                SizedBox(height: 3.w),
                buildHumanizedResultCard(
                  text: controller.originalText.value ? controller.promptC.text : controller.humanizedResult.value,
                  onCopy: controller.onCopy,
                  onShare: controller.onShare,
                ),
                SizedBox(height: 3.w),
              Obx(() {
                return controller.originalText.value
                    ? const SizedBox.shrink()
                    : buildAiScoreCard(
                  score: controller.score.value,
                  improvedPercent: controller.improvedPercent.value,
                );
              }),
                SizedBox(height: 4.w),
                AppButtonWidget(
                  onPressed: () {
                    showSaveToDownloadsSheet(context);
                  },
                  text: "Save Text",
                  gradient: AppColors.primaryGradient,
                  width: 90.w,
                  height: 13.w,
                  radius: 15,
                  textColor: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
                SizedBox(height: 4.w),
                Obx((){
                  return AppButtonWidget(
                    loader: controller.reHumanizing.value,
                    text: "Re-Humanized",
                    width: 90.w,
                    height: 13.w,
                    radius: 15,
                    buttonColor: Colors.transparent,
                    borderColor: AppColors.textGrey,
                    textColor: Colors.black38,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  );
                }
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildHumanizeToggle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      // margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left Side (Original)
          Obx(() {
            return GestureDetector(
              onTap: () {
                controller.originalText.value = true;
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  // soft green
                  gradient: controller.originalText.value
                      ? AppColors.primaryGradient
                      : null,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.file_copy_outlined,
                      color: controller.originalText.value
                          ? Colors.white
                          : Colors.black87,
                      size: 22,
                    ),
                    const SizedBox(width: 8),
                    AppText(
                      "Original",
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: controller.originalText.value
                          ? Colors.white
                          : Colors.black,
                    ),
                  ],
                ),
              ),
            );
          }),

          // Right Side (Humanized Button)
          Obx(() {
            return GestureDetector(
              onTap: () {
                controller.originalText.value = false;
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  // soft green
                  gradient: controller.originalText.value
                      ? null
                      : AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.auto_awesome,
                      color: controller.originalText.value
                          ? Colors.black
                          : Colors.white,
                      size: 18,
                    ),
                    SizedBox(width: 6),
                    AppText(
                      "Humanized",
                      color: controller.originalText.value
                          ? Colors.black
                          : Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
  Widget buildHumanizedResultCard({
    required String text,
    VoidCallback? onCopy,
    VoidCallback? onShare,
  }) {
    return Obx(() {
      final text = controller.originalText.value
          ? controller.promptC.text
          : controller.humanizedResult.value;
      return Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: controller.originalText.value
              ? Colors.transparent
              : const Color(0xFFDDEBE4), // light green bg
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: controller.originalText.value
                ? Colors.grey.shade400
                : const Color(0xFF63C7A6), // green border
            width: 1.2,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text Content
            Text(
              text,
              style: const TextStyle(
                fontSize: 15,
                height: 1.5,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 12),

            // Bottom Actions
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Copy Button
                GestureDetector(
                  onTap: onCopy,
                  child: const Icon(
                    Icons.copy_outlined,
                    size: 22,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(width: 12),

                // Share Button
                GestureDetector(
                  onTap: onShare,
                  child: const Icon(
                    Icons.share_outlined,
                    size: 22,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
  void showSaveToDownloadsSheet(BuildContext context) {
    String selectedFormat = "TXT";
    TextEditingController fileNameController = TextEditingController(
      text: "File name",
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Color(0xFFF4F4F4),
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Title
                  const Text(
                    "Save to Downloads",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 16),

                  /// File Format
                  const Text(
                    "File Format",
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: ["PDF", "DOCX", "TXT"].map((format) {
                      bool isSelected = selectedFormat == format;

                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: GestureDetector(
                          onTap: () {
                            setState(() => selectedFormat = format);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xFF63C7A6)
                                  : Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Row(
                              children: [
                                if (isSelected)
                                  const Icon(
                                    Icons.check,
                                    size: 16,
                                    color: Colors.white,
                                  ),
                                if (isSelected) const SizedBox(width: 6),
                                Text(
                                  format,
                                  style: TextStyle(
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.black87,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 16),

                  /// File Name
                  const Text(
                    "File Name",
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),

                  const SizedBox(height: 8),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xFF63C7A6)),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: fileNameController,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                        Text(
                          ".$selectedFormat".toLowerCase(),
                          style: const TextStyle(color: Colors.black54),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Text(
                          "Cancel",
                          style: TextStyle(
                            color: Color(0xFF63C7A6),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF63C7A6),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: MaterialButton(
                          onPressed: ()  async {
                            String fileName = fileNameController.text;
                            // Navigator.pop(context);
                            //
                            // print("Saved: $fileName.$selectedFormat");
                           await  controller.saveFile(
                              fileName: fileName,
                              format: selectedFormat,
                            );
                          },
                          child: const Text(
                            "Save",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            );
          },
        );
      },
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
                "Final AI Score",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(
                "${(score * 100).toInt()}% AI Score",
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF63C7A6),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          const Spacer(),

          // 🟢 Improved Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade400),
            ),
            child: Text(
              "$improvedPercent% improved",
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
