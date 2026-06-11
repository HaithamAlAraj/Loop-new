import 'dart:async';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:loop/controllers/auth_controller.dart';
import 'package:loop/core/network/api_service.dart';
import 'package:loop/core/network/api_url.dart';
import 'package:loop/models/category_model.dart';
import 'package:loop/models/offer_model.dart';
import 'package:loop/models/stamp_model.dart';
import 'package:loop/models/store_model.dart';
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
  final apiService = ApiService(client: Client());
  List<StoreModel> _stores = [];
  List<CategoryModel> _categories = [];
  List<CategoryOffersModel> _categoryOffers = [];
  List<StampModel> _completedStamps = [];
  Future<void>? _initFuture;
  bool _initialized = false;
  Future<void>? receiptInit;
  int _currentPage = 1;
  bool _hasMore = true;
  bool _isLoadingMore = false;
  static const int _pageSize = 10;

  Future<void> get initialization => _initFuture ?? Future.value();
  int currentIndex = 0;
  final List<CategoryModel> selectedCategories = [];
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

  double get cashValue => user?.evaluatedValue ?? 0;
  int get minRedemptionThreshold => user?.minRedemptionThreshold ?? 0;

  UserModel? get user => _authProvider?.user;
  List<StampModel> get completedStamps => _completedStamps;

  List<StoreModel> get stores => _stores;
  List<CategoryModel> get categories => _categories;
  List<CategoryOffersModel> get categoryOffers => _categoryOffers;
  bool get hasMore => _hasMore;
  bool get isLoadingMore => _isLoadingMore;

  DashboardProvider() {
    _pages[0] = const HomeScreen();
    _pages[1] = const RedeemScreen();
    _pages[2] = const ScanScreen();
    _pages[3] = const SearchScreen();
    _pages[4] = const ProfileScreen();
  }

  Future<void> fetchShops({String? categoryId, String? searchTerm, bool loadMore = false}) async {
    if (loadMore) {
      if (_isLoadingMore || !_hasMore) return;
      _isLoadingMore = true;
      notifyListeners();
    } else {
      _currentPage = 1;
      _stores = [];
      _hasMore = true;
    }

    final response = await apiService.getShops(
      ApiUrl.defaultMallId,
      categoryId,
      searchTerm,
      pageNumber: _currentPage,
      pageSize: _pageSize,
    );

    if (response["success"] && response["data"] is Map) {
      final paginatedData = response["data"] as Map<String, dynamic>;
      final shopList = paginatedData["data"];
      if (shopList is List) {
        final newStores = shopList
            .map((e) => StoreModel.fromJson(e as Map<String, dynamic>))
            .toList();

        if (loadMore) {
          _stores.addAll(newStores);
        } else {
          _stores = newStores;
        }

        _currentPage++;
        _hasMore = newStores.length >= _pageSize;
      }
    }

    _isLoadingMore = false;
    notifyListeners();
  }

  Future<void> loadMoreShops() async {
    final catId = selectedCategories.isNotEmpty ? selectedCategories.first.id : null;
    await fetchShops(
      categoryId: catId,
      searchTerm: searchController.text.trim(),
      loadMore: true,
    );
  }

  Future<void> fetchCategories() async {
    final response = await apiService.getCategories(ApiUrl.defaultMallId);
    if (response["success"] && response["data"] is List) {
      _categories = (response["data"] as List)
          .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
          .toList();
      notifyListeners();
    }
  }

  Future<void> fetchCategoryOffers() async {
    try {
      final response = await apiService.getOffersByShopCategory(
        ApiUrl.defaultMallId,
      );
      if (response["success"] && response["data"] is List) {
        _categoryOffers = (response["data"] as List)
            .map((e) => CategoryOffersModel.fromJson(e as Map<String, dynamic>))
            .toList();
        notifyListeners();
      }
    } catch (_) {}
  }

  Future<void> fetchCompletedStamps() async {
    final response = await apiService.getCompletedStamps();
    if (response["success"] && response["data"] is List) {
      _completedStamps = (response["data"] as List).map((e) {
        final json = e as Map<String, dynamic>;
        final description = json['stampDescription'] as String? ?? '';
        return StampModel(
          id: json['stampId'] as String? ?? '',
          itemName: description,
          description: description,
          totalSlots: 1,
          completedSlots: 1,
          icon: StampModel.iconFromString(json['iconUrl'] as String?),
          isCompleted: true,
          shopName: json['shopName'] as String?,
        );
      }).toList();
      notifyListeners();
    }
  }

  StoreModel? storeByName(String name) {
    try {
      return _stores.firstWhere(
        (s) => s.name.toLowerCase() == name.toLowerCase(),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> fetchShopDetail(String shopId) async {
    final response = await apiService.getShopById(ApiUrl.defaultMallId, shopId);
    if (!response["success"]) return;
    final detail = StoreModel.fromDetailJson(
      response["data"] as Map<String, dynamic>,
      shopId: shopId,
    );
    final index = _stores.indexWhere((s) => s.id == shopId);
    if (index != -1) {
      _stores[index] = detail;
    } else {
      _stores.add(detail);
    }
    notifyListeners();
  }

  Future<StoreModel?> fetchShopStampsAndOffers(String shopId) async {
    final store = storeById(shopId);
    if (store == null) return null;

    try {
      final detailFuture = apiService.getShopById(ApiUrl.defaultMallId, shopId);
      final stampsFuture = apiService.getStamps(ApiUrl.defaultMallId, shopId);
      final offersFuture = apiService.getOffersByShop(
        ApiUrl.defaultMallId,
        shopId,
      );
      final results = await Future.wait([
        detailFuture,
        stampsFuture,
        offersFuture,
      ]);

      final detailData = results[0];
      final stampsData = results[1];
      final offersData = results[2];

      StoreModel base = store;
      if (detailData["success"]) {
        final data = detailData["data"];
        if (data is Map<String, dynamic>) {
          base = StoreModel.fromDetailJson(data, shopId: shopId);
        }
      }

      List<StampModel> stamps = [];
      if (stampsData["success"] && stampsData["data"] is List) {
        stamps = (stampsData["data"] as List).map((e) {
          final json = e as Map<String, dynamic>;
          final completed = json['stampsCounter'] as int? ?? 0;
          final required = json['stampsRequired'] as int? ?? 0;
          return StampModel(
            id: '',
            itemName: json['stampName'] as String? ?? '',
            description: json['stampDescription'] as String?,
            totalSlots: required,
            completedSlots: completed,
            icon: StampModel.iconFromString(json['iconUrl'] as String?),
            isCompleted: json['isComplete'] as bool? ?? false,
          );
        }).toList();
      }

      List<OfferModel> offers = [];
      if (offersData["success"] && offersData["data"] is List) {
        offers = (offersData["data"] as List)
            .map(
              (e) => OfferModel.fromShopJson(
                e as Map<String, dynamic>,
                shopId: shopId,
              ),
            )
            .where((o) => !o.isRedeemed)
            .toList();
      }

      final updated = base.copyWith(stamps: stamps, offers: offers);
      final index = _stores.indexWhere((s) => s.id == shopId);
      if (index != -1) {
        _stores[index] = updated;
      }
      notifyListeners();
      return updated;
    } catch (e, stack) {
      debugPrint('[fetchShopStampsAndOffers] error: $e\n$stack');
      return store;
    }
  }

  void setTab(int index) {
    if (index == currentIndex) return;
    currentIndex = index;
    notifyListeners();
    if (index == 3) {
      fetchShops();
      fetchCategories();
    }
  }

  void setAuthProvider(AuthProvider authProvider) {
    _authProvider = authProvider;
    if (authProvider.isLoggedIn && !_initialized) {
      _initialized = true;
      _initFuture = Future.wait([
        fetchShops(),
        fetchCategoryOffers(),
        fetchCategories(),
        fetchCompletedStamps(),
      ]);
    }
    notifyListeners();
  }

  void setUser(UserModel? newUser) {
    _authProvider?.user = newUser;
    notifyListeners();
  }

  Future<void> refreshUserStamps() async {
    await Future.wait([
      if (_authProvider != null) _authProvider!.fetchStampCards(),
      fetchCompletedStamps(),
    ]);
    notifyListeners();
  }

  Future<void> openEditUser() async {
    final updatedUser = await Get.to(() => const EditUserScreen());
    if (updatedUser != null) {
      setUser(updatedUser);
    }
  }

  Future<void> openQr({
    required String payload,
    required String title,
    DateTime? expiresAt,
  }) async {
    await Get.to(
      () =>
          RedeemQrScreen(payload: payload, title: title, expiresAt: expiresAt),
    );
    await Future.wait([
      fetchCompletedStamps(),
      fetchCategoryOffers(),
      if (_authProvider != null) _authProvider!.fetchPoints(),
    ]);
    notifyListeners();
  }

  Future<void> onRedeemOffer(String offerId, String offerTitle) async {
    final response = await apiService.generateOfferRedemptionQr(offerId);
    if (!response["success"]) {
      Get.closeAllSnackbars();
      Get.snackbar("Error", "Failed to generate redemption QR");
      return;
    }
    final data = response["data"] as Map<String, dynamic>;
    final qrId = data['qrId'] as String;
    final expiresAt = data['expiresAtUtc'] != null
        ? DateTime.tryParse(data['expiresAtUtc'] as String)
        : null;
    await openQr(
      payload: qrId,
      title: 'Redeem $offerTitle',
      expiresAt: expiresAt,
    );
  }

  Future<void> onRedeemStamp(StampModel stamp, String storeName) async {
    if (stamp.id.isEmpty) {
      Get.closeAllSnackbars();
      Get.snackbar("Error", "Cannot redeem: stamp ID is missing");
      return;
    }
    final response = await apiService.generateRedemptionQr(stamp.id);
    if (!response["success"]) {
      Get.closeAllSnackbars();
      Get.snackbar("Error", "Failed to generate redemption QR");
      return;
    }
    final data = response["data"] as Map<String, dynamic>;
    final qrId = data['qrId'] as String;
    final expiresAt = data['expiresAtUtc'] != null
        ? DateTime.tryParse(data['expiresAtUtc'] as String)
        : null;
    await openQr(
      payload: qrId,
      title: 'Redeem ${stamp.itemName}',
      expiresAt: expiresAt,
    );
  }

  Future<void> onRedeemPoints(double balance) async {
    final int? requestedPoints = int.tryParse(pointsController.text.trim());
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
    final response = await apiService.generatePointsRedemptionQr(
      requestedPoints,
    );
    if (!response["success"]) {
      Get.closeAllSnackbars();
      Get.snackbar("Error", "Failed to generate QR");
      return;
    }
    final data = response["data"] as Map<String, dynamic>;
    final qrId = data['qrId'] as String;
    final expiresAt = data['expiresAtUtc'] != null
        ? DateTime.tryParse(data['expiresAtUtc'] as String)
        : null;
    await openQr(
      payload: qrId,
      title: 'Redeem $requestedPoints points',
      expiresAt: expiresAt,
    );
  }

  String storeName(String? storeId) {
    if (storeId == null) return 'Store';
    try {
      return stores.firstWhere((s) => s.id == storeId).name;
    } catch (_) {
      return 'Store';
    }
  }

  StoreModel? storeById(String storeId) {
    try {
      return stores.firstWhere((s) => s.id == storeId);
    } catch (_) {
      return null;
    }
  }

  List<StoreModel> getFilteredStores(String query) {
    final lowerQuery = query.trim().toLowerCase();
    return _stores.where((store) {
      final matchesQuery =
          lowerQuery.isEmpty ||
          store.name.toLowerCase().contains(lowerQuery) ||
          (store.categoryName?.toLowerCase().contains(lowerQuery) ?? false);

      final matchesCategory =
          selectedCategories.isEmpty ||
          selectedCategories.every(
            (cat) =>
                store.categoryName?.toLowerCase() == cat.name.toLowerCase(),
          );

      return matchesQuery && matchesCategory;
    }).toList();
  }

  void toggleCategory(CategoryModel category) {
    if (selectedCategories.contains(category)) {
      selectedCategories.remove(category);
    } else {
      selectedCategories.add(category);
    }
    notifyListeners();
    final catId = selectedCategories.isNotEmpty ? selectedCategories.first.id : null;
    fetchShops(categoryId: catId, searchTerm: searchController.text.trim());
  }

  @override
  void dispose() {
    qrController?.dispose();
    receiptController?.dispose();
    pointsController.dispose();
    searchController.dispose();
    apiService.dispose();
    super.dispose();
  }
}
