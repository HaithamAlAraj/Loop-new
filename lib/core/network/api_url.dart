class ApiUrl {
  final String baseUrl;

  ApiUrl.remote() : baseUrl = 'https://loop-web-api.up.railway.app/api';
  ApiUrl.local() : baseUrl = 'http://localhost:8080/api';

  static const String mallIdHeader = 'X-Mall-Id';
  static const String defaultMallId = '22222222-0000-0000-0000-000000000001';

  // Auth endpoints
  String get login => '$baseUrl/auth/login';
  String get refresh => '$baseUrl/auth/refresh';
  String get logout => '$baseUrl/auth/logout';
  String get forgotPassword => '$baseUrl/auth/forgot-password';
  String get resetPassword => '$baseUrl/auth/reset-password';

  // Users endpoints
  String get register => '$baseUrl/users/register';
  String get getUserById => '$baseUrl/users';
  String get getLoginUserDetails => '$baseUrl/users/me';
  String get getUserPointsBalance => '$baseUrl/users/points/balance';
  String get updateMyProfile => '$baseUrl/users/me';
  String get addPoints => '$baseUrl/users/points';
  String get generatePointsRedemptionQr =>
      '$baseUrl/users/points/redemption-qr';
  String get uploadProfileImage => '$baseUrl/users/profile-image';

  // Shops endpoints
  String get getShops => '$baseUrl/shops';
  String get getShopById => '$baseUrl/shops';

  // Categories endpoints
  String get getCategories => '$baseUrl/categories';

  // Offers endpoints
  String get getOffersByShopCategory => '$baseUrl/offers';
  String get getOffersByShop => '$baseUrl/offers';
  String get getOfferById => '$baseUrl/offers';
  String get generateOfferRedemptionQr => '$baseUrl/offers';
  String get confirmOfferRedemption => '$baseUrl/offers/redeem/confirm';

  // Stamps endpoints
  String get getStamps => '$baseUrl/stamps';
  String get getCompletedStamps => '$baseUrl/stamps/completed';
  String get getActiveShopStamps => '$baseUrl/stamps/active';
  String get confirmRedemptionQr => '$baseUrl/stamps/redemption-qr/confirm';
  String get scanCollectQr => '$baseUrl/stamps/collection-qr/scan';

  // User Stamp Cards endpoints
  String get getUserStampCards => '$baseUrl/users/stamp-cards';

  // Shop Admins endpoints
  String get shopAdminLogin => '$baseUrl/shop-admins/login';
  String get shopAdminRefresh => '$baseUrl/shop-admins/refresh';
  String get shopAdminConfirmPointsRedemptionQr =>
      '$baseUrl/shop-admins/points/redemption-qr/confirm';

  // Receipts endpoints
  String get receiptsOcr => '$baseUrl/receipts/ocr';
}
