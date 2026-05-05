import 'package:get/get.dart';
import 'package:loop/core/utils/routes/routes_string.dart';
import 'package:loop/views/screens/dashboard/dashboard_screen.dart';
import 'package:loop/views/screens/dashboard/home_screen.dart';
import 'package:loop/views/screens/auth/login_screen.dart';
import 'package:loop/views/screens/auth/signup_screen.dart';
import 'package:loop/views/screens/splash_screen.dart';

class Routes {
  final List<GetPage> getPages = [
    GetPage(name: RoutesString.splash, page: () => const SplashScreen()),
    GetPage(name: RoutesString.login, page: () => LoginScreen()),
    GetPage(name: RoutesString.signup, page: () => SignupScreen()),
    GetPage(name: RoutesString.dashboard, page: () => const DashboardScreen()),
    GetPage(name: RoutesString.home, page: () => HomeScreen()),
  ];
}
