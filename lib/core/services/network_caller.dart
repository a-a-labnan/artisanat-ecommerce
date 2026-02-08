import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';
import 'package:ecommerce/core/models/network_response.dart';
import 'package:ecommerce/app/controllers/auth_controller.dart';
import 'package:get/get.dart' as getx;

class NetworkCaller {
  static final Logger _logger = Logger();

  // Initialize HTTP client with SSL certificate override for development
  static void init() {
    HttpOverrides.global = _DevHttpOverrides();
  }

  static Future<NetworkResponse> getRequest({
    required String url,
    Map<String, String>? headers,
  }) async {
    try {
      _logger.i('GET Request: $url');

      final response = await http.get(
        Uri.parse(url),
        headers: _getHeaders(headers),
      );

      _logger.i('Response Status: ${response.statusCode}');
      _logger.d('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        return NetworkResponse(
          isSuccess: true,
          statusCode: response.statusCode,
          responseData: responseData,
        );
      } else if (response.statusCode == 401) {
        _redirectToLogin();
        return NetworkResponse(
          isSuccess: false,
          statusCode: response.statusCode,
          errorMessage: 'Unauthorized. Please login again.',
        );
      } else {
        return NetworkResponse(
          isSuccess: false,
          statusCode: response.statusCode,
          errorMessage: 'Request failed',
        );
      }
    } catch (e) {
      _logger.e('GET Request Error: $e');
      return NetworkResponse(
        isSuccess: false,
        statusCode: -1,
        errorMessage: e.toString(),
      );
    }
  }

  static Future<NetworkResponse> postRequest({
    required String url,
    Map<String, dynamic>? body,
    Map<String, String>? headers,
  }) async {
    try {
      _logger.i('POST Request: $url');
      _logger.d('Request Body: $body');

      final response = await http.post(
        Uri.parse(url),
        headers: _getHeaders(headers),
        body: jsonEncode(body),
      );

      _logger.i('Response Status: ${response.statusCode}');
      _logger.d('Response Body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        return NetworkResponse(
          isSuccess: true,
          statusCode: response.statusCode,
          responseData: responseData,
        );
      } else if (response.statusCode == 401) {
        _redirectToLogin();
        return NetworkResponse(
          isSuccess: false,
          statusCode: response.statusCode,
          errorMessage: 'Unauthorized. Please login again.',
        );
      } else {
        final responseData = jsonDecode(response.body);
        return NetworkResponse(
          isSuccess: false,
          statusCode: response.statusCode,
          responseData: responseData,
          errorMessage: responseData['message'] ?? 'Request failed',
        );
      }
    } catch (e) {
      _logger.e('POST Request Error: $e');
      return NetworkResponse(
        isSuccess: false,
        statusCode: -1,
        errorMessage: e.toString(),
      );
    }
  }

  static Future<NetworkResponse> patchRequest({
    required String url,
    Map<String, dynamic>? body,
    Map<String, String>? headers,
  }) async {
    try {
      _logger.i('PATCH Request: $url');
      _logger.d('Request Body: $body');

      final response = await http.patch(
        Uri.parse(url),
        headers: _getHeaders(headers),
        body: jsonEncode(body),
      );

      _logger.i('Response Status: ${response.statusCode}');
      _logger.d('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        return NetworkResponse(
          isSuccess: true,
          statusCode: response.statusCode,
          responseData: responseData,
        );
      } else if (response.statusCode == 401) {
        _redirectToLogin();
        return NetworkResponse(
          isSuccess: false,
          statusCode: response.statusCode,
          errorMessage: 'Unauthorized. Please login again.',
        );
      } else {
        return NetworkResponse(
          isSuccess: false,
          statusCode: response.statusCode,
          errorMessage: 'Request failed',
        );
      }
    } catch (e) {
      _logger.e('PATCH Request Error: $e');
      return NetworkResponse(
        isSuccess: false,
        statusCode: -1,
        errorMessage: e.toString(),
      );
    }
  }

  static Future<NetworkResponse> deleteRequest({
    required String url,
    Map<String, String>? headers,
  }) async {
    try {
      _logger.i('DELETE Request: $url');

      final response = await http.delete(
        Uri.parse(url),
        headers: _getHeaders(headers),
      );

      _logger.i('Response Status: ${response.statusCode}');
      _logger.d('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        return NetworkResponse(
          isSuccess: true,
          statusCode: response.statusCode,
          responseData: responseData,
        );
      } else if (response.statusCode == 401) {
        _redirectToLogin();
        return NetworkResponse(
          isSuccess: false,
          statusCode: response.statusCode,
          errorMessage: 'Unauthorized. Please login again.',
        );
      } else {
        return NetworkResponse(
          isSuccess: false,
          statusCode: response.statusCode,
          errorMessage: 'Request failed',
        );
      }
    } catch (e) {
      _logger.e('DELETE Request Error: $e');
      return NetworkResponse(
        isSuccess: false,
        statusCode: -1,
        errorMessage: e.toString(),
      );
    }
  }

  static Map<String, String> _getHeaders(Map<String, String>? headers) {
    Map<String, String> defaultHeaders = {'Content-Type': 'application/json'};

    // Add authorization token if available
    final authController = getx.Get.find<AuthController>();
    if (authController.token.isNotEmpty) {
      defaultHeaders['token'] = authController.token;
    }

    if (headers != null) {
      defaultHeaders.addAll(headers);
    }

    return defaultHeaders;
  }

  static void _redirectToLogin() {
    final authController = getx.Get.find<AuthController>();
    authController.clearUserData();
    getx.Get.offAllNamed('/sign-in');
  }
}

// SSL Certificate override for development
// WARNING: Only use this in development! Remove in production.
class _DevHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) {
        // Accept all certificates in development
        return true;
      };
  }
}
