import 'dart:io';
import 'package:ai_humanizer/core/services/network_services/gemini_services.dart';
import 'package:ai_humanizer/core/services/storage_services/local_storage_services.dart';
import 'package:docx_template/docx_template.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';
import 'package:open_file/open_file.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/model/history_model.dart';
import '../../../core/routes_config/routes.dart';
import '../../home_view/export.dart';

class HumanizedController extends GetxController  {

  GeminiService geminiService = GeminiService();
  LocalStorageService localStorageService = LocalStorageService();

  final promptC = TextEditingController();

  RxBool originalText = false.obs;

  ///  Selected Image
  Rx<File?> selectedImage = Rx<File?>(null);

  RxBool isLoading = false.obs;
  RxBool reHumanizing = false.obs;
  RxString humanizedResult = "".obs;

  RxDouble score = 0.0.obs;
  RxInt improvedPercent = 0.obs;


  @override
  void onInit() {
    originalText.value = false; // default humanized
    super.onInit();
  }


  String get currentText {
    return originalText.value
        ? promptC.text
        : humanizedResult.value;
  }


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
    Clipboard.setData(ClipboardData(text: currentText));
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
    Share.share(currentText.trim());
  }

  void humanizedText() async {
    if (promptC.text.isEmpty || promptC.text.length < 3) {
      Get.snackbar("Alert Message", "Enter a valid text");
    } else {
      try {
        isLoading.value = true;

        final result =
        await geminiService.humanizeText(promptC.text.trim());

        ///  Assign values
        humanizedResult.value = result["text"] ?? "";
        score.value = (result["score"] ?? 0).toDouble();
        improvedPercent.value = result["improvement"] ?? 0;

        final now = DateTime.now();

        await localStorageService.saveHistory(
          HistoryModel(
            dotColor: "0xff10C89F",
            title: "Humanized Text",
            input: promptC.text.trim(),
            output: humanizedResult.value,
            date: "${now.day}/${now.month}/${now.year}",
            time:
            "${now.hour}:${now.minute.toString().padLeft(2, '0')}",
          ),
        );

        Get.toNamed(Routes.humanizedTextResultView);
      } catch (e) {
        Get.snackbar("Failed", "Failed to process text");
        print(e.toString());
      } finally {
        isLoading.value = false;
      }
    }
  }

  Future<bool> requestPermission() async {
    if (Platform.isAndroid) {
      if (await Permission.manageExternalStorage.isGranted) {
        return true;
      }

      var status = await Permission.manageExternalStorage.request();
      return status.isGranted;
    }
    return true;
  }

  Future<void> saveFile({
    required String fileName,
    required String format,
  }) async {
    try {
      /// Permission
      var isGranted = await requestPermission();
      if (!isGranted) {
        Get.snackbar("Permission", "Storage permission required");
        return;
      }

      ///  Get text
      final content = originalText.value
          ? promptC.text
          : humanizedResult.value;

      ///  Download path
      final dir = Directory("/storage/emulated/0/Download");

      if (!dir.existsSync()) {
        dir.createSync(recursive: true);
      }

      final filePath =
          "${dir.path}/$fileName.${format.toLowerCase()}";

      /// ================= TXT =================
      if (format == "TXT") {
        final file = File(filePath);
        await file.writeAsString(content);
      }

      /// ================= PDF =================
      else if (format == "PDF") {
        final pdf = pw.Document();

        pdf.addPage(
          pw.Page(
            build: (pw.Context context) {
              return pw.Text(
                content,
                style: pw.TextStyle(fontSize: 14),
              );
            },
          ),
        );

        final file = File(filePath);
        await file.writeAsBytes(await pdf.save());
      }

      /// ================= DOCX =================
      else if (format == "DOCX") {
        ///template file load (IMPORTANT)
        final data =
        await rootBundle.load("assets/template.docx");

        final docx = await DocxTemplate.fromBytes(data.buffer.asUint8List());

        /// replace variables
        final contentDocx = Content()
          ..add(TextContent("text", content));

        final generated =
        await docx.generate(contentDocx);

        final file = File(filePath);
        await file.writeAsBytes(generated!);
      }

      Get.snackbar("Success", "Saved in Downloads");

      ///  open file
      await OpenFile.open(filePath);

    } catch (e) {
      Get.snackbar("Error", "Failed to save file");
      print(e);
    }
  }

  Future<void> reHumanizeText() async {
    if (promptC.text.isEmpty || promptC.text.length < 3) {
      Get.snackbar("Alert", "No text to re-humanize");
      return;
    }

    try {
      reHumanizing.value = true;

      ///  API call again
      final result =
      await geminiService.humanizeText(promptC.text.trim());

      ///  Update values
      humanizedResult.value = result["text"] ?? "";
      score.value = (result["score"] ?? 0).toDouble();
      improvedPercent.value = result["improvement"] ?? 0;

      Get.snackbar("Success", "Text re-humanized");

    } catch (e) {
      reHumanizing.value = false;
      Get.snackbar("Error", "Failed to re-humanize");
      print(e);
    } finally {
      reHumanizing.value = false;
    }
  }
}