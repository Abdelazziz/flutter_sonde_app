import 'package:dio/dio.dart';
import 'package:hospital_app/core/app_navigator.dart';
import 'package:hospital_app/features/auth/model/login_response.dart';
import 'package:hospital_app/features/auth/model/refresh_token_request.dart';
import 'package:hospital_app/utils/app_config.dart';
import 'package:hospital_app/utils/msg.dart';
import 'package:hospital_app/utils/shared_pref.dart';
import 'package:hospital_app/utils/string_extention.dart';
import 'package:synchronized/synchronized.dart';

class HttpService {
  factory HttpService() => _instance;

  static final HttpService _instance = HttpService._internal();

  late final Dio _dio;

  String? _accessToken;
  String? _refreshToken;

  final _refreshLock = Lock();

  HttpService._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.apiBaseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _accessToken = SharedPrefs.getString(Msg.tokenKey);

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (!_accessToken.isNullOrEmpty && !_isAuthEndpoint(options.path)) {
            options.headers['Authorization'] = 'Bearer $_accessToken';
          }
          return handler.next(options);
        },
        onError: (DioException error, handler) async {
          // Check if token expired
          if ((error.response?.statusCode == 401 ||
                  error.response?.statusCode == 403) &&
              !_isAuthEndpoint(error.requestOptions.path)) {
            final isRefreshed = await _refreshAccessToken();

            if (isRefreshed) {
              // Retry the failed request with new token
              final options = error.requestOptions;
              options.headers['Authorization'] = 'Bearer $_accessToken';

              try {
                final clonedResponse = await _dio.fetch(options);
                return handler.resolve(clonedResponse);
              } catch (e) {
                return handler.reject(e as DioException);
              }
            }
          }

          return handler.next(error);
        },
      ),
    );
  }

  void clearTokens() {
    _accessToken = null;
    _refreshToken = null;
  }

  bool _isAuthEndpoint(String path) {
    final cleanPath = path.startsWith('/') ? path.substring(1) : path;
    return cleanPath.startsWith('api/auth');
  }

  Future<bool> _refreshAccessToken() async {
    return _refreshLock.synchronized(() async {
      final token = SharedPrefs.getString(Msg.tokenKey);
      if (token != null && token != _accessToken) {
        _accessToken = token;
        return true;
      }

      _refreshToken = SharedPrefs.getString(Msg.refreshTokenKey);
      if (_refreshToken.isNullOrEmpty) return false;

      try {
        final refreshTokenRequest =
            RefreshTokenRequest(refreshToken: _refreshToken!);
        final response = await Dio().post(
          '${AppConfig.apiBaseUrl}/auth/refresh',
          data: refreshTokenRequest.toJson(),
          options: Options(headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          }),
        );

        if (response.statusCode == 200 &&
            response.data is Map<String, dynamic>) {
          final loginResponse = LoginResponse.fromJson(response.data);
          _resetTokens(loginResponse);
          return true;
        }
      } on DioException catch (e) {
        if (e.response?.statusCode == 401) {
          // Token refresh failed — force logout
          AppNavigator.logoutExpiredRefreshTokenUser();
        }
        return false;
      } catch (e) {
        throw Exception(e);
      }

      return false;
    });
  }

  void _resetTokens(LoginResponse loginResponse) {
    SharedPrefs.setString(Msg.tokenKey, loginResponse.token);
    SharedPrefs.setString(Msg.refreshTokenKey, loginResponse.refreshToken);

    _accessToken = loginResponse.token;
    _refreshToken = loginResponse.refreshToken;

    _dio.options.headers['Authorization'] = 'Bearer $_accessToken';
  }

  // GET
  Future<T> get<T>({
    required String endpoint,
    required T Function(Map<String, dynamic>) fromJson,
    Map<String, String>? headers,
  }) async {
    try {
      final response =
          await _dio.get(endpoint, options: Options(headers: headers));
      return _handleResponse(response, fromJson);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET List
  Future<List<T>> getList<T>({
    required String endpoint,
    Map<String, dynamic>? body,
    required T Function(Map<String, dynamic>) fromJson,
    Map<String, String>? headers,
  }) async {
    try {
      final response = await _dio.get(
        endpoint,
        data: body,
        options: Options(headers: headers),
      );
      return _handleListResponse(response, fromJson);
    } on DioException catch (e) {
      if (e.response?.statusCode == 204) {
        return [];
      }

      throw _handleError(e);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST
  Future<T> post<T>({
    required String endpoint,
    required Map<String, dynamic> body,
    required T Function(Map<String, dynamic>) fromJson,
    Map<String, String>? headers,
  }) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: body,
        options: Options(headers: headers),
      );
      return _handleResponse(response, fromJson);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<T>> postList<T>({
    required String endpoint,
    required Map<String, dynamic> body,
    required T Function(Map<String, dynamic>) fromJson,
    Map<String, String>? headers,
  }) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: body,
        options: Options(headers: headers),
      );
      return _handleListResponse(response, fromJson);
    } on DioException catch (e) {
      throw _handleError(e);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST
  Future<T> put<T>({
    required String endpoint,
    required Map<String, dynamic> data,
    required T Function(Map<String, dynamic>) fromJson,
    Map<String, String>? headers,
  }) async {
    try {
      final response = await _dio.put(
        endpoint,
        data: data,
        options: Options(headers: headers),
      );
      return _handleResponse(response, fromJson);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Response handling
  T _handleResponse<T>(
    Response response,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    if (response.statusCode != null &&
        response.statusCode! >= 200 &&
        response.statusCode! < 300) {
      if (response.data is Map<String, dynamic>) {
        return fromJson(response.data);
      } else {
        throw Exception(Msg.expectJsonObject);
      }
    } else {
      throw Exception(
          'HTTP error ${response.statusCode}: ${response.statusMessage}');
    }
  }

  List<T> _handleListResponse<T>(
    Response response,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    if (response.statusCode == 204) {
      return [];
    }
    if (response.statusCode != null &&
        response.statusCode! >= 200 &&
        response.statusCode! < 300) {
      if (response.data is List) {
        return (response.data as List).map((item) => fromJson(item)).toList();
      } else {
        throw Exception(Msg.expectJsonObject);
      }
    } else {
      throw Exception(
          'HTTP error ${response.statusCode}: ${response.statusMessage}');
    }
  }

  Exception _handleError(dynamic error) {
    if (error is DioException) {
      return Exception('Dio error: ${error.message}');
    } else {
      return Exception('Unexpected error: $error');
    }
  }
}
