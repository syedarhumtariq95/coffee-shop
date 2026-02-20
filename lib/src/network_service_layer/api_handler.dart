import 'dart:developer' as developer;
import 'package:dio/dio.dart';

import '../configs/dependency_injection/dependency_injection.dart';
import '../configs/router/screen_navigation_service.dart';

enum RequestType { get, post, delete, patch, put }

enum HttpContentType {
  applicationJson(key: 'application/json'),
  multipartFormData(key: 'multipart/form-data');

  final String key;

  const HttpContentType({required this.key});
}

class APIService {
  final String baseUrl;
  final Dio _dio;

  // Store token in memory (can be persisted with SharedPreferences/SecureStorage)
  static String? _accessToken = "";

  //DI.i<AuthenticationBloc>().token?.accessToken ?? "";

  APIService({required this.baseUrl})
    : _dio = Dio(BaseOptions(baseUrl: baseUrl)) {
    _dio.interceptors.add(
      SessionInterceptor(
        dio: _dio,
        getAccessToken: () async {
          return _accessToken ?? "";
        },
        refreshToken: () async {
          // await AuthenticationRepository().refreshTokenRequest();
          return _accessToken ?? "";
        },
        onLogout: () {
          clearAccessToken();
          // DI.i<AuthenticationBloc>().user = null;
          // DI.i<AuthenticationBloc>().token = null;
          // AuthenticationRepository().clear();
          ScreenNavigationService.logoutNavigation();
          developer.log("Session expired. Logging out user.");
        },
      ),
    );
  }

  /// Save access token after login
  static void setAccessToken(String token) {
    _accessToken = token;
  }

  /// Clear token (logout)
  static void clearAccessToken() {
    _accessToken = null;
  }

  Future<APIResponseGeneric> apiCall({
    required String urlExt,
    bool useBaseUrl = true,
    required RequestType type,
    Map<String, dynamic>? queryParameters,
    HttpContentType contentType = HttpContentType.applicationJson,
    dynamic body,
    bool requiresAuth = true,
    void Function(int, int)? onReceiveProgress,
    void Function(int, int)? onSendProgress,
  }) async {
    try {
      final header = _getHeader(
        contentType: contentType,
        urlExt: urlExt,
        requiresAuth: requiresAuth,
      );
      final String fullUrl = useBaseUrl ? baseUrl + urlExt : urlExt;
      developer.log('$urlExt [${type.name}]');

      Response response;
      switch (type) {
        case RequestType.get:
          response = await _dio.get(
            fullUrl,
            queryParameters: queryParameters,
            options: Options(headers: header),
          );
          break;
        case RequestType.post:
          response = await _dio.post(
            fullUrl,
            data: body,
            queryParameters: queryParameters,
            options: Options(headers: header),
            onReceiveProgress: onReceiveProgress,
            onSendProgress: onSendProgress,
          );
          break;
        case RequestType.delete:
          response = await _dio.delete(
            fullUrl,
            queryParameters: queryParameters,
            options: Options(headers: header),
          );
          break;
        case RequestType.patch:
          response = await _dio.patch(
            fullUrl,
            data: body,
            queryParameters: queryParameters,
            options: Options(headers: header),
          );
          break;
        case RequestType.put:
          response = await _dio.put(
            fullUrl,
            data: body,
            queryParameters: queryParameters,
            options: Options(headers: header),
          );
          break;
      }

      return _responseHandler(response, urlExt);
    } on DioException catch (e) {
      final res = e.response;
      String message = res?.data['message'] ?? e.message ?? "Unknown error";
      if (res?.data['errors'] != null && res?.data['errors'] != '') {
        message += res!.data['errors'].toString();
      }

      return APIResponseGeneric(
        fullData: e.response,
        message: message,
        success: false,
        statusCode: res?.statusCode ?? -1,
        data: res?.data,
      );
    } catch (e) {
      return APIResponseGeneric(
        message: e.toString(),
        success: false,
        statusCode: -1,
      );
    }
  }

  APIResponseGeneric _responseHandler(Response response, String urlExt) {
    if (response.statusCode == 401) {
      // Interceptor should already handle this
      developer.log("401 Unauthorized detected for $urlExt");
    }

    final data = response.data;

    if (data != null) {
      return APIResponseGeneric(
        fullData: data,
        data: data['data'],
        message: data['message'] ?? '',
        statusCode: response.statusCode ?? 0,
        success: true,
      );
    } else {
      return APIResponseGeneric(
        fullData: data,
        message: data?['message'] ?? 'Unknown error',
        success: false,
        statusCode: response.statusCode ?? 0,
      );
    }
  }

  Map<String, String> _getHeader({
    HttpContentType contentType = HttpContentType.applicationJson,
    required String urlExt,
    bool requiresAuth = true,
    dynamic body,
  }) {
    final header = {'accept': '*/*'};

    // If body is FormData, let Dio set proper Content-Type with boundary
    if (body is FormData) {
      // skip adding Content-Type, Dio will add automatically
    } else {
      header['Content-Type'] = contentType.key;
    }

    if (requiresAuth) {
      header['Authorization'] = 'Bearer ${_accessToken ?? ""}';
    }

    return header;
  }
}

class APIResponseGeneric {
  final dynamic data;
  final dynamic fullData;
  final bool success;
  final String message;
  final int statusCode;

  const APIResponseGeneric({
    this.data,
    this.fullData,
    this.success = false,
    required this.message,
    required this.statusCode,
  });
}

class SessionInterceptor extends Interceptor {
  final Dio dio;
  final Future<String?> Function() getAccessToken;
  final Future<String?> Function()? refreshToken;
  final void Function()? onLogout;

  SessionInterceptor({
    required this.dio,
    required this.getAccessToken,
    this.refreshToken,
    this.onLogout,
  });

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await getAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401 && refreshToken != null) {
      try {
        final newToken = await refreshToken!();
        if (newToken != null) {
          final retryRequest = await dio.request(
            err.requestOptions.path,
            options: Options(
              method: err.requestOptions.method,
              headers: {
                ...err.requestOptions.headers,
                'Authorization': 'Bearer $newToken',
              },
            ),
            data: err.requestOptions.data,
            queryParameters: err.requestOptions.queryParameters,
          );
          return handler.resolve(retryRequest);
        } else {
          onLogout?.call();
        }
      } catch (_) {
        onLogout?.call();
      }
    }
    super.onError(err, handler);
  }
}
