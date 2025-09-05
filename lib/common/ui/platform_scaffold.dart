import 'package:flutter/material.dart';

class PlatformScaffold extends StatelessWidget {
  const PlatformScaffold({super.key, required this.body});

  final Widget body;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: ColoredBox(
      color: const Color(0xFFEFF3F6),
      child: Padding(padding: const EdgeInsets.symmetric(horizontal: 16).copyWith(top: 8), child: body),
    ),
  );
}
