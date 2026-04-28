import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:speak_sync_app/core/config/api_config.dart';

/// Secure storage service for JWT tokens and sensitive data
class SecureStorageService {
  final FlutterSecureStorage _storage;

  SecureStorageService(this._storage);

  // Save tokens
  Future<void> saveAccessToken(String token) async {
    await _storage.write(key: ApiConfig.accessTokenKey, value: token);
  }

  Future<void> saveRefreshToken(String token) async {
    await _storage.write(key: ApiConfig.refreshTokenKey, value: token);
  }

  // Get tokens
  Future<String?> getAccessToken() async {
    return await _storage.read(key: ApiConfig.accessTokenKey);
  }

  Future<String?> getRefreshToken() async {
    return await _storage.read(key: ApiConfig.refreshTokenKey);
  }

  // Save user data
  Future<void> saveUserId(String userId) async {
    await _storage.write(key: ApiConfig.userIdKey, value: userId);
  }

  Future<void> saveUserEmail(String email) async {
    await _storage.write(key: ApiConfig.userEmailKey, value: email);
  }

  Future<void> saveUserName(String name) async {
    await _storage.write(key: ApiConfig.userNameKey, value: name);
  }

  // Get user data
  Future<String?> getUserId() async {
    return await _storage.read(key: ApiConfig.userIdKey);
  }

  Future<String?> getUserEmail() async {
    return await _storage.read(key: ApiConfig.userEmailKey);
  }

  Future<String?> getUserName() async {
    return await _storage.read(key: ApiConfig.userNameKey);
  }

  // Check if user is logged in
  Future<bool> isLoggedIn() async {
    final token = await getAccessToken();
    print('🔑 SecureStorage: getAccessToken returned: ${token != null ? "${token.substring(0, 20)}..." : "null"}');
    return token != null && token.isNotEmpty;
  }

  // Clear all auth data (logout)
  Future<void> clearAll() async {
    await _storage.delete(key: ApiConfig.accessTokenKey);
    await _storage.delete(key: ApiConfig.refreshTokenKey);
    await _storage.delete(key: ApiConfig.userIdKey);
    await _storage.delete(key: ApiConfig.userEmailKey);
    await _storage.delete(key: ApiConfig.userNameKey);
  }

  // Clear everything
  Future<void> deleteAll() async {
    await _storage.deleteAll();
  }
}
