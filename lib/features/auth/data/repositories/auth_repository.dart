import 'package:dio/dio.dart';
import 'package:speak_sync_app/core/config/api_config.dart';
import 'package:speak_sync_app/core/network/dio_client.dart';
import 'package:speak_sync_app/core/storage/secure_storage_service.dart';
import 'package:speak_sync_app/features/auth/data/models/user_model.dart';

/// Auth repository for API calls
class AuthRepository {
  final DioClient _dioClient;
  final SecureStorageService _storage;

  AuthRepository(this._dioClient, this._storage);

  /// Register new user
  Future<AuthResponse> register(RegisterRequest request) async {
    try {
      final response = await _dioClient.dio.post(
        ApiConfig.registerEndpoint,
        data: request.toJson(),
      );

      // Backend returns {success: true, data: {user, tokens: {accessToken, refreshToken}}}
      final responseData = response.data['data'] ?? response.data;
      final tokens = responseData['tokens'] ?? responseData;
      
      final authResponse = AuthResponse.fromJson({
        'message': response.data['message'] ?? 'Registration successful',
        'user': responseData['user'],
        'access_token': tokens['accessToken'],
        'refresh_token': tokens['refreshToken'],
      });
      
      // Save tokens and user data
      await _saveAuthData(authResponse);
      
      return authResponse;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Login user
  Future<AuthResponse> login(LoginRequest request) async {
    try {
      final response = await _dioClient.dio.post(
        ApiConfig.loginEndpoint,
        data: request.toJson(),
      );

      // Backend returns {success: true, data: {user, tokens: {accessToken, refreshToken}}}
      final responseData = response.data['data'] ?? response.data;
      final tokens = responseData['tokens'] ?? responseData;
      
      final authResponse = AuthResponse.fromJson({
        'message': response.data['message'] ?? 'Login successful',
        'user': responseData['user'],
        'access_token': tokens['accessToken'],
        'refresh_token': tokens['refreshToken'],
      });
      
      // Save tokens and user data
      await _saveAuthData(authResponse);
      
      return authResponse;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Get current user profile
  Future<UserModel> getProfile() async {
    try {
      final response = await _dioClient.dio.get(
        ApiConfig.meEndpoint,
      );

      // Backend returns {success: true, data: {user: {...}}}
      final user = response.data['data']?['user'] ?? response.data['user'];
      return UserModel.fromJson(user);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Logout user
  Future<void> logout() async {
    try {
      await _dioClient.dio.post(
        ApiConfig.logoutEndpoint,
      );
    } catch (e) {
      // Continue with local logout even if API call fails
    } finally {
      await _storage.clearAll();
    }
  }

  /// Refresh access token
  Future<String> refreshToken() async {
    try {
      final refreshToken = await _storage.getRefreshToken();
      
      if (refreshToken == null) {
        throw Exception('No refresh token found');
      }

      final response = await _dioClient.dio.post(
        ApiConfig.refreshTokenEndpoint,
        data: {'refreshToken': refreshToken}, // Backend expects 'refreshToken'
      );

      // Backend returns {success: true, data: {tokens: {accessToken, refreshToken}}}
      final tokens = response.data['data']['tokens'];
      final newAccessToken = tokens['accessToken'] as String;
      final newRefreshToken = tokens['refreshToken'] as String;
      
      // Save both new tokens
      await _storage.saveAccessToken(newAccessToken);
      await _storage.saveRefreshToken(newRefreshToken);
      
      return newAccessToken;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Check if user is logged in
  Future<bool> isLoggedIn() async {
    return await _storage.isLoggedIn();
  }

  /// Update user profile
  Future<void> updateProfile({
    required String userId,
    String? name,
    String? email,
    String? profilePicture,
  }) async {
    try {
      // Only include fields that are actually being updated (not null)
      final Map<String, dynamic> data = {};
      if (name != null && name.isNotEmpty) data['name'] = name;
      if (email != null && email.isNotEmpty) data['email'] = email;
      if (profilePicture != null) data['profilePicture'] = profilePicture;

      // Ensure at least one field is being updated
      if (data.isEmpty) {
        throw Exception('No fields to update');
      }

      await _dioClient.dio.put(
        '/api/auth/profile',
        data: data,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Save auth data to storage
  Future<void> _saveAuthData(AuthResponse authResponse) async {
    print('💾 Saving auth data: accessToken=${authResponse.accessToken.substring(0, 20)}..., refreshToken=${authResponse.refreshToken.substring(0, 20)}...');
    await Future.wait([
      _storage.saveAccessToken(authResponse.accessToken),
      _storage.saveRefreshToken(authResponse.refreshToken),
      _storage.saveUserId(authResponse.user.id),
      _storage.saveUserEmail(authResponse.user.email),
      _storage.saveUserName(authResponse.user.name),
    ]);
    print('✅ Auth data saved successfully');
  }

  /// Handle Dio errors
  String _handleError(DioException error) {
    if (error.response?.data != null && error.response!.data is Map) {
      final data = error.response!.data as Map<String, dynamic>;
      return data['message'] ?? data['error'] ?? 'An error occurred';
    }
    return error.error?.toString() ?? 'An unexpected error occurred';
  }
}
