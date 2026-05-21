import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loop/controllers/dashboard_controller.dart';
import 'package:loop/core/services/auth_storage.dart';
import 'package:loop/views/screens/dashboard/dashboard_screen.dart';
import 'package:provider/provider.dart';
import '../../controllers/auth_controller.dart';
import 'auth/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    checkAuthStatus();
  }

  void checkAuthStatus() async {
    final authProvider = context.read<AuthProvider>();
    final dashboardProvider = context.read<DashboardProvider>();
    await authProvider.checkToken();

    if (authProvider.isLoggedIn) {
      await dashboardProvider.initialization;
      Get.offAll(() => const DashboardScreen());
    } else {
      await AuthStorage.clearAccessToken();
      await AuthStorage.clearRefreshToken();
      Get.offAll(() => const LoginScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
