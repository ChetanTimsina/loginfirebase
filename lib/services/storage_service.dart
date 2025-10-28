import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageService {
  static const _emailKey = 'user_email';
  static const _rememberKey = 'remember_me';
  static const _securePasswordKey = 'user_password';

  final _secure = const FlutterSecureStorage();

  Future<void> saveEmail(String email) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_emailKey, email);
  }

  Future<String?> getEmail() async {
    final p = await SharedPreferences.getInstance();
    return p.getString(_emailKey);
  }

  Future<void> setRemember(bool v) async {
    final p = await SharedPreferences.getInstance();
    await p.setBool(_rememberKey, v);
  }

  Future<bool> getRemember() async {
    final p = await SharedPreferences.getInstance();
    return p.getBool(_rememberKey) ?? false;
  }

  Future<void> savePasswordSecure(String pwd) async {
    await _secure.write(key: _securePasswordKey, value: pwd);
  }

  Future<String?> readPasswordSecure() async {
    return _secure.read(key: _securePasswordKey);
  }

  Future<void> clearAll() async {
    final p = await SharedPreferences.getInstance();
    await p.remove(_emailKey);
    await p.remove(_rememberKey);
    await _secure.deleteAll();
  }
}
