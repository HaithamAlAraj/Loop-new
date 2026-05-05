import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loop/controllers/auth_controller.dart';
import 'package:loop/models/stamp_model.dart';
import 'package:loop/models/store_model.dart';
import 'package:loop/models/tag.dart';
import 'package:loop/models/user_model.dart';
import 'package:loop/views/screens/dashboard/home_screen.dart';
import 'package:loop/views/screens/dashboard/profile_screen.dart';
import 'package:loop/views/screens/dashboard/redeem_screen.dart';
import 'package:loop/views/screens/dashboard/scan_screen.dart';
import 'package:loop/views/screens/dashboard/search_screen.dart';
import 'package:loop/views/screens/profile/edit_user_screen.dart';
import 'package:loop/views/screens/redeem/redeem_qr_screen.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class DashboardProvider extends ChangeNotifier {
  AuthProvider? _authProvider;
  Future<void>? receiptInit;
  int currentIndex = 0;
  final List<Tag> selectedCategories = [];
  final List<Widget?> _pages = List<Widget?>.filled(5, null);
  Key qrViewKey = const ValueKey('qr-view');

  MobileScannerController? qrController;
  CameraController? receiptController;
  final TextEditingController searchController = TextEditingController();
  final TextEditingController pointsController = TextEditingController();

  List<Widget> get pages =>
      _pages.map((e) => e ?? const SizedBox.shrink()).toList();
  double get pointsBalance {
    return user?.points ?? 0;
  }

  double get cashValue {
    return pointsBalance / 10;
  }

  UserModel? get user => _authProvider?.user;
  List<StampModel> get completedStamps {
    final stamps = user?.stamps;
    if (stamps == null) return [];
    return stamps.where((s) => s.isCompleted).toList();
  }

  DashboardProvider() {
    _pages[0] = const HomeScreen();
    _pages[1] = const RedeemScreen();
    _pages[2] = const ScanScreen();
    _pages[3] = const SearchScreen();
    _pages[4] = const ProfileScreen();
  }

  void setTab(int index) {
    if (index == currentIndex) return;
    currentIndex = index;
    notifyListeners();
  }

  void setAuthProvider(AuthProvider authProvider) {
    _authProvider = authProvider;
  }

  void setUser(UserModel? newUser) {
    _authProvider?.user = newUser;
    notifyListeners();
  }

  Future<void> openEditUser() async {
    final updatedUser = await Get.to(() => const EditUserScreen());
    if (updatedUser != null) {
      setUser(updatedUser);
    }
  }

  void openQr({required String payload, required String title}) {
    Get.to(() => RedeemQrScreen(payload: payload, title: title));
  }

  void onRedeemStamp(StampModel stamp, String storeName) {
    openQr(
      payload: 'stamp_${stamp.id}_${stamp.storeId}_${user!.id}',
      title: 'Redeem ${stamp.itemName}',
    );
  }

  void onRedeemPoints(double balance) {
    final double? requestedPoints = double.tryParse(
      pointsController.text.trim(),
    );
    if (requestedPoints == null || requestedPoints <= 0) {
      Get.closeAllSnackbars();
      Get.snackbar("", 'Enter a valid number of points to redeem.');
      return;
    }
    if (requestedPoints > balance) {
      Get.closeAllSnackbars();
      Get.snackbar(
        "",
        'You only have ${balance.toStringAsFixed(0)} points available.',
      );
      return;
    }
    openQr(
      payload: 'points_${requestedPoints}_${user!.id}',
      title: 'Redeem ${requestedPoints.toStringAsFixed(0)} points',
    );
  }

  String storeName(String storeId) {
    try {
      return stores.firstWhere((s) => s.id == storeId).name;
    } catch (_) {
      return 'Store';
    }
  }

  List<StoreModel> getFilteredStores(String query) {
    final lowerQuery = query.trim().toLowerCase();
    return stores.where((store) {
      final matchesQuery =
          lowerQuery.isEmpty ||
          store.name.toLowerCase().contains(lowerQuery) ||
          store.formattedTags.toLowerCase().contains(lowerQuery);

      final matchesCategory =
          selectedCategories.isEmpty ||
          selectedCategories.every(store.tags.contains);

      return matchesQuery && matchesCategory;
    }).toList();
  }

  void toggleCategory(Tag category) {
    if (selectedCategories.contains(category)) {
      selectedCategories.remove(category);
    } else {
      selectedCategories.add(category);
    }
    notifyListeners();
  }

  @override
  void dispose() {
    qrController?.dispose();
    receiptController?.dispose();
    pointsController.dispose();
    searchController.dispose();
    super.dispose();
  }
}
