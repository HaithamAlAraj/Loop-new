import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:loop/controllers/auth_controller.dart';
import 'package:loop/core/network/api_service.dart';

class ProfileProvider extends ChangeNotifier {
  final TextEditingController referController = TextEditingController();
  bool notificationsEnabled = true;
  AuthProvider? _authProvider;
  final apiService = ApiService(client: Client());

  final formKey = GlobalKey<FormState>();

  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late String gender;
  final List<String> _genderValues = ['M', 'F', 'Unknown'];

  void setAuthProvider(AuthProvider authProvider) {
    if (_authProvider != null) return;
    _authProvider = authProvider;
    final user = _authProvider?.user;
    if (user != null) {
      firstNameController = TextEditingController(text: user.firstName);
      lastNameController = TextEditingController(text: user.lastName);
      emailController = TextEditingController(text: user.email);
      phoneController = TextEditingController(text: user.phoneNumber);
      gender = normalizeGender(user.gender);
    }
  }

  void toggleNotifications(bool value) {
    notificationsEnabled = value;
    notifyListeners();
  }

  void onSubmitReferral() {}

  String normalizeGender(String? value) {
    final normalized = (value ?? '').trim().toLowerCase();
    switch (normalized) {
      case 'm':
      case 'male':
        return 'M';
      case 'f':
      case 'female':
        return 'F';
      case 'unknown':
      case 'other':
      case 'prefer not to say':
      case '':
        return 'Unknown';
      default:
        return _genderValues.contains(value) ? value! : 'Unknown';
    }
  }

  Future<void> saveEditUser(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;
    final user = _authProvider?.user;
    final normalized = normalizeGender(gender);
    final genderForApi = normalized == 'M'
        ? 'Male'
        : normalized == 'F'
        ? 'Female'
        : null;
    final response = await apiService.updateMyProfile(
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.trim(),
      phone: phoneController.text.trim(),
      gender: genderForApi,
      profileImageUrl: user?.profileImageUrl,
    );
    if (response["success"]) {
      final data = response["data"] as Map<String, dynamic>;
      final updatedUser = user!.copyWith(
        firstName: data['firstName'] as String? ?? user.firstName,
        lastName: data['lastName'] as String? ?? user.lastName,
        phoneNumber: data['phone'] as String? ?? user.phoneNumber,
        gender: data['gender'] as String? ?? user.gender,
        profileImageUrl: data['profileImageUrl'] as String?,
      );
      _authProvider?.user = updatedUser;
    }
    if (!context.mounted) return;
    Get.back();
  }

  @override
  void dispose() {
    referController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    apiService.dispose();
    super.dispose();
  }
}
