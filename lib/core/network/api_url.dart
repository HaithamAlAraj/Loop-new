class ApiUrl {
  static const String baseUrl = 'http://192.168.1.44:8080/api';
  static const String mallIdHeader = 'X-Mall-Id';
  static const String defaultMallId = '22222222-0000-0000-0000-000000000001';

  // Auth endpoints
  static const String login = '$baseUrl/auth/login';
  static const String refresh = '$baseUrl/auth/refresh';
  static const String logout = '$baseUrl/auth/logout';
  static const String forgotPassword = '$baseUrl/auth/forgot-password';
  static const String resetPassword = '$baseUrl/auth/reset-password';

  // Users endpoints
  static const String register = '$baseUrl/users/register';
  static const String getUserById = '$baseUrl/users';
  static const String getLoginUserDetails = '$baseUrl/users/me';
  static const String getUserPointsBalance = '$baseUrl/users/points/balance';
  static const String updateMyProfile = '$baseUrl/users/me';
  static const String addPoints = '$baseUrl/users/points';
  static const String generatePointsRedemptionQr =
      '$baseUrl/users/points/redemption-qr';
  static const String uploadProfileImage = '$baseUrl/users/profile-image';

  // Shops endpoints (mallId sent via X-Mall-Id header)
  static const String getShops = '$baseUrl/shops';
  static const String getShopById = '$baseUrl/shops';

  // Categories endpoints
  static const String getCategories = '$baseUrl/categories';

  // Offers endpoints
  static const String getOffersByShopCategory = '$baseUrl/offers';
  static const String getOffersByShop = '$baseUrl/offers';
  static const String getOfferById = '$baseUrl/offers';
  static const String generateOfferRedemptionQr = '$baseUrl/offers';
  static const String confirmOfferRedemption = '$baseUrl/offers/redeem/confirm';

  // Stamps endpoints
  static const String getStamps = '$baseUrl/stamps';
  static const String getCompletedStamps = '$baseUrl/stamps/completed';
  static const String getActiveShopStamps = '$baseUrl/stamps/active';
  static const String confirmRedemptionQr =
      '$baseUrl/stamps/redemption-qr/confirm';
  static const String scanCollectQr = '$baseUrl/stamps/collection-qr/scan';

  // User Stamp Cards endpoints
  static const String getUserStampCards = '$baseUrl/users/stamp-cards';

  // Shop Admins endpoints (route: shop-admins)
  static const String shopAdminLogin = '$baseUrl/shop-admins/login';
  static const String shopAdminRefresh = '$baseUrl/shop-admins/refresh';
  static const String shopAdminConfirmPointsRedemptionQr =
      '$baseUrl/shop-admins/points/redemption-qr/confirm';

  // Receipts endpoints
  static const String receiptsOcr = '$baseUrl/receipts/ocr';
}
