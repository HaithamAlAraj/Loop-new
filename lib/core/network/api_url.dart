class ApiUrl {
  static const String baseUrl = 'http://localhost:5000/api';

  // Auth endpoints
  static const String login = '$baseUrl/auth/login';
  static const String refresh = '$baseUrl/auth/refresh';
  static const String logout = '$baseUrl/auth/logout';
  static const String forgotPassword = '$baseUrl/auth/forgot-password';
  static const String resetPassword = '$baseUrl/auth/reset-password';

  // Users endpoints
  static const String register = '$baseUrl/users/register';
  static const String getUserById = '$baseUrl/users';
  static const String getUserPointsBalance = '$baseUrl/users/GetUserPointsBalance';

  // Shops endpoints
  static const String getShops = '$baseUrl/shops';
  static const String getShopById = '$baseUrl/shops';

  // Categories endpoints
  static const String getCategories = '$baseUrl/categories';

  // Offers endpoints
  static const String getOffersByShopCategory = '$baseUrl/offers';
  static const String getOffersByShop = '$baseUrl/offers';

  // Stamps endpoints
  static const String getStamps = '$baseUrl/stamps';
  static const String getCompletedStamps = '$baseUrl/stamps/Colmpeted';
  static const String generateRedemptionQr = '$baseUrl/stamps';
  static const String confirmRedemptionQr = '$baseUrl/stamps/redeem/confirm';
  static const String getActiveShopStamps = '$baseUrl/stamps/active';

  // User Stamp Cards endpoints
  static const String getUserStampCards = '$baseUrl/users';

  // Shop Admins endpoints
  static const String shopAdminLogin = '$baseUrl/shopadmins/login';
  static const String shopAdminRefresh = '$baseUrl/shopadmins/refresh';
}
