import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'api_url.dart';
import '../services/auth_storage.dart';

class ApiService {
  final http.Client _client;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  Future<Map<String, String>> get _headers async => {
    'Content-Type': 'application/json',
    if (await AuthStorage.getAccessToken() != null)
      'Authorization': 'Bearer ${await AuthStorage.getAccessToken()}',
  };

  // Auth endpoints
  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await _client.post(
      Uri.parse(ApiUrl.login),
      headers: await _headers,
      body: jsonEncode({'email': email, 'password': password}),
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> refreshToken(String refreshToken) async {
    final response = await _client.post(
      Uri.parse(ApiUrl.refresh),
      headers: await _headers,
      body: jsonEncode({'refreshToken': refreshToken}),
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> logout() async {
    final response = await _client.post(
      Uri.parse(ApiUrl.logout),
      headers: await _headers,
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> forgotPassword(String email) async {
    final response = await _client.post(
      Uri.parse(ApiUrl.forgotPassword),
      headers: await _headers,
      body: jsonEncode({'email': email}),
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> resetPassword(
    String email,
    String resetToken,
    String newPassword,
  ) async {
    final response = await _client.post(
      Uri.parse(ApiUrl.resetPassword),
      headers: await _headers,
      body: jsonEncode({
        'email': email,
        'resetToken': resetToken,
        'newPassword': newPassword,
      }),
    );
    return _handleResponse(response.body, response.statusCode);
  }

  // Users endpoints
  Future<Map<String, dynamic>> register(
    String email,
    String firstName,
    String lastName,
    String phone,
    String gender,
    String password,
  ) async {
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
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> getUserById(String id) async {
    final response = await _client.get(
      Uri.parse('${ApiUrl.getUserById}/$id'),
      headers: await _headers,
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> getUserPointsBalance(String mallId) async {
    final response = await _client.get(
      Uri.parse(
        ApiUrl.getUserPointsBalance,
      ).replace(queryParameters: {'mallId': mallId}),
      headers: await _headers,
    );
    return _handleResponse(response.body, response.statusCode);
  }

  // Shops endpoints
  Future<Map<String, dynamic>> getShops(
    String mallId,
    String? categoryId,
    String? searchTerm, {
    int pageNumber = 1,
    int pageSize = 10,
  }) async {
    final queryParams = <String, String>{
      'pageNumber': pageNumber.toString(),
      'pageSize': pageSize.toString(),
    };
    if (categoryId != null) queryParams['categoryId'] = categoryId;
    if (searchTerm != null) queryParams['searchTerm'] = searchTerm;
    final response = await _client.get(
      Uri.parse(ApiUrl.getShops).replace(queryParameters: queryParams),
      headers: {...await _headers, ApiUrl.mallIdHeader: mallId},
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> getShopById(String mallId, String shopId) async {
    final response = await _client.get(
      Uri.parse('${ApiUrl.getShopById}/$shopId'),
      headers: {...await _headers, ApiUrl.mallIdHeader: mallId},
    );
    return _handleResponse(response.body, response.statusCode);
  }

  // Categories endpoints
  Future<Map<String, dynamic>> getCategories(String mallId) async {
    final response = await _client.get(
      Uri.parse(
        ApiUrl.getCategories,
      ).replace(queryParameters: {'mallId': mallId}),
      headers: await _headers,
    );
    return _handleResponse(response.body, response.statusCode);
  }

  // Offers endpoints
  Future<Map<String, dynamic>> getOffersByShopCategory(String mallId) async {
    final response = await _client.get(
      Uri.parse(
        ApiUrl.getOffersByShopCategory,
      ).replace(queryParameters: {'mallId': mallId}),
      headers: await _headers,
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> getOffersByShop(
    String mallId,
    String shopId,
  ) async {
    final response = await _client.get(
      Uri.parse('${ApiUrl.getOffersByShop}/$mallId/$shopId'),
      headers: await _headers,
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> getOfferById(String offerId) async {
    final response = await _client.get(
      Uri.parse('${ApiUrl.getOfferById}/$offerId'),
      headers: await _headers,
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> generateOfferRedemptionQr(String offerId) async {
    final response = await _client.post(
      Uri.parse('${ApiUrl.generateOfferRedemptionQr}/$offerId/redeem/qr'),
      headers: await _headers,
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> confirmOfferRedemption(String qrId) async {
    final response = await _client.post(
      Uri.parse(ApiUrl.confirmOfferRedemption),
      headers: await _headers,
      body: jsonEncode({'qrId': qrId}),
    );
    return _handleResponse(response.body, response.statusCode);
  }

  // Stamps endpoints
  Future<Map<String, dynamic>> getStamps(String mallId, String shopId) async {
    final response = await _client.get(
      Uri.parse(
        ApiUrl.getStamps,
      ).replace(queryParameters: {'mallId': mallId, 'shopId': shopId}),
      headers: await _headers,
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> getCompletedStamps() async {
    final response = await _client.get(
      Uri.parse(ApiUrl.getCompletedStamps),
      headers: await _headers,
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> generateRedemptionQr(String stampId) async {
    final response = await _client.post(
      Uri.parse('${ApiUrl.getStamps}/$stampId/redemption-qr'),
      headers: await _headers,
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> confirmRedemptionQr(String qrId) async {
    final response = await _client.post(
      Uri.parse(ApiUrl.confirmRedemptionQr),
      headers: await _headers,
      body: jsonEncode({'qrId': qrId}),
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> getActiveShopStamps() async {
    final response = await _client.get(
      Uri.parse(ApiUrl.getActiveShopStamps),
      headers: await _headers,
    );
    return _handleResponse(response.body, response.statusCode);
  }

  // User Stamp Cards endpoints
  Future<Map<String, dynamic>> getUserStampCards() async {
    final response = await _client.get(
      Uri.parse(ApiUrl.getUserStampCards),
      headers: await _headers,
    );
    return _handleResponse(response.body, response.statusCode);
  }

  // Shop Admins endpoints
  Future<Map<String, dynamic>> shopAdminLogin(
    String email,
    String password,
  ) async {
    final response = await _client.post(
      Uri.parse(ApiUrl.shopAdminLogin),
      headers: await _headers,
      body: jsonEncode({'email': email, 'password': password}),
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> shopAdminRefresh(String refreshToken) async {
    final response = await _client.post(
      Uri.parse(ApiUrl.shopAdminRefresh),
      headers: await _headers,
      body: jsonEncode({'refreshToken': refreshToken}),
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> shopAdminConfirmPointsRedemptionQr(
    String qrId,
  ) async {
    final response = await _client.post(
      Uri.parse(ApiUrl.shopAdminConfirmPointsRedemptionQr),
      headers: await _headers,
      body: jsonEncode({'qrId': qrId}),
    );
    return _handleResponse(response.body, response.statusCode);
  }

  // Users - new endpoints
  Future<Map<String, dynamic>> getLoginUserDetails() async {
    final response = await _client.get(
      Uri.parse(ApiUrl.getLoginUserDetails),
      headers: await _headers,
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> updateMyProfile({
    String? firstName,
    String? lastName,
    String? phone,
    String? gender,
    String? profileImageUrl,
  }) async {
    final body = <String, dynamic>{};
    if (firstName != null) body['firstName'] = firstName;
    if (lastName != null) body['lastName'] = lastName;
    if (phone != null) body['phone'] = phone;
    if (gender == 'Male') body['gender'] = 1;
    if (gender == 'Female') body['gender'] = 2;
    if (profileImageUrl != null) body['profileImageUrl'] = profileImageUrl;
    final response = await _client.put(
      Uri.parse(ApiUrl.updateMyProfile),
      headers: await _headers,
      body: jsonEncode(body),
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> generatePointsRedemptionQr(
    int pointsToRedeem,
  ) async {
    final response = await _client.post(
      Uri.parse(ApiUrl.generatePointsRedemptionQr),
      headers: await _headers,
      body: jsonEncode({'pointsToRedeem': pointsToRedeem}),
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> generateCollectQr(
    String stampId,
    int stampsCount,
  ) async {
    final response = await _client.post(
      Uri.parse(
        '${ApiUrl.getStamps}/$stampId/collection-qr',
      ).replace(queryParameters: {'stampsCount': stampsCount.toString()}),
      headers: await _headers,
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> scanCollectQr(String qrId) async {
    final response = await _client.post(
      Uri.parse(ApiUrl.scanCollectQr),
      headers: await _headers,
      body: jsonEncode({'qrId': qrId}),
    );
    return _handleResponse(response.body, response.statusCode);
  }

  // Receipts endpoints
  Future<Map<String, dynamic>> processReceiptOcr(
    String mallId,
    String fileName,
    List<int> fileBytes,
  ) async {
    final request = http.MultipartRequest(
      'POST',
      Uri.parse(ApiUrl.receiptsOcr),
    );

    request.headers.addAll(await _headers);
    request.headers[ApiUrl.mallIdHeader] = mallId;

    final mimeType = lookupMimeType(fileName) ?? 'image/jpeg';
    final mimeParts = mimeType.split('/');

    request.files.add(
      http.MultipartFile.fromBytes(
        'file',
        fileBytes,
        filename: fileName,
        contentType: MediaType(mimeParts[0], mimeParts[1]),
      ),
    );

    final streamedResponse = await _client.send(request);

    final responseBody = await streamedResponse.stream.bytesToString();

    return _handleResponse(responseBody, streamedResponse.statusCode);
  }

  Future<Map<String, dynamic>> uploadProfileImage(
    String fileName,
    List<int> fileBytes,
  ) async {
    final request = http.MultipartRequest(
      'POST',
      Uri.parse(ApiUrl.uploadProfileImage),
    );

    request.headers.addAll(await _headers);

    final mimeType = lookupMimeType(fileName) ?? 'image/jpeg';
    final mimeParts = mimeType.split('/');

    request.files.add(
      http.MultipartFile.fromBytes(
        'ImageFile',
        fileBytes,
        filename: fileName,
        contentType: MediaType(mimeParts[0], mimeParts[1]),
      ),
    );

    final streamedResponse = await _client.send(request);
    final responseBody = await streamedResponse.stream.bytesToString();
    return _handleResponse(responseBody, streamedResponse.statusCode);
  }

  Future<Map<String, dynamic>> addPoints(int amount) async {
    final response = await _client.post(
      Uri.parse(ApiUrl.addPoints),
      headers: await _headers,
      body: jsonEncode({'amount': amount}),
    );
    return _handleResponse(response.body, response.statusCode);
  }

  Map<String, dynamic> _handleResponse(String body, int statusCode) {
    if (statusCode >= 200 && statusCode < 300) {
      if (body.isEmpty) {
        return {'success': true, 'data': null};
      }
      return {'success': true, 'data': _decodeResponseBody(body)};
    }

    if (body.isEmpty) {
      return {
        'success': false,
        'error': 'Request failed with status $statusCode',
      };
    }

    return {'success': false, 'error': _decodeResponseBody(body)};
  }

  dynamic _decodeResponseBody(String body) {
    try {
      return jsonDecode(body);
    } on FormatException {
      return body;
    }
  }

  void dispose() => _client.close();
}
