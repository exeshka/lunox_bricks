import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../interseptors/auth_interseptor.dart';

@LazySingleton(as: AuthTokenStorage)
class SharedPreferencesAuthTokenStorage implements AuthTokenStorage {
  const SharedPreferencesAuthTokenStorage(this._prefs);

  static const _accessTokenKey = 'auth_access_token';
  static const _refreshTokenKey = 'auth_refresh_token';

  final SharedPreferences _prefs;

  @override
  Future<String?> get accessToken async => _prefs.getString(_accessTokenKey);

  @override
  Future<String?> get refreshToken async => _prefs.getString(_refreshTokenKey);

  @override
  Future<void> saveTokens(AuthTokens tokens) async {
    await _saveToken(_accessTokenKey, tokens.accessToken);
    await _saveToken(_refreshTokenKey, tokens.refreshToken);
  }

  @override
  Future<void> clear() async {
    await _prefs.remove(_accessTokenKey);
    await _prefs.remove(_refreshTokenKey);
  }

  Future<void> _saveToken(String key, String? token) async {
    if (token == null || token.isEmpty) {
      await _prefs.remove(key);
      return;
    }

    await _prefs.setString(key, token);
  }
}
