import 'dart:developer';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';
import 'package:mobx/mobx.dart';

part 'crop_price_store.g.dart';

class CropPriceStore = _CropPriceStore with _$CropPriceStore;

abstract class _CropPriceStore with Store {
  @observable
  String? predictionError;

  @observable
  GenerateContentResponse? response;

  @observable
  String? cropName;

  @observable
  String? cropQuality;

  @observable
  String? predictedPrice;

  @observable
  String? growthAnalysis;

  @observable
  bool isLoading = false;

  final model = GenerativeModel(
    model: 'gemini-1.5-pro',
    apiKey: 'AIzaSyD4y3o091VDV9Zyu6BIoITvzUSxaZ5eQpQ',  // 🔥 Replace with your own API Key
  );

  @action
  Future<void> predictCropPrice(XFile image) async {
    isLoading = true;
    predictionError = null;
    try {
      final mimeType = lookupMimeType(image.path);
      if (mimeType == null || !mimeType.startsWith('image/')) {
        predictionError = 'Invalid image type. Please upload a valid image.';
        isLoading = false;
        return;
      }

      final bytes = await image.readAsBytes();
      final prompt = TextPart(
          "**Identify the crop**, **analyze its quality**, and **predict its approximate or guess price in India based on market trends **. "
              "Also, provide **growth analysis**, **suggest improvements**, and mark important insights in **bold** using markdown formatting."
      );

      response = await model.generateContent([
        Content.multi([
          prompt,
          DataPart(mimeType, bytes),
        ]),
      ]);

      // Parsing the response
      final textResponse = response?.text ?? "No response received.";
      final lines = textResponse.split("\n");

      cropName = lines.isNotEmpty ? lines[0] : "Unknown Crop";
      cropQuality = lines.length > 1 ? lines[1] : "Unknown Quality";
      predictedPrice = lines.length > 2 ? lines[2] : "Price not available";
      growthAnalysis = lines.length > 3 ? lines[3] : "No growth analysis provided.";

    } catch (e, stack) {
      log('Error: $e\n$stack');
      predictionError = 'An error occurred while processing the image.';
    } finally {
      isLoading = false;
    }
  }
}
