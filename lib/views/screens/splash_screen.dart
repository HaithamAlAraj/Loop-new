import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
    await authProvider.checkToken();

    Get.offAll(
      () => authProvider.token != null
          ? const DashboardScreen()
          : const LoginScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
