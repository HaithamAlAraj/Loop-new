import 'dart:async';

import 'package:flutter/material.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:qr_flutter/qr_flutter.dart';

class RedeemQrScreen extends StatefulWidget {
  const RedeemQrScreen({super.key, required this.payload, required this.title, this.expiresAt});

  final String payload;
  final String title;
  final DateTime? expiresAt;

  @override
  State<RedeemQrScreen> createState() => _RedeemQrScreenState();
}

class _RedeemQrScreenState extends State<RedeemQrScreen> {
  Timer? _timer;
  Duration _remaining = Duration.zero;

  @override
  void initState() {
    super.initState();
    if (widget.expiresAt != null) {
      _remaining = widget.expiresAt!.difference(DateTime.now());
      if (_remaining.isNegative) _remaining = Duration.zero;
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        final diff = widget.expiresAt!.difference(DateTime.now());
        if (diff.isNegative) {
          _timer?.cancel();
          setState(() => _remaining = Duration.zero);
        } else {
          setState(() => _remaining = diff);
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorPalette.primary,
        title: Text(
          widget.title,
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
                child: QrImageView(data: widget.payload, size: size.width * 0.8),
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
            if (widget.expiresAt != null) ...[
              SizedBox(height: size.height * 0.016),
              Text(
                _remaining.isNegative || _remaining == Duration.zero
                    ? 'Expired'
                    : 'Expires in ${_formatDuration(_remaining)}',
                style: TextStyle(
                  color: Colors.red.shade600,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatDuration(Duration d) {
    final mins = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final secs = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '${d.inHours > 0 ? '${d.inHours}:' : ''}$mins:$secs';
  }
}
