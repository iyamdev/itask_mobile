import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String kToken = 'token';
const String kIsLogin = 'isLogin';
const String kUser = 'user';

@injectable
class PreferencesService {
  final SharedPreferences preferences;

  PreferencesService(@Named('preferences') this.preferences);

  bool contains(String key) => preferences.containsKey(key);

  Future<bool> remove(String key) async => await preferences.remove(key);

  Future<bool> setString(String key, String value) async =>
      await preferences.setString(key, value);

  String? getString(String key, [String? defaultValue]) =>
      preferences.getString(key) ?? defaultValue;

  Future<bool> setInt(String key, int value) async =>
      await preferences.setInt(key, value);

  int? getInt(String key, [int? defaultValue]) =>
      preferences.getInt(key) ?? defaultValue;

  Future<bool> setDouble(String key, double value) async =>
      await preferences.setDouble(key, value);

  double? getDouble(String key, [double? defaultValue]) =>
      preferences.getDouble(key) ?? defaultValue;

  Future<bool> setBool(String key, bool value) async =>
      await preferences.setBool(key, value);

  bool? getBool(String key, [bool? defaultValue]) =>
      preferences.getBool(key) ?? defaultValue;

  String? get token => contains(kToken) ? getString(kToken, '')! : null;

  logout() async => await preferences.clear();
}
