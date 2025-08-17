import 'package:flutter/foundation.dart';
import 'package:hospital_app/features/auth/model/user.dart';
import 'package:hospital_app/features/auth/model/login_response.dart';
import 'package:hospital_app/utils/msg.dart';
import 'package:hospital_app/utils/shared_pref.dart';
import 'package:hospital_app/utils/string_extention.dart';

class UserStore extends ChangeNotifier {
  UserStore() {
    _init();
  }

  User? _user;

  User? get user => _user;

  bool _isAuthenticated = false;

  bool get isAuthenticated => _isAuthenticated;

  bool isSessionOut = false;

  void _init() {
    final token = SharedPrefs.getString(Msg.tokenKey);

    if (token.isNullOrEmpty) {
      _user = null;
      return;
    }

    try {
      _user = SharedPrefs.getUserFromToken(token!);
      _isAuthenticated = true;
      notifyListeners();
    } catch (e) {
      throw Exception('${Msg.parseTokenError} $e');
    }
  }

  void login(LoginResponse loginResponse) {
    try {
      final String token = loginResponse.token;
      final String refrshToken = loginResponse.refreshToken;

      _user = SharedPrefs.getUserFromToken(token);
      _isAuthenticated = true;
      isSessionOut = false;

      SharedPrefs.setString(Msg.tokenKey, token);
      SharedPrefs.setString(Msg.refreshTokenKey, refrshToken);

      notifyListeners();
    } catch (e) {
      throw Exception('${Msg.userTokenError} $e');
    }
  }

  void logout({bool isSessionOut = false}) {
    SharedPrefs.remove(Msg.tokenKey);
    SharedPrefs.remove(Msg.refreshTokenKey);

    _user = null;
    _isAuthenticated = false;
    isSessionOut = isSessionOut;

    notifyListeners();
  }
}
