import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:image_picker/image_picker.dart';
import 'package:plantdesease/crop_price_store.dart';

class CropPricePredictionScreen extends StatefulWidget {
  const CropPricePredictionScreen({super.key});

  @override
  State<CropPricePredictionScreen> createState() => _CropPricePredictionScreenState();
}


class _CropPricePredictionScreenState extends State<CropPricePredictionScreen> {
  final CropPriceStore _cropPriceStore = CropPriceStore();
  XFile? _selectedImage;
  String _selectedLanguage = "en";

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() => _selectedImage = image);
      await _cropPriceStore.predictCropPrice(image);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text(
          "Crop Price",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 24),
        ),
        backgroundColor: Colors.green,
        elevation: 5,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: DropdownButton<String>(
              value: _selectedLanguage,
              dropdownColor: Colors.green[100],
              icon: const Icon(Icons.language, color: Colors.white),
              onChanged: (String? newValue) {
                setState(() => _selectedLanguage = newValue!);
              },
              items: const [
                DropdownMenuItem(value: "en", child: Text("English")),
                DropdownMenuItem(value: "hi", child: Text("Hindi")),
                DropdownMenuItem(value: "mr", child: Text("Marathi")),
                DropdownMenuItem(value: "te", child: Text("Telugu")),
                DropdownMenuItem(value: "ta", child: Text("Tamil")),
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Image Upload Container
            Container(
              width: double.infinity,
              height: 250,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(color: Colors.black12, blurRadius: 5, spreadRadius: 2)
                ],
              ),
              child: _selectedImage == null
                  ? Center(
                child: ElevatedButton.icon(
                  onPressed: _pickImage,
                  icon: const Icon(Icons.upload, size: 24, color: Colors.white),
                  label: const Text("Upload Crop Image", style: TextStyle(fontSize: 18)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              )
                  : ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(File(_selectedImage!.path), fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 20),

            // Observer Widget for Result
            Observer(builder: (_) {
              if (_cropPriceStore.response == null) {
                return const Center(
                  child: CircularProgressIndicator(color: Colors.green),
                );
              }

              return Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Prediction Result",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green),
                      ),
                      const SizedBox(height: 10),

                      // Scrollable Result Container
                      Container(
                        height: 150,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(10),
                          child: Text.rich(
                            TextSpan(
                              children: _formatResponse(_cropPriceStore.response?.text ?? "No response available."),
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 20),

            // Change Image Button
            if (_selectedImage != null)
              ElevatedButton.icon(
                onPressed: _pickImage,
                icon: const Icon(Icons.refresh, size: 24, color: Colors.white),
                label: const Text("Change Image", style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Function to format text with *bold* parts
  List<TextSpan> _formatResponse(String response) {
    List<TextSpan> spans = [];
    RegExp exp = RegExp(r'\*(.*?)\*'); // Matches text inside asterisks
    int lastMatchEnd = 0;

    for (RegExpMatch match in exp.allMatches(response)) {
      // Add normal text before the match
      if (match.start > lastMatchEnd) {
        spans.add(TextSpan(text: response.substring(lastMatchEnd, match.start)));
      }

      // Add bold text
      spans.add(TextSpan(
        text: match.group(1),
        style: const TextStyle(fontWeight: FontWeight.bold),
      ));

      lastMatchEnd = match.end;
    }

    // Add remaining text after last match
    if (lastMatchEnd < response.length) {
      spans.add(TextSpan(text: response.substring(lastMatchEnd)));
    }

    return spans;
  }
}
