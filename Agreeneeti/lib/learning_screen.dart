import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class LearningPage extends StatelessWidget {
  final List<Map<String, String>> videos = [
    {
      "title": "Farming Tips",
      "thumbnail": "https://img.youtube.com/vi/JeU_EYFH1Jk/0.jpg",
      "url": "https://www.youtube.com/watch?v=JeU_EYFH1Jk",
    },
    {
      "title": "Agriculture Hacks",
      "thumbnail": "https://img.youtube.com/vi/oC3TSyX4-OU/0.jpg",
      "url": "https://www.youtube.com/watch?v=oC3TSyX4-OU",
    },
    {
      "title": "Fruit Drop News",
      "thumbnail": "https://img.youtube.com/vi/7x21boOzzro/0.jpg",
      "url": "https://www.youtube.com/watch?v=7x21boOzzro",
    },
    {
      "title": "How to use AgriNeeti",
      "thumbnail": "https://img.youtube.com/vi/gN-LKawuME0/0.jpg",
      "url": "https://www.youtube.com/watch?v=gN-LKawuME0",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Learning Page",style: TextStyle(color: Colors.white,fontSize: 24,fontWeight: FontWeight.bold),),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: videos.length,
        itemBuilder: (context, index) {
          final video = videos[index];
          return Card(
            elevation: 5,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(10),
              leading: Image.network(video["thumbnail"]!, fit: BoxFit.cover, width: 100),
              title: Text(video["title"]!, style: const TextStyle(fontWeight: FontWeight.bold)),
              trailing: const Icon(Icons.play_arrow, color: Colors.red),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => VideoWebView(video["url"]!)),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// WebView Screen to Open YouTube Video
class VideoWebView extends StatefulWidget {
  final String videoUrl;
  const VideoWebView(this.videoUrl, {super.key});

  @override
  State<VideoWebView> createState() => _VideoWebViewState();
}

class _VideoWebViewState extends State<VideoWebView> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..loadRequest(Uri.parse(widget.videoUrl))
      ..setJavaScriptMode(JavaScriptMode.unrestricted);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AgriNeeti",style: TextStyle(color: Colors.white,fontSize: 24,fontWeight: FontWeight.bold),), backgroundColor: Colors.green),
      body: WebViewWidget(controller: _controller),
    );
  }
}
