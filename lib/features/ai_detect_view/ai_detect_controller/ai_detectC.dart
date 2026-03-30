import 'dart:io';

import 'package:ai_humanizer/core/routes_config/routes.dart';
import 'package:ai_humanizer/features/home_view/export.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

class AiDetectC  extends GetxController{
  final promptC = TextEditingController();
  RxInt charCount = 0.obs;
  RxInt wordCount = 0.obs;
  Rx<File?> selectedImage = Rx<File?>(null);
  Future<void> onPast() async {
    final data = await Clipboard.getData('text/plain');

    if (data != null && data.text != null && data.text!.isNotEmpty) {
      promptC.text = data.text!;
    } else {
      Get.snackbar("Error", "Clipboard is empty");
    }
  }

  Future<void> onUpload() async {
    final picker = ImagePicker();

    final pickedFile =
    await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      selectedImage.value = File(pickedFile.path);

    }
  }

  ///  Remove Image
  void removeImage() {
    selectedImage.value = null;
  }



  void countText(String text) {
    charCount.value = text.length;

    wordCount.value = text.trim().isEmpty
        ? 0
        : text.trim().split(RegExp(r'\s+')).length;
  }
  void onDetectAi() {
     if(promptC.text.isEmpty || promptC.text.length < 20){
       Get.snackbar("alert message", "text should be at least 20 characters");
     }
     else{
       Get.toNamed(Routes.aiDetectResult);
     }
  }

  void onNewDetection () {
     promptC.clear();
     wordCount.value = 0;
    charCount.value = 0;
     Get.back();
  }
}
