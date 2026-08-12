import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:image_picker/image_picker.dart';
import 'package:plantdesease/identifying_store.dart';
import 'package:translator/translator.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
class IdentifyingScreen extends StatefulWidget {
  final XFile image;

  const IdentifyingScreen({super.key, required this.image});

  @override
  State<IdentifyingScreen> createState() => _IdentifyingScreenState();
}

class _IdentifyingScreenState extends State<IdentifyingScreen> {
  final IdentifyingStore _identifyingStore = IdentifyingStore();
  final GoogleTranslator _translator = GoogleTranslator();

  String _selectedLanguage = 'en';
  final Map<String, String> _languages = {
    'en': 'English',
    'hi': 'Hindi',
    'mr': 'Marathi',
    'es': 'Spanish',
    'fr': 'French',
    'de': 'German',
  };

  double confidenceLevel = 73; // Dummy confidence level for now

  @override
  void initState() {
    super.initState();
    _identifyImage();
  }

  Future<void> _identifyImage() async {
    await _identifyingStore.identifyImage(widget.image);
    if (_identifyingStore.response != null) {
      _showTextFullScreen();
    }
  }



  Future<String> _translateResponse(String text) async {
    if (_selectedLanguage == 'en') return text;
    final translation = await _translator.translate(text, to: _selectedLanguage);
    return translation.text;
  }

  Future<void> _showTextFullScreen() async {
    final translatedText = await _translateResponse(_identifyingStore.response?.text ?? 'No response available.');
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.green,
            title: const Text('Identification Report', style: TextStyle(color: Colors.white)),
          ),
          body: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: SizedBox(
                        height: 150,
                        width: 150,
                        child: PieChart(
                          PieChartData(
                            sections: [
                              PieChartSectionData(
                                value: confidenceLevel,
                                color: Colors.green,
                                title: 'Conf ${confidenceLevel.toInt()}%',
                                radius: 50,
                                titleStyle: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              PieChartSectionData(
                                value: 100 - confidenceLevel,
                                color: Colors.grey.shade300,
                                title: '',
                                radius: 50,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Dummy Heatmap Representation (Placeholder)
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Container(
                        height: 100,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.green.shade200,
                        ),
                        child: const Center(
                          child: Text(
                            '🔴 Heatmap - Highlighting affected areas',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),



                    const SizedBox(height: 20),

                    // Translated Markdown Response
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 4,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                      child: Markdown(
                        data: translatedText,
                        shrinkWrap: true,
                      ),
                    ),
                    SizedBox(height: 10,),
                    ElevatedButton(onPressed: (){
                      _openWhatsAppGroup(context);
                    }, child: Text('Join Community',style: TextStyle(color: Colors.white),),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green
                    ),)
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _openWhatsAppGroup(BuildContext context) async {
    final Uri url = Uri.parse('https://chat.whatsapp.com/KjmhpFjjaNq8XtiFO0vYu5');

    // Try launching WhatsApp
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
    // Try launching in a web browser
    else if (await launchUrl(url, mode: LaunchMode.platformDefault)) {
      return;
    }
    // If both fail, open in WebView
    else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => WebViewScreen(url: url.toString()),
        ),
      );
    }
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Identifying Plant'),
        actions: [
          DropdownButton<String>(
            value: _selectedLanguage,
            icon: const Icon(Icons.language, color: Colors.white),
            dropdownColor: Colors.green,
            underline: Container(),
            onChanged: (String? newLanguage) {
              setState(() {
                _selectedLanguage = newLanguage!;
              });
            },
            items: _languages.entries.map<DropdownMenuItem<String>>(
                  (entry) => DropdownMenuItem<String>(
                value: entry.key,
                child: Text(
                  entry.value,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ).toList(),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            children: [
              Expanded(
                flex: 2,
                child: Image.file(
                  File(widget.image.path),
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
              Expanded(
                flex: 1,
                child: Observer(builder: (_) {
                  if (_identifyingStore.response != null) {
                    return const SizedBox.shrink();
                  }
                  return const Center(
                    child: CircularProgressIndicator(
                      color: Colors.green,
                    ),
                  );
                }),
              ),
            ],
          );
        },
      ),
    );
  }
}
class WebViewScreen extends StatelessWidget {
  final String url;

  const WebViewScreen({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("WhatsApp Group"),
        backgroundColor: Colors.green,
      ),
      body: InAppWebView(
        initialUrlRequest: URLRequest(url: WebUri(url)),
      ),
    );
  }
}