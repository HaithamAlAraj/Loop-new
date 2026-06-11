import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loop/controllers/dashboard_controller.dart';
import 'package:loop/controllers/profile_controller.dart';
import 'package:loop/controllers/scan_controller.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'controllers/auth_controller.dart';
import 'views/screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
        ChangeNotifierProxyProvider<AuthProvider, DashboardProvider>(
          create: (_) => DashboardProvider(),
          update: (_, authProvider, dashboardProvider) {
            dashboardProvider!.setAuthProvider(authProvider);
            return dashboardProvider;
          },
        ),
        ChangeNotifierProxyProvider<AuthProvider, ScanProvider>(
          create: (_) => ScanProvider(),
          update: (_, authProvider, scanProvider) {
            scanProvider!.setAuthProvider(authProvider);
            return scanProvider;
          },
        ),
      ],
      child: Sizer(
        builder: (context, orientation, screenType) => GetMaterialApp(
          debugShowCheckedModeBanner: false,
          home: const SplashScreen(),
          theme: Theme.of(
            context,
          ).copyWith(scaffoldBackgroundColor: Colors.white),
        ),
      ),
    );
  }
}
