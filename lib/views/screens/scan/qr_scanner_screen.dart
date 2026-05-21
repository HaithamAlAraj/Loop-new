import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:loop/controllers/dashboard_controller.dart';
import 'package:loop/core/network/api_service.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';

class QrScannerScreen extends StatelessWidget {
  const QrScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final apiService = ApiService(client: Client());
    final dashboardProvider = context.read<DashboardProvider>();
    return Scaffold(
      body: MobileScanner(
        controller: MobileScannerController(
          detectionSpeed: DetectionSpeed.noDuplicates,
          returnImage: true,
        ),
        onDetect: (capture) async {
          final List<Barcode> barcodes = capture.barcodes;
          for (final barcode in barcodes) {
            final rawValue = barcode.rawValue;
            if (rawValue == null) continue;
            final response = await apiService.scanCollectQr(rawValue);
            if (response["success"]) {
              final data = response["data"] as Map<String, dynamic>;
              final isCompleted = data['isCompleted'] == true;
              Get.back();
              await dashboardProvider.refreshUserStamps();
              Get.dialog(
                AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  icon: Icon(
                    isCompleted ? Icons.celebration : Icons.check_circle,
                    color: Colors.green,
                    size: 56,
                  ),
                  title: Text(
                    isCompleted ? 'Stamp Completed' : 'Stamp Collected',
                    textAlign: TextAlign.center,
                  ),
                  content: Text(
                    'Counter: ${data['stampsCounter']}',
                    textAlign: TextAlign.center,
                  ),
                  actions: [
                    Center(
                      child: FilledButton(
                        onPressed: () => Get.back(),
                        child: const Text('Done'),
                      ),
                    ),
                  ],
                ),
                barrierDismissible: false,
              );
            } else {
              Get.back();
              Get.closeAllSnackbars();
              Get.snackbar('Error', 'Failed to process QR');
            }
          }
        },
      ),
    );
  }
}
