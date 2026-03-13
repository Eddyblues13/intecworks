import 'dart:io';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:intecworks/common/values/constant.dart';
import 'package:intecworks/global.dart';

/// Exception thrown when API returns a non-2xx status.
class ApiException implements Exception {
  final int statusCode;
  final String message;

  ApiException(this.statusCode, this.message);

  @override
  String toString() => message;
}

class HttpUtil {
  static final HttpUtil _instance = HttpUtil._internal();
  factory HttpUtil() => _instance;

  late Dio dio;

  HttpUtil._internal() {
    final options = BaseOptions(
      baseUrl: AppConstants.apiBaseUrl,
      connectTimeout: AppConstants.connectTimeout,
      receiveTimeout: AppConstants.receiveTimeout,
      contentType: 'application/json; charset=utf-8',
      responseType: ResponseType.json,
      headers: {'Accept': 'application/json'},
      validateStatus: (status) => true,
      followRedirects: false,
    );

    dio = Dio(options);

    // Dev-only: accept self-signed certs
    (dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate =
        (HttpClient client) {
          client.badCertificateCallback =
              (X509Certificate cert, String host, int port) => true;
          return client;
        };

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = Global.storageService.getUserToken();
          if (token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onResponse: (response, handler) => handler.next(response),
        onError: (DioException e, handler) async {
          if (e.response?.statusCode == 401) {
            final newToken = await _tryRefreshToken();
            if (newToken != null) {
              final opts = e.requestOptions;
              opts.headers['Authorization'] = 'Bearer $newToken';
              try {
                final retryResponse = await dio.request(
                  opts.path,
                  options: Options(method: opts.method, headers: opts.headers),
                  data: opts.data,
                  queryParameters: opts.queryParameters,
                );
                return handler.resolve(retryResponse);
              } catch (_) {}
            }
          }
          return handler.next(e);
        },
      ),
    );
  }

  // ── Token Refresh ──

  Future<String?> _tryRefreshToken() async {
    final refreshToken = Global.storageService.getRefreshToken();
    if (refreshToken.isEmpty) return null;
    try {
      final response =
          await Dio(
            BaseOptions(
              baseUrl: AppConstants.apiBaseUrl,
              connectTimeout: AppConstants.connectTimeout,
              receiveTimeout: AppConstants.receiveTimeout,
            ),
          ).post(
            'auth/refresh-token',
            options: Options(
              headers: {'Authorization': 'Bearer $refreshToken'},
            ),
          );
      if (response.statusCode == 200) {
        final newAccess = response.data['accessToken'] ?? '';
        await Global.storageService.setUserToken(newAccess);
        return newAccess;
      }
    } catch (_) {}
    return null;
  }

  // ── Response Handling ──

  dynamic _handleResponse(Response response) {
    final data = response.data is String
        ? (response.data.toString().isEmpty
              ? <String, dynamic>{}
              : (() {
                  try {
                    return jsonDecode(response.data);
                  } catch (_) {
                    return <String, dynamic>{};
                  }
                })())
        : response.data;

    final statusCode = response.statusCode ?? 500;

    // Throw on non-2xx so callers' catch blocks work
    if (statusCode < 200 || statusCode >= 300) {
      String msg;
      if (data is Map) {
        // Extract first validation error if present (Laravel format)
        if (data['errors'] is Map) {
          final errors = data['errors'] as Map;
          final firstErrors = errors.values.first;
          if (firstErrors is List && firstErrors.isNotEmpty) {
            msg = firstErrors.first.toString();
          } else {
            msg = (data['message'] ?? 'Request failed').toString();
          }
        } else {
          msg = (data['message'] ?? 'Request failed').toString();
        }
      } else if (statusCode == 401) {
        msg = 'Unauthenticated – please log in again';
      } else if (statusCode == 302) {
        msg = 'Server redirect – ensure Accept: application/json is set';
      } else {
        msg = 'Request failed (HTTP $statusCode)';
      }
      print(
        'HttpUtil: API error $statusCode → $msg '
        '(path: ${response.requestOptions.path})',
      );
      throw ApiException(statusCode, msg);
    }

    return data;
  }

  // ── HTTP Methods ──

  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
      );
      return _handleResponse(response);
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(500, _extractErrorMessage(e));
    }
  }

  Future<dynamic> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return _handleResponse(response);
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(500, _extractErrorMessage(e));
    }
  }

  Future<dynamic> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return _handleResponse(response);
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(500, _extractErrorMessage(e));
    }
  }

  Future<dynamic> patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await dio.patch(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return _handleResponse(response);
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(500, _extractErrorMessage(e));
    }
  }

  Future<dynamic> delete(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await dio.delete(
        path,
        queryParameters: queryParameters,
        options: options,
      );
      return _handleResponse(response);
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(500, _extractErrorMessage(e));
    }
  }

  String _extractErrorMessage(dynamic e) {
    if (e is DioException && e.response != null) {
      final data = e.response!.data;
      if (data is Map) return data['message']?.toString() ?? 'Request failed';
    }
    if (e is DioException) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        return 'Connection timed out. Please try again.';
      }
      if (e.type == DioExceptionType.connectionError) {
        return 'Unable to connect to server. Please check your connection.';
      }
    }
    return 'Network error. Please try again.';
  }
}
