/*
import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import 'package:website_builder/core/common/constants/config.dart';
import '../../widgets/widgets.dart';
import '../model/model.dart';

/// HTTP service
class HttpService {
  static final HttpService _instance = HttpService._privateConstructor();

  /// Public instance
  static HttpService get instance => _instance;

  HttpService._privateConstructor();

  Future<bool> _isConnected() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    return !connectivityResult.contains(ConnectivityResult.none);
  }

  /// No internet connection
  final HttpResult _noInternetConnection = const HttpResult(
    code: 503,
    message: 'No internet connection',
  );

  /// On token error
  void _onTokenError() {
    Widgets.showToast('Session expired, please login again');
  }

  /// Get request with cache support
  Future<HttpResult> getRequest(String url, {Map<String, String>? headers, bool useCache = false}) async {
    if (!await _isConnected()) {
      return _getCachedResponse(url) ?? _noInternetConnection;
    }

    if (useCache) {
      final cachedResponse = _getCachedResponse(url);
      if (cachedResponse != null) {
        return cachedResponse;
      }
    }

    final response = await http.get(Uri.parse(url), headers: headers);

    if (response.statusCode == 200) {
      _saveResponseToCache(url, response.body);
    }
    if (response.statusCode == 401 || response.statusCode == 403) {
      _onTokenError();
    }

    return _handleResponse(response);
  }

  /// POST request
  Future<HttpResult> postRequest(String url, {Map<String, String>? headers, dynamic body, bool useCache = false}) async {
    if (useCache) {
      final cachedResponse = _getCachedResponse(url);
      if (cachedResponse != null) {
        return cachedResponse;
      }
    }

    final response = await http.post(Uri.parse(url), headers: headers, body: body);

    if (response.statusCode == 200 && useCache) {
      _saveResponseToCache(url, response.body);
    }

    return _handleResponse(response);
  }

  /// Save response to Hive cache
  void _saveResponseToCache(String url, String responseBody) {
    final cacheData = {
      'response': responseBody,
      'timestamp': DateTime.now().toIso8601String(),
    };

    final box = Hive.box('cacheBox');
    box.put(url, json.encode(cacheData));
  }

  /// Get cached response from Hive
  HttpResult? _getCachedResponse(String url) {
    final box = Hive.box('cacheBox');
    String? cacheData = box.get(url);

    if (cacheData != null) {
      final cachedMap = json.decode(cacheData);
      final cacheTime = DateTime.parse(cachedMap['timestamp']);

      if (DateTime.now().difference(cacheTime) < Config.cacheDuration) {
        print('Returning cached response');
        return HttpResult(
          code: 200,
          message: 'OK',
          responseString: cachedMap['response'],
        );
      } else {
        box.delete(url); // Cache expired, remove it
      }
    }
    return null;
  }

  /// Handles HTTP response
  HttpResult _handleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        return _getResult(response);
      case 400:
        return HttpResult(code: 400, message: 'Bad Request', responseString: response.body);
      case 401:
        return HttpResult(code: 401, message: 'Unauthorized', responseString: response.body);
      case 403:
        return HttpResult(code: 403, message: 'Forbidden', responseString: response.body);
      case 404:
        return HttpResult(code: 404, message: 'Not Found', responseString: response.body);
      case 500:
        return HttpResult(code: 500, message: 'Internal Server Error', responseString: response.body);
      default:
        return HttpResult(
          code: response.statusCode,
          message: response.reasonPhrase ?? 'Unknown error',
          responseString: response.body,
        );
    }
  }

  /// Create HttpResult instance from response
  static HttpResult _getResult(http.Response response) {
    return HttpResult.create(
      code: response.statusCode,
      message: response.reasonPhrase,
      responseString: response.body,
    );
  }
}*/
