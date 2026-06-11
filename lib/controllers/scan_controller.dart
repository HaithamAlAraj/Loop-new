import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loop/core/network/api_service.dart';
import 'package:loop/core/network/api_url.dart';
import 'package:loop/controllers/auth_controller.dart';

class ScanProvider extends ChangeNotifier {
  File? image;
  final picker = ImagePicker();
  final apiService = ApiService(client: Client());
  AuthProvider? _authProvider;

  void setAuthProvider(AuthProvider authProvider) {
    _authProvider = authProvider;
  }

  Future<void> pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      image = File(pickedFile.path);
      final bytes = await image!.readAsBytes();
      final response = await apiService.processReceiptOcr(
        ApiUrl.defaultMallId,
        pickedFile.name,
        bytes,
      );
      Get.back();
      if (response["success"]) {
        final data = response["data"] as Map<String, dynamic>;
        await _authProvider?.fetchPoints();
        Get.snackbar(
          '✅ Receipt Accepted',
          'Merchant: ${data['merchantName'] ?? 'Unknown'}',
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
          duration: const Duration(seconds: 4),
        );
      } else {
        Get.snackbar(
          '❌ Receipt Rejected',
          'Failed to process receipt. Try again.',
          backgroundColor: Colors.red.shade100,
          colorText: Colors.red.shade900,
          duration: const Duration(seconds: 4),
        );
      }
    }
  }

  @override
  void dispose() {
    apiService.dispose();
    super.dispose();
  }
}
