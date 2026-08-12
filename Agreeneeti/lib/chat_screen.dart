import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:translator/translator.dart';

class ChatBotScreen extends StatefulWidget {
  const ChatBotScreen({super.key});

  @override
  State<ChatBotScreen> createState() => _ChatBotScreenState();
}

class _ChatBotScreenState extends State<ChatBotScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];
  final GoogleTranslator _translator = GoogleTranslator();
  final GenerativeModel _model = GenerativeModel(
    model: 'gemini-2.5-flash',
    apiKey: 'AIzaSyD4y3o091VDV9Zyu6BIoITvzUSxaZ5eQpQ',
  );

  String _selectedLanguage = 'en'; // Default to English
  final Map<String, String> _languages = {
    'en': 'English',
    'hi': 'Hindi',
    'mr': 'Marathi',
    'es': 'Spanish',
    'fr': 'French',
    'de': 'German',
  };

  Future<void> _sendMessage() async {
    final userMessage = _controller.text.trim();
    if (userMessage.isEmpty) return;

    setState(() {
      _messages.add({'role': 'user', 'text': userMessage});
    });
    _controller.clear();

    // Detect language
    final detectedLanguage =
        (await _translator.translate(userMessage)).sourceLanguage.code;

    // Ensure focus on agriculture
    final prompt = (userMessage.contains('farm') ||
        userMessage.contains('crop') ||
        userMessage.contains('soil') ||
        userMessage.contains('plant'))
        ? userMessage
        : '$userMessage (Respond only with agriculture-related information in short)';

    try {
      final response = await _model.generateContent([
        Content.text(prompt),
      ]);
      var reply = response.text ?? 'Ask me about agriculture!';

      // Translate to the selected language
      if (_selectedLanguage != 'en') {
        reply = (await _translator.translate(reply, to: _selectedLanguage)).text;
      }

      setState(() {
        _messages.add({'role': 'bot', 'text': reply});
      });
    } catch (e) {
      setState(() {
        _messages.add({
          'role': 'bot',
          'text': 'Error: Unable to fetch response. Please try again.'
        });
      });
    }
  }

  List<TextSpan> _parseBoldText(String text) {
    final regex = RegExp(r'\*(.*?)\*'); // Detects *bold* text
    final List<TextSpan> spans = [];
    int currentIndex = 0;

    for (final match in regex.allMatches(text)) {
      if (match.start > currentIndex) {
        spans.add(TextSpan(text: text.substring(currentIndex, match.start)));
      }
      spans.add(TextSpan(
        text: match.group(1),
        style: const TextStyle(fontWeight: FontWeight.bold),
      ));
      currentIndex = match.end;
    }

    if (currentIndex < text.length) {
      spans.add(TextSpan(text: text.substring(currentIndex)));
    }

    return spans;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AgriNeeti ChatBot',style: TextStyle(color: Colors.white,fontSize: 24,fontWeight: FontWeight.bold),),
        backgroundColor: Colors.green,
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
                  (entry) {
                return DropdownMenuItem<String>(
                  value: entry.key,
                  child: Text(
                    entry.value,
                    style: const TextStyle(color: Colors.white),
                  ),
                );
              },
            ).toList(),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                final isUser = message['role'] == 'user';
                return Align(
                  alignment:
                  isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin:
                    const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isUser ? Colors.green[100] : Colors.grey[300],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: RichText(
                      text: TextSpan(
                        style:
                        const TextStyle(color: Colors.black, fontSize: 16),
                        children: _parseBoldText(message['text']!),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Ask about agriculture...',
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.green),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
