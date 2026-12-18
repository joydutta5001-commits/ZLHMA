import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() => runApp(const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ZlhmaApp(),
    ));

class ZlhmaApp extends StatefulWidget {
  const ZlhmaApp({super.key});
  @override
  State<ZlhmaApp> createState() => _ZlhmaAppState();
}

class _ZlhmaAppState extends State<ZlhmaApp> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse('https://example.com'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0F17),
      body: SafeArea(child: WebViewWidget(controller: _controller)),
    );
  }
}
