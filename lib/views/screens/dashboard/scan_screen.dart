import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:loop/views/screens/scan/qr_scanner_screen.dart';
import 'package:loop/views/screens/scan/receipt_scanner_screen.dart';
import 'package:loop/views/widgets/scan_widgets/scan_choice.dart';
import 'package:sizer/sizer.dart';

class ScanScreen extends StatelessWidget {
  const ScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorPalette.primary,
        toolbarHeight: 1.h,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 10.w),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ScanChoice(
                icon: Icons.qr_code_2_rounded,
                text: "Scan QR Code",
                onTap: () => Get.to(() => const QrScannerScreen()),
              ),
              SizedBox(height: 2.h),
              ScanChoice(
                icon: Icons.receipt_long,
                text: "Scan Receipt",
                onTap: () => Get.to(() => const ReceiptScannerScreen()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
