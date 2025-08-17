import 'dart:convert'
    show base64, base64Url, json, jsonDecode, jsonEncode, utf8;
import 'package:hospital_app/features/auth/model/user.dart';
import 'package:hospital_app/utils/msg.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefs {
  static late SharedPreferences _preferences;

  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  static Future<void> setString(String key, String value) async {
    await _preferences.setString(key, value);
  }

  static Future<void> setInt(String key, int value) async {
    await _preferences.setInt(key, value);
  }

  static Future<void> setBool(String key, bool value) async {
    await _preferences.setBool(key, value);
  }

  static String? getString(String key) {
    return _preferences.getString(key);
  }

  static int? getInt(String key) {
    return _preferences.getInt(key);
  }

  static bool? getBool(String key) {
    return _preferences.getBool(key);
  }

  static Future<void> setMap(String key, Map<String, dynamic> map) async {
    String jsonString = jsonEncode(map);
    await _preferences.setString(key, jsonString);
  }

  static Map<String, dynamic>? getMap(String key) {
    String? jsonString = _preferences.getString(key);
    if (jsonString != null) {
      return jsonDecode(jsonString);
    }
    return null;
  }

  static Future<void> remove(String key) async {
    await _preferences.remove(key);
  }

  static User getUserFromToken(String token) {
    final parts = token.split('.');
    if (parts.length != 3) {
      throw Exception(Msg.invalidToken);
    }

    final payloadBase64 = base64.normalize(parts[1]);
    final payloadString = utf8.decode(base64Url.decode(payloadBase64));
    final payload = json.decode(payloadString);

    final String username = payload['sub'];
    final List<String> roles = List<String>.from(payload['role']);

    return User(id: username, userName: username, roles: roles);
  }
}
