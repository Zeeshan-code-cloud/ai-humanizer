import 'dart:io';
import 'package:ai_humanizer/core/services/network_services/gemini_services.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/routes_config/routes.dart';
import '../../home_view/export.dart';

class HumanizedController extends GetxController {

  GeminiService geminiService = GeminiService();
  final promptC = TextEditingController();

  RxBool originalText = false.obs;

  ///  Selected Image
  Rx<File?> selectedImage = Rx<File?>(null);

  RxBool isLoading = false.obs;
  RxString humanizedResult = "".obs;

  final score = 0.5;
  final improvedPercent = 95;
  ///  Paste from clipboard
  Future<void> onPast() async {
    final data = await Clipboard.getData('text/plain');

    if (data != null && data.text != null && data.text!.isNotEmpty) {
      promptC.text = data.text!;
    } else {
      Get.snackbar("Error", "Clipboard is empty");
    }
  }

  ///  Upload Image
  Future<void> onUpload() async {
    final picker = ImagePicker();

    final pickedFile =
    await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      selectedImage.value = File(pickedFile.path);

      //  Auto extract text
      await extractTextFromImage();
    }
  }

  ///  Remove Image
  void removeImage() {
    selectedImage.value = null;
  }

  void onCopy() {
    Clipboard.setData(ClipboardData(text: promptC.text));
    Get.snackbar("Copied", "Text copied",
        snackPosition: SnackPosition.BOTTOM);
  }

  Future<void> extractTextFromImage() async {
    if (selectedImage.value == null) {
      Get.snackbar("Error", "No image selected");
      return;
    }

    try {
      // Loader (optional)
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      final inputImage =
      InputImage.fromFile(selectedImage.value!);

      final textRecognizer = TextRecognizer();

      final RecognizedText recognizedText =
      await textRecognizer.processImage(inputImage);

      String extractedText = recognizedText.text;

      textRecognizer.close();

      Get.back(); // close loader

      if (extractedText.isNotEmpty) {
        //  Text ko controller me set kar do
        promptC.text = extractedText;

        Get.snackbar(
          "Success",
          "Text extracted from image",
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        Get.snackbar("Error", "No text found in image");
      }
    } catch (e) {
      Get.back();
      Get.snackbar("Error", "Failed to extract text");
    }
  }

  void onShare() {
    Share.share(promptC.text.trim());
  }

  void humanizedText()  async {
    if (promptC.text.isEmpty || promptC.text.length < 3) {
      Get.snackbar("Alert Message", "Enter a valid text");
    } else {
      try{
        isLoading.value = true;
      final result =   await geminiService.humanizeText(promptC.text.trim());
      humanizedResult.value = result;
        Get.toNamed(Routes.humanizedTextResultView);

      }
      catch (e){
        Get.snackbar("Failed", "failed to process the texts");
        print(e.toString());
      }
      finally {
        isLoading.value = false;
      }
    }
  }
}