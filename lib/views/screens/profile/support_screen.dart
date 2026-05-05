import 'package:flutter/material.dart';
import 'package:loop/core/themes/color_palette.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
        backgroundColor: ColorPalette.primary,
      ),
      body: const Center(
        child: Text(
          'Help and support content coming soon',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
