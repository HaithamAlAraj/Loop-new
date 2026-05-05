import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_url.dart';
import '../services/auth_storage.dart';

class ApiService {
  final http.Client _client;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  Future<Map<String, String>> get _headers async => {
        'Content-Type': 'application/json',
        if (await AuthStorage.getToken() != null)
          'Authorization': 'Bearer ${await AuthStorage.getToken()}',
      };

  // Auth endpoints
  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await _client.post(
      Uri.parse(ApiUrl.login),
      headers: await _headers,
      body: jsonEncode({'email': email, 'password': password}),
    );
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> refreshToken(String refreshToken) async {
    final response = await _client.post(
      Uri.parse(ApiUrl.refresh),
      headers: await _headers,
      body: jsonEncode({'refreshToken': refreshToken}),
    );
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> logout() async {
    final response = await _client.post(
      Uri.parse(ApiUrl.logout),
      headers: await _headers,
    );
    await AuthStorage.clearToken();
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> forgotPassword(String email) async {
    final response = await _client.post(
      Uri.parse(ApiUrl.forgotPassword),
      headers: await _headers,
      body: jsonEncode({'email': email}),
    );
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> resetPassword(
      String email, String resetToken, String newPassword) async {
    final response = await _client.post(
      Uri.parse(ApiUrl.resetPassword),
      headers: await _headers,
      body: jsonEncode({
        'email': email,
        'resetToken': resetToken,
        'newPassword': newPassword,
      }),
    );
    return _handleResponse(response);
  }

  // Users endpoints
  Future<Map<String, dynamic>> register(
      String email,
      String firstName,
      String lastName,
      String phone,
      String gender,
      String password) async {
    final response = await _client.post(
      Uri.parse(ApiUrl.register),
      headers: await _headers,
      body: jsonEncode({
        'email': email,
        'firstName': firstName,
        'lastName': lastName,
        'phone': phone,
        'gender': gender,
        'password': password,
      }),
    );
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> getUserById(String id) async {
    final response = await _client.get(
      Uri.parse('${ApiUrl.getUserById}/$id'),
      headers: await _headers,
    );
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> getUserPointsBalance(String mallId) async {
    final response = await _client.get(
      Uri.parse(ApiUrl.getUserPointsBalance).replace(
        queryParameters: {'mallId': mallId},
      ),
      headers: await _headers,
    );
    return _handleResponse(response);
  }

  // Shops endpoints
  Future<Map<String, dynamic>> getShops(
      String mallId, String? categoryId, String? searchTerm) async {
    final queryParams = {
      'mallId': mallId,
      if (categoryId != null) 'categoryId': categoryId,
      if (searchTerm != null) 'searchTerm': searchTerm,
    };
    final response = await _client.get(
      Uri.parse(ApiUrl.getShops).replace(queryParameters: queryParams),
      headers: await _headers,
    );
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> getShopById(
      String mallId, String shopId) async {
    final response = await _client.get(
      Uri.parse('${ApiUrl.getShopById}/$mallId/$shopId'),
      headers: await _headers,
    );
    return _handleResponse(response);
  }

  // Categories endpoints
  Future<Map<String, dynamic>> getCategories(String mallId) async {
    final response = await _client.get(
      Uri.parse(ApiUrl.getCategories).replace(
        queryParameters: {'mallId': mallId},
      ),
      headers: await _headers,
    );
    return _handleResponse(response);
  }

  // Offers endpoints
  Future<Map<String, dynamic>> getOffersByShopCategory(
      String mallId) async {
    final response = await _client.get(
      Uri.parse(ApiUrl.getOffersByShopCategory).replace(
        queryParameters: {'mallId': mallId},
      ),
      headers: await _headers,
    );
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> getOffersByShop(
      String mallId, String shopId) async {
    final response = await _client.get(
      Uri.parse('${ApiUrl.getOffersByShop}/$mallId/$shopId'),
      headers: await _headers,
    );
    return _handleResponse(response);
  }

  // Stamps endpoints
  Future<Map<String, dynamic>> getStamps(
      String mallId, String shopId) async {
    final response = await _client.get(
      Uri.parse(ApiUrl.getStamps).replace(
        queryParameters: {'mallId': mallId, 'shopId': shopId},
      ),
      headers: await _headers,
    );
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> getCompletedStamps() async {
    final response = await _client.get(
      Uri.parse(ApiUrl.getCompletedStamps),
      headers: await _headers,
    );
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> generateRedemptionQr(String stampId) async {
    final response = await _client.post(
      Uri.parse('${ApiUrl.generateRedemptionQr}/$stampId/redeem/qr'),
      headers: await _headers,
    );
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> confirmRedemptionQr(
      String qrCodeData) async {
    final response = await _client.post(
      Uri.parse(ApiUrl.confirmRedemptionQr),
      headers: await _headers,
      body: jsonEncode({'qrCodeData': qrCodeData}),
    );
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> getActiveShopStamps() async {
    final response = await _client.get(
      Uri.parse(ApiUrl.getActiveShopStamps),
      headers: await _headers,
    );
    return _handleResponse(response);
  }

  // User Stamp Cards endpoints
  Future<Map<String, dynamic>> getUserStampCards(String userId) async {
    final response = await _client.get(
      Uri.parse('${ApiUrl.getUserStampCards}/$userId/stamp-cards'),
      headers: await _headers,
    );
    return _handleResponse(response);
  }

  // Shop Admins endpoints
  Future<Map<String, dynamic>> shopAdminLogin(
      String email, String password) async {
    final response = await _client.post(
      Uri.parse(ApiUrl.shopAdminLogin),
      headers: await _headers,
      body: jsonEncode({'email': email, 'password': password}),
    );
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> shopAdminRefresh(
      String refreshToken) async {
    final response = await _client.post(
      Uri.parse(ApiUrl.shopAdminRefresh),
      headers: await _headers,
      body: jsonEncode({'refreshToken': refreshToken}),
    );
    return _handleResponse(response);
  }

  Map<String, dynamic> _handleResponse(http.Response response) {
    final body = jsonDecode(response.body);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return {'success': true, 'data': body};
    }
    return {'success': false, 'error': body};
  }

  void dispose() => _client.close();
}
