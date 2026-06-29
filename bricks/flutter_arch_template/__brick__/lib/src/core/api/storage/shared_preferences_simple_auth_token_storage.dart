import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../interseptors/simple_auth_interseptor.dart';

@LazySingleton(as: SimpleAuthTokenStorage)
class SharedPreferencesSimpleAuthTokenStorage
    implements SimpleAuthTokenStorage {
  const SharedPreferencesSimpleAuthTokenStorage(this._prefs);

  static const _tokenKey = 'auth_token';

  final SharedPreferences _prefs;

  @override
  Future<String?> get token async => _prefs.getString(_tokenKey);

  @override
  Future<void> saveToken(String? token) async {
    if (token == null || token.isEmpty) {
      await _prefs.remove(_tokenKey);
      return;
    }

    await _prefs.setString(_tokenKey, token);
  }

  @override
  Future<void> clear() async {
    await _prefs.remove(_tokenKey);
  }
}
