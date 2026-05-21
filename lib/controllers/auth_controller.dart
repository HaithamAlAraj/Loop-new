import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:loop/core/network/api_service.dart';
import 'package:loop/core/network/api_url.dart';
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
  final GlobalKey<FormState> signupDetailsFormKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  String selectedGender = 'Male';
  final List<String> genderOptions = ['Male', 'Female', 'Unknown'];

  void setGender(String? gender) {
    if (gender != null) {
      selectedGender = gender;
      notifyListeners();
    }
  }
  final apiService = ApiService(client: Client());

  @override
  void dispose() {
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    apiService.dispose();
    super.dispose();
  }

  void resetAllVariables() {
    obscurePassword = true;
    obscureConfirmPassword = true;
    emailController.clear();
    phoneController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    firstNameController.clear();
    lastNameController.clear();
    selectedGender = 'Male';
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

  String? nameValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  Future<void> _fetchAndSetUser() async {
    final userResponse = await apiService.getLoginUserDetails();
    if (!userResponse["success"]) return;
    user = UserModel.fromJson(userResponse["data"] as Map<String, dynamic>);
    await Future.wait([fetchStampCards(), fetchPoints()]);
    notifyListeners();
  }

  Future<void> fetchPoints() async {
    if (user == null) return;
    final response = await apiService.getUserPointsBalance(ApiUrl.defaultMallId);
    if (response["success"] && response["data"] is Map) {
      final data = response["data"] as Map<String, dynamic>;
      final points = (data['totalPoints'] as num?)?.toDouble() ?? 0;
      final evaluatedValue = (data['evaluatedValue'] as num?)?.toDouble() ?? 0;
      user = user!.copyWith(points: points, evaluatedValue: evaluatedValue);
    }
  }

  Future<void> fetchStampCards() async {
    if (user == null) return;
    final response = await apiService.getUserStampCards();
    if (response["success"] && response["data"] is List) {
      final list = response["data"] as List;
      user = user!.copyWith(
        stamps: list
            .map((e) => StampModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
    }
  }

  Future<void> checkToken() async {
    token = await AuthStorage.getAccessToken();
    if (token == null) return;
    await _fetchAndSetUser();
    if (user != null) {
      isLoggedIn = true;
      notifyListeners();
      return;
    }
    await AuthStorage.clearAccessToken();
    await AuthStorage.clearRefreshToken();
    token = null;
  }

  Future<void> login() async {
    if (!loginFormKey.currentState!.validate()) return;
    isLoading = true;
    notifyListeners();
    try {
      final response = await apiService.login(
        emailController.text,
        passwordController.text,
      );
      if (response["success"]) {
        final data = response["data"] as Map<String, dynamic>;
        await AuthStorage.setAccessToken(data["accessToken"]);
        await AuthStorage.setRefreshToken(data["refreshToken"]);
        token = data["accessToken"];
        await _fetchAndSetUser();
        if (user != null) {
          isLoggedIn = true;
          isLoading = false;
          notifyListeners();
          Get.offAll(() => DashboardScreen());
          return;
        }
      }
      final error = response["error"];
      final message = error is Map ? (error["error"] ?? 'Login failed') : 'Login failed';
      Get.closeAllSnackbars();
      Get.snackbar('Error', message.toString());
    } catch (e) {
      Get.closeAllSnackbars();
      Get.snackbar('Error', 'Connection failed. Please try again.');
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> signup() async {
    if (!signupDetailsFormKey.currentState!.validate()) return;
    isLoading = true;
    notifyListeners();
    try {
      final response = await apiService.register(
        emailController.text,
        firstNameController.text.trim(),
        lastNameController.text.trim(),
        phoneController.text,
        selectedGender,
        passwordController.text,
      );
      if (response["success"]) {
        isLoading = false;
        notifyListeners();
        Get.closeAllSnackbars();
        Get.snackbar('Success', 'Account created! Please log in.');
        Get.offAll(() => LoginScreen());
        return;
      }
      final error = response["error"];
      final message = error is Map ? (error["error"] ?? 'Registration failed') : 'Registration failed';
      Get.closeAllSnackbars();
      Get.snackbar('Error', message.toString());
    } catch (e) {
      Get.closeAllSnackbars();
      Get.snackbar('Error', 'Connection failed. Please try again.');
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> addPoints(int amount) async {
    try {
      final response = await apiService.addPoints(amount);
      if (response["success"]) {
        await fetchPoints();
      } else {
        user = user!.copyWith(points: user!.points - amount);
        notifyListeners();
        Get.closeAllSnackbars();
        Get.snackbar('Error', 'Failed to save points. Please try again.');
      }
    } catch (e) {
      user = user!.copyWith(points: user!.points - amount);
      notifyListeners();
      Get.closeAllSnackbars();
      Get.snackbar('Error', 'Connection failed. Please try again.');
    }
  }

  Future<void> logout() async {
    try {
      await apiService.logout();
    } catch (_) {}
    await AuthStorage.clearAccessToken();
    await AuthStorage.clearRefreshToken();
    token = null;
    isLoggedIn = false;
    user = null;
    resetAllVariables();
    notifyListeners();
    Get.offAll(() => LoginScreen());
  }
}
