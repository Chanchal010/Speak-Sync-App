import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:speak_sync_app/core/config/api_config.dart';
import 'package:speak_sync_app/core/storage/secure_storage_service.dart';

/// HTTP client service with interceptors
class DioClient {
  late final Dio _dio;
  final SecureStorageService _storage;
  final Logger _logger = Logger();

  DioClient(this._storage) {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConfig.baseUrl,
        connectTimeout: ApiConfig.connectTimeout,
        receiveTimeout: ApiConfig.receiveTimeout,
        sendTimeout: ApiConfig.sendTimeout,
        headers: ApiConfig.defaultHeaders,
      ),
    );

    // Add interceptors
    _dio.interceptors.add(_authInterceptor());
    _dio.interceptors.add(_loggingInterceptor());
    _dio.interceptors.add(_errorInterceptor());
  }

  Dio get dio => _dio;

  /// Auth interceptor - Add JWT token to requests
  Interceptor _authInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) async {
        // Skip adding auth header for authentication endpoints (they don't need tokens)
        final authEndpoints = ['/auth/login', '/auth/register', '/auth/refresh'];
        final isAuthEndpoint = authEndpoints.any((endpoint) => options.path.contains(endpoint));
        
        if (!isAuthEndpoint) {
          // Get token from storage
          final token = await _storage.getAccessToken();
          
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
        }
        
        return handler.next(options);
      },
      onError: (error, handler) async {
        // Handle 401 Unauthorized - refresh token
        if (error.response?.statusCode == 401) {
          // Skip refresh logic if this IS the refresh endpoint (prevent infinite loop)
          if (error.requestOptions.path.contains('/auth/refresh')) {
            await _storage.clearAll();
            return handler.next(error);
          }
          
          final refreshToken = await _storage.getRefreshToken();
          
          if (refreshToken != null && refreshToken.isNotEmpty) {
            try {
              // Try to refresh token with correct format
              final response = await _dio.post(
                ApiConfig.refreshTokenEndpoint,
                data: {'refreshToken': refreshToken}, // Backend expects 'refreshToken' not 'refresh_token'
              );
              
              // Backend returns {success: true, data: {tokens: {accessToken, refreshToken}}}
              if (response.statusCode == 200) {
                final tokens = response.data['data']['tokens'];
                final newAccessToken = tokens['accessToken'];
                final newRefreshToken = tokens['refreshToken'];
                
                // Save new tokens
                await _storage.saveAccessToken(newAccessToken);
                await _storage.saveRefreshToken(newRefreshToken);
                
                // Retry original request with new token
                final opts = error.requestOptions;
                opts.headers['Authorization'] = 'Bearer $newAccessToken';
                
                final retryResponse = await _dio.fetch(opts);
                return handler.resolve(retryResponse);
              }
            } catch (e) {
              // Refresh failed (refresh token expired or invalid)
              // Clear all storage and force re-login
              print('🚨 DioClient: Token refresh failed, clearing storage: $e');
              await _storage.clearAll();
              _logger.e('Token refresh failed: $e');
              return handler.reject(error);
            }
          } else {
            // No refresh token available, clear storage
            print('🚨 DioClient: No refresh token available, clearing storage');
            await _storage.clearAll();
          }
        }
        
        return handler.next(error);
      },
    );
  }

  /// Logging interceptor - Log requests and responses
  Interceptor _loggingInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        _logger.d('''
📤 REQUEST[${options.method}] => ${options.uri}
Headers: ${options.headers}
Data: ${options.data}
        ''');
        return handler.next(options);
      },
      onResponse: (response, handler) {
        _logger.i('''
📥 RESPONSE[${response.statusCode}] => ${response.requestOptions.uri}
Data: ${response.data}
        ''');
        return handler.next(response);
      },
      onError: (error, handler) {
        _logger.e('''
❌ ERROR[${error.response?.statusCode}] => ${error.requestOptions.uri}
Message: ${error.message}
Data: ${error.response?.data}
        ''');
        return handler.next(error);
      },
    );
  }

  /// Error interceptor - Handle common errors
  Interceptor _errorInterceptor() {
    return InterceptorsWrapper(
      onError: (error, handler) {
        String errorMessage;

        if (error.type == DioExceptionType.connectionTimeout ||
            error.type == DioExceptionType.sendTimeout ||
            error.type == DioExceptionType.receiveTimeout) {
          errorMessage = 'Connection timeout. Please check your internet connection.';
        } else if (error.type == DioExceptionType.badResponse) {
          switch (error.response?.statusCode) {
            case 400:
              errorMessage = error.response?.data['message'] ?? 'Bad request';
              break;
            case 401:
              errorMessage = 'Unauthorized. Please login again.';
              break;
            case 403:
              errorMessage = 'Access forbidden';
              break;
            case 404:
              errorMessage = 'Resource not found';
              break;
            case 500:
              errorMessage = 'Internal server error';
              break;
            default:
              errorMessage = error.response?.data['message'] ?? 'Something went wrong';
          }
        } else if (error.type == DioExceptionType.unknown) {
          errorMessage = 'No internet connection';
        } else {
          errorMessage = 'Unexpected error occurred';
        }

        // Create user-friendly error
        final userFriendlyError = DioException(
          requestOptions: error.requestOptions,
          error: errorMessage,
          response: error.response,
          type: error.type,
        );

        return handler.next(userFriendlyError);
      },
    );
  }
}
