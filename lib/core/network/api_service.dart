import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'api_url.dart';
import '../services/auth_storage.dart';

class ApiService {
  final http.Client _client;
  final ApiUrl _remoteUrl;
  final ApiUrl _localUrl;

  ApiService({http.Client? client, ApiUrl? remoteUrl, ApiUrl? localUrl})
    : _client = client ?? http.Client(),
      _remoteUrl = remoteUrl ?? ApiUrl.remote(),
      _localUrl = localUrl ?? ApiUrl.local();

  Future<Map<String, String>> get _headers async => {
    'Content-Type': 'application/json',
    if (await AuthStorage.getAccessToken() != null)
      'Authorization': 'Bearer ${await AuthStorage.getAccessToken()}',
  };

  Future<Map<String, dynamic>> _tryRemoteThenLocal(
    Future<http.Response> Function(ApiUrl url) request,
  ) async {
    http.Response? response;
    try {
      response = await request(_remoteUrl);
    } catch (_) {
      response = null;
    }
    if (response == null || response.statusCode >= 400) {
      try {
        response = await request(_localUrl);
      } catch (_) {
        return {'success': false, 'error': 'Both remote and local servers are unreachable'};
      }
    }
    return _handleResponse(response.body, response.statusCode);
  }

  Future<Map<String, dynamic>> _tryMultipartRemoteThenLocal(
    Future<http.StreamedResponse> Function(ApiUrl url) request,
  ) async {
    http.StreamedResponse? streamedResponse;
    try {
      streamedResponse = await request(_remoteUrl);
    } catch (_) {
      streamedResponse = null;
    }
    if (streamedResponse == null || streamedResponse.statusCode >= 400) {
      try {
        streamedResponse = await request(_localUrl);
      } catch (_) {
        return {'success': false, 'error': 'Both remote and local servers are unreachable'};
      }
    }
    final responseBody = await streamedResponse.stream.bytesToString();
    return _handleResponse(responseBody, streamedResponse.statusCode);
  }

  // Auth endpoints
  Future<Map<String, dynamic>> login(String email, String password) async {
    return _tryRemoteThenLocal(
      (url) async => _client.post(
        Uri.parse(url.login),
        headers: await _headers,
        body: jsonEncode({'email': email, 'password': password}),
      ),
    );
  }

  Future<Map<String, dynamic>> refreshToken(String refreshToken) async {
    return _tryRemoteThenLocal(
      (url) async => _client.post(
        Uri.parse(url.refresh),
        headers: await _headers,
        body: jsonEncode({'refreshToken': refreshToken}),
      ),
    );
  }

  Future<Map<String, dynamic>> logout() async {
    return _tryRemoteThenLocal(
      (url) async =>
          _client.post(Uri.parse(url.logout), headers: await _headers),
    );
  }

  Future<Map<String, dynamic>> forgotPassword(String email) async {
    return _tryRemoteThenLocal(
      (url) async => _client.post(
        Uri.parse(url.forgotPassword),
        headers: await _headers,
        body: jsonEncode({'email': email}),
      ),
    );
  }

  Future<Map<String, dynamic>> resetPassword(
    String email,
    String resetToken,
    String newPassword,
  ) async {
    return _tryRemoteThenLocal(
      (url) async => _client.post(
        Uri.parse(url.resetPassword),
        headers: await _headers,
        body: jsonEncode({
          'email': email,
          'resetToken': resetToken,
          'newPassword': newPassword,
        }),
      ),
    );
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
    return _tryRemoteThenLocal(
      (url) async => _client.post(
        Uri.parse(url.register),
        headers: await _headers,
        body: jsonEncode({
          'email': email,
          'firstName': firstName,
          'lastName': lastName,
          'phone': phone,
          'gender': gender,
          'password': password,
        }),
      ),
    );
  }

  Future<Map<String, dynamic>> getUserById(String id) async {
    return _tryRemoteThenLocal(
      (url) async => _client.get(
        Uri.parse('${url.getUserById}/$id'),
        headers: await _headers,
      ),
    );
  }

  Future<Map<String, dynamic>> getUserPointsBalance(String mallId) async {
    return _tryRemoteThenLocal(
      (url) async => _client.get(
        Uri.parse(
          url.getUserPointsBalance,
        ).replace(queryParameters: {'mallId': mallId}),
        headers: await _headers,
      ),
    );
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
    return _tryRemoteThenLocal(
      (url) async => _client.get(
        Uri.parse(url.getShops).replace(queryParameters: queryParams),
        headers: {...await _headers, ApiUrl.mallIdHeader: mallId},
      ),
    );
  }

  Future<Map<String, dynamic>> getShopById(String mallId, String shopId) async {
    return _tryRemoteThenLocal(
      (url) async => _client.get(
        Uri.parse('${url.getShopById}/$shopId'),
        headers: {...await _headers, ApiUrl.mallIdHeader: mallId},
      ),
    );
  }

  // Categories endpoints
  Future<Map<String, dynamic>> getCategories(String mallId) async {
    return _tryRemoteThenLocal(
      (url) async => _client.get(
        Uri.parse(
          url.getCategories,
        ).replace(queryParameters: {'mallId': mallId}),
        headers: await _headers,
      ),
    );
  }

  // Offers endpoints
  Future<Map<String, dynamic>> getOffersByShopCategory(String mallId) async {
    return _tryRemoteThenLocal(
      (url) async => _client.get(
        Uri.parse(
          url.getOffersByShopCategory,
        ).replace(queryParameters: {'mallId': mallId}),
        headers: await _headers,
      ),
    );
  }

  Future<Map<String, dynamic>> getOffersByShop(
    String mallId,
    String shopId,
  ) async {
    return _tryRemoteThenLocal(
      (url) async => _client.get(
        Uri.parse('${url.getOffersByShop}/$mallId/$shopId'),
        headers: await _headers,
      ),
    );
  }

  Future<Map<String, dynamic>> getOfferById(String offerId) async {
    return _tryRemoteThenLocal(
      (url) async => _client.get(
        Uri.parse('${url.getOfferById}/$offerId'),
        headers: await _headers,
      ),
    );
  }

  Future<Map<String, dynamic>> generateOfferRedemptionQr(String offerId) async {
    return _tryRemoteThenLocal(
      (url) async => _client.post(
        Uri.parse('${url.generateOfferRedemptionQr}/$offerId/redeem/qr'),
        headers: await _headers,
      ),
    );
  }

  Future<Map<String, dynamic>> confirmOfferRedemption(String qrId) async {
    return _tryRemoteThenLocal(
      (url) async => _client.post(
        Uri.parse(url.confirmOfferRedemption),
        headers: await _headers,
        body: jsonEncode({'qrId': qrId}),
      ),
    );
  }

  // Stamps endpoints
  Future<Map<String, dynamic>> getStamps(String mallId, String shopId) async {
    return _tryRemoteThenLocal(
      (url) async => _client.get(
        Uri.parse(
          url.getStamps,
        ).replace(queryParameters: {'mallId': mallId, 'shopId': shopId}),
        headers: await _headers,
      ),
    );
  }

  Future<Map<String, dynamic>> getCompletedStamps() async {
    return _tryRemoteThenLocal(
      (url) async => _client.get(
        Uri.parse(url.getCompletedStamps),
        headers: await _headers,
      ),
    );
  }

  Future<Map<String, dynamic>> generateRedemptionQr(String stampId) async {
    return _tryRemoteThenLocal(
      (url) async => _client.post(
        Uri.parse('${url.getStamps}/$stampId/redemption-qr'),
        headers: await _headers,
      ),
    );
  }

  Future<Map<String, dynamic>> confirmRedemptionQr(String qrId) async {
    return _tryRemoteThenLocal(
      (url) async => _client.post(
        Uri.parse(url.confirmRedemptionQr),
        headers: await _headers,
        body: jsonEncode({'qrId': qrId}),
      ),
    );
  }

  Future<Map<String, dynamic>> getActiveShopStamps() async {
    return _tryRemoteThenLocal(
      (url) async => _client.get(
        Uri.parse(url.getActiveShopStamps),
        headers: await _headers,
      ),
    );
  }

  // User Stamp Cards endpoints
  Future<Map<String, dynamic>> getUserStampCards() async {
    return _tryRemoteThenLocal(
      (url) async => _client.get(
        Uri.parse(url.getUserStampCards),
        headers: await _headers,
      ),
    );
  }

  // Shop Admins endpoints
  Future<Map<String, dynamic>> shopAdminLogin(
    String email,
    String password,
  ) async {
    return _tryRemoteThenLocal(
      (url) async => _client.post(
        Uri.parse(url.shopAdminLogin),
        headers: await _headers,
        body: jsonEncode({'email': email, 'password': password}),
      ),
    );
  }

  Future<Map<String, dynamic>> shopAdminRefresh(String refreshToken) async {
    return _tryRemoteThenLocal(
      (url) async => _client.post(
        Uri.parse(url.shopAdminRefresh),
        headers: await _headers,
        body: jsonEncode({'refreshToken': refreshToken}),
      ),
    );
  }

  Future<Map<String, dynamic>> shopAdminConfirmPointsRedemptionQr(
    String qrId,
  ) async {
    return _tryRemoteThenLocal(
      (url) async => _client.post(
        Uri.parse(url.shopAdminConfirmPointsRedemptionQr),
        headers: await _headers,
        body: jsonEncode({'qrId': qrId}),
      ),
    );
  }

  // Users - new endpoints
  Future<Map<String, dynamic>> getLoginUserDetails() async {
    return _tryRemoteThenLocal(
      (url) async => _client.get(
        Uri.parse(url.getLoginUserDetails),
        headers: await _headers,
      ),
    );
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
    return _tryRemoteThenLocal(
      (url) async => _client.put(
        Uri.parse(url.updateMyProfile),
        headers: await _headers,
        body: jsonEncode(body),
      ),
    );
  }

  Future<Map<String, dynamic>> generatePointsRedemptionQr(
    int pointsToRedeem,
  ) async {
    return _tryRemoteThenLocal(
      (url) async => _client.post(
        Uri.parse(url.generatePointsRedemptionQr),
        headers: await _headers,
        body: jsonEncode({'pointsToRedeem': pointsToRedeem}),
      ),
    );
  }

  Future<Map<String, dynamic>> generateCollectQr(
    String stampId,
    int stampsCount,
  ) async {
    return _tryRemoteThenLocal(
      (url) async => _client.post(
        Uri.parse(
          '${url.getStamps}/$stampId/collection-qr',
        ).replace(queryParameters: {'stampsCount': stampsCount.toString()}),
        headers: await _headers,
      ),
    );
  }

  Future<Map<String, dynamic>> scanCollectQr(String qrId) async {
    return _tryRemoteThenLocal(
      (url) async => _client.post(
        Uri.parse(url.scanCollectQr),
        headers: await _headers,
        body: jsonEncode({'qrId': qrId}),
      ),
    );
  }

  // Receipts endpoints
  Future<Map<String, dynamic>> processReceiptOcr(
    String mallId,
    String fileName,
    List<int> fileBytes,
  ) async {
    return _tryMultipartRemoteThenLocal((url) async {
      final request = http.MultipartRequest('POST', Uri.parse(url.receiptsOcr));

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

      return _client.send(request);
    });
  }

  Future<Map<String, dynamic>> uploadProfileImage(
    String fileName,
    List<int> fileBytes,
  ) async {
    return _tryMultipartRemoteThenLocal((url) async {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse(url.uploadProfileImage),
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

      return _client.send(request);
    });
  }

  Future<Map<String, dynamic>> addPoints(int amount) async {
    return _tryRemoteThenLocal(
      (url) async => _client.post(
        Uri.parse(url.addPoints),
        headers: await _headers,
        body: jsonEncode({'amount': amount}),
      ),
    );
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
