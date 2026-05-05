import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loop/core/services/auth_storage.dart';
import 'package:loop/models/stamp_model.dart';
import 'package:loop/models/user_model.dart';
import 'package:loop/views/screens/auth/login_screen.dart';
import 'package:loop/views/screens/dashboard/dashboard_screen.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? user;
  String? token;
  bool isLoading = false;
  bool isLoggedIn = false;
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;
  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void resetAllVariables() {
    obscurePassword = true;
    obscureConfirmPassword = true;
    emailController.clear();
    phoneController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
  }

  void toggleObscurePassword() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  void toggleObscureConfirmPassword() {
    obscureConfirmPassword = !obscureConfirmPassword;
    notifyListeners();
  }

  String? emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }
    return null;
  }

  String? phoneValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone number is required';
    }
    final phoneRegex = RegExp(r'^\+?[0-9]{9,15}$');
    if (!phoneRegex.hasMatch(value.trim())) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Password must contain at least one uppercase letter';
    }
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return 'Password must contain at least one lowercase letter';
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Password must contain at least one number';
    }
    return null;
  }

  String? confirmPasswordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != passwordController.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  Future<void> checkToken() async {
    token = await AuthStorage.getToken();
    if (token != null) {
      user = UserModel(
        email: "name@example.com",
        id: "1",
        firstName: "John",
        lastName: "Doe",
        phoneNumber: "0123456789",
        passwordHash: "1",
        gender: "Male",
        profileImageUrl: "",
        tierId: "",
        createdAt: DateTime.now(),
        stamps: stamps,
        points: 100,
      );
      isLoggedIn = true;
      notifyListeners();
    }
  }

  Future<void> login() async {
    if (loginFormKey.currentState!.validate()) {
      isLoading = true;
      notifyListeners();
      await Future.delayed(const Duration(seconds: 1));
      await AuthStorage.setToken("fake_token");
      user = UserModel(
        email: "name@example.com",
        id: "1",
        firstName: "John",
        lastName: "Doe",
        phoneNumber: "0123456789",
        passwordHash: "1",
        gender: "Male",
        profileImageUrl: "",
        tierId: "",
        createdAt: DateTime.now(),
        stamps: stamps,
        points: 100,
      );
      isLoggedIn = true;
      isLoading = false;
      notifyListeners();
      Get.offAll(() => DashboardScreen());
    }
  }

  Future<void> signup() async {
    isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));
    await AuthStorage.setToken("fake_token");
    user = UserModel(
      email: "name@example.com",
      id: "1",
      firstName: "John",
      lastName: "Doe",
      phoneNumber: "0123456789",
      passwordHash: "1",
      gender: "Male",
      profileImageUrl: "",
      tierId: "",
      createdAt: DateTime.now(),
      stamps: stamps,
      points: 100,
    );
    isLoggedIn = true;
    isLoading = false;
    notifyListeners();
    Get.offAll(() => DashboardScreen());
  }

  Future<void> logout() async {
    await AuthStorage.clearToken();
    token = null;
    isLoggedIn = false;
    user = null;
    resetAllVariables();
    notifyListeners();
    Get.offAll(() => LoginScreen());
  }
}
