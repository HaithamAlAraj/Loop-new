import 'package:flutter/material.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:qr_flutter/qr_flutter.dart';

class RedeemQrScreen extends StatelessWidget {
  const RedeemQrScreen({super.key, required this.payload, required this.title});

  final String payload;
  final String title;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorPalette.primary,
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(size.width * 0.04),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.04,
                  vertical: size.height * 0.02,
                ),
                child: QrImageView(data: payload, size: size.width * 0.8),
              ),
            ),
            SizedBox(height: size.height * 0.024),
            Text(
              'Let the cashier scan this QR to complete your redemption',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black.withValues(alpha: 0.7),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
