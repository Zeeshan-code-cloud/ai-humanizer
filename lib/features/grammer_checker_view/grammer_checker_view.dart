import 'package:ai_humanizer/features/grammer_checker_view/grammer_checker_controller/grammer_checkerC.dart';
import 'package:ai_humanizer/features/humanized_text_view/export.dart';
import 'package:sizer/sizer.dart';

class GrammerCheckerView extends GetView<GrammerCheckerc> {
  const GrammerCheckerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 1.w, vertical: 1.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Custom_Appbar(title: "Grammar Checker"),
                SizedBox(height: 3.w),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        "Enter Your Text",
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                      AppText(
                        "Lets check if your text has eny errors",
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black38,
                      ),
                      SizedBox(height: 3.w),
                      buildTextInputCard(
                        onchange: controller.countText,
                        textcontroller: controller.promptC,
                        wordCount: 400,
                        onPaste: controller.onPast,
                        onUpload: controller.onUpload,
                      ),

                      SizedBox(height: 3.w),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Obx((){
                            return _wordContainer(
                                "Characters",
                                controller.charCount.value.toString());
                          }),
                          Obx((){
                            return _wordContainer(
                              "Word",
                              controller.wordCount.value.toString(),
                            );
                          }),


                          _wordContainer("Min Char", 50.toString()),
                        ],
                      ),
                      SizedBox(height: 4.w),

                      AppButtonWidget(
                        onPressed: controller.onDetectAi,
                        text: "Checker Grammar",
                        width: 90.w,
                        height: 14.w,
                        gradient: AppColors.primaryGradient,
                        radius: 20,
                        textColor: Colors.white,
                      ),
                      SizedBox(height: 4.w),
                      buildAdvancedAiCard(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _wordContainer(String title, String wordCount) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(color: Color(0xffD1F9ED)),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Row(
        children: [
          AppText(
            title,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black54,
          ),
          AppText(":"),

          AppText(
            wordCount,
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Colors.black54,
          ),
        ],
      ),
    );
  }

  Widget buildTextInputCard({
    required TextEditingController textcontroller,
    required int wordCount,
    required ValueChanged<String> onchange,
    required VoidCallback onPaste,
    required VoidCallback onUpload,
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

          Obx(() {
            if (controller.selectedImage.value == null) return SizedBox();

            return Stack(
              children: [
                Container(
                  margin: EdgeInsets.only(bottom: 10),
                  height: 100,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: FileImage(controller.selectedImage.value!),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                ///  Cancel Button
                Positioned(
                  top: 5,
                  right: 5,
                  child: GestureDetector(
                    onTap: controller.removeImage,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        shape: BoxShape.circle,
                      ),
                      padding: EdgeInsets.all(4),
                      child: Icon(Icons.close, color: Colors.white, size: 16),
                    ),
                  ),
                ),
              ],
            );
          }),
          // Text Field
          TextField(
            controller: textcontroller,
            maxLength: wordCount,
            onChanged: onchange,
            maxLines: 12,
            decoration: const InputDecoration(
              hintText: "Write Text Here...",
              border: InputBorder.none,
            ),
          ),

          const SizedBox(height: 10),

          // Bottom Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Word Count
              Text(
                "Maximum $wordCount words",
                style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
              ),

              Row(
                children: [
                  // Paste Button
                  _actionButton(
                    icon: Icons.copy,
                    label: "Paste",
                    onTap: onPaste,
                  ),

                  const SizedBox(width: 8),

                  // Upload Button
                  _actionButton(
                    icon: Icons.cloud_upload_outlined,
                    label: "Upload",
                    onTap: onUpload,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _actionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            Icon(icon, size: 16, color: Colors.grey.shade700),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildAdvancedAiCard() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F4), // light grey bg
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                // padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF63C7A6).withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(AppIcons.checkGrammar),
              ),
              SizedBox(width: 4.w),
              AppText(
                "Fixed Grammar Errors",
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
          //  Text Section
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              SizedBox(height: 6),
              AppText(
                "Easily correct grammar and make your writing smooth and professional.",
                fontSize: 14,
                color: Colors.black54,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
