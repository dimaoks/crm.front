import 'package:flutter/material.dart';
import 'package:interactive_json_preview/interactive_json_preview.dart';

class PreviewScreen extends StatelessWidget {
  const PreviewScreen({super.key, required this.configuration});

  final Map<String, dynamic> configuration;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Preview'), centerTitle: false),
      body: InteractiveJsonPreview(data: configuration),
    );
  }
}
