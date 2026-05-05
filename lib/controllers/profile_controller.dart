import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loop/controllers/auth_controller.dart';

class ProfileProvider extends ChangeNotifier {
  final TextEditingController referController = TextEditingController();
  bool notificationsEnabled = true;
  AuthProvider? _authProvider;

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

  Future<void> confirmDeleteAccount(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete account?'),
        content: const Text('This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red.shade700),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    //TODO: Send request to delete account

    // ScaffoldMessenger.of(context).clearSnackBars();
    // ScaffoldMessenger.of(
    //   context,
    // ).showSnackBar(const SnackBar(content: Text('Account deletion requested')));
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

  void saveEditUser(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;
    final user = _authProvider?.user;
    final updatedUser = user!.copyWith(
      email: emailController.text.trim(),
      phoneNumber: phoneController.text.trim(),
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.trim(),
      gender: normalizeGender(gender),
    );
    _authProvider?.user = updatedUser;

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
    super.dispose();
  }
}
