import 'export.dart';
import  'package:sizer/sizer.dart';

class HumanizerTextView extends GetView<HumanizedController> {
  const HumanizerTextView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(left: 1.w ,right: 1.w , top: 2.w),
            child: Column(
              children: [
            Custom_Appbar(title: "Humanize Your Text"),
                SizedBox(height: 3.w,),
                buildSmartAiCard(),
                SizedBox(height: 3.w,),
                buildTextInputCard(
                  textcontroller: controller.promptC,
                  wordCount: 400,
                  onPaste: controller.onPast,
                  onUpload: controller.onUpload
                ),
                SizedBox(height: 3.w,),
                Obx((){
                  return AppButtonWidget(
                      onPressed: controller.isLoading.value ? null :  controller.humanizedText,
                      loader: controller.isLoading.value,
                      gradient: AppColors.primaryGradient,

                      width: 80.w,
                      height: 14.w,
                      radius: 20,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      text: "Humanized Text");
                }
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
  Widget buildSmartAiCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFB7E4F9), // light blue
            Color(0xFFA7F3D0), // light green
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: const Color(0xFF93C5FD), // subtle blue border
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Padding(
                  padding: EdgeInsets.only(top: 4),
                  child: SvgPicture.asset(AppIcons.aiIcons, color: Colors.black38,)
              ),

              const SizedBox(width: 10),
              AppText(
                "Smart AI Humanizer",
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ],
          ),
           SizedBox(height: 2.w),
          AppText(
            "Refine AI text into polished, human-quality content with a natural flow.",
            fontSize: 14,
            color: Colors.black.withOpacity(0.7),
          ),
        ],
      ),
    );
  }

  Widget buildTextInputCard({
    required TextEditingController textcontroller,
    required int wordCount,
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
          // Text Field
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
          TextField(
            controller: textcontroller,
            maxLength: wordCount,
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
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 13,
                ),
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
              )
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
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
