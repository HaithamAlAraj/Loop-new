import 'package:flutter/material.dart';
import 'package:loop/controllers/scan_controller.dart';
import 'package:provider/provider.dart';

class ReceiptScannerScreen extends StatefulWidget {
  const ReceiptScannerScreen({super.key});

  @override
  State<ReceiptScannerScreen> createState() => _ReceiptScannerScreenState();
}

class _ReceiptScannerScreenState extends State<ReceiptScannerScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ScanProvider>().pickImage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
