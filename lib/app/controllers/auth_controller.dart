import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ecommerce/features/shared/data/models/user_model.dart';

class AuthController extends GetxController {
  static const String _tokenKey = 'auth_token';
  static const String _userDataKey = 'user_data';

  String _token = '';
  UserModel? _userData;

  String get token => _token;
  UserModel? get userData => _userData;
  bool get isLoggedIn => _token.isNotEmpty;

  Future<void> saveUserData(String token, UserModel user) async {
    _token = token;
    _userData = user;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
    await prefs.setString(_userDataKey, user.toJson().toString());

    update();
  }

  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString(_tokenKey) ?? '';
    // TODO: Parse user data from string when UserModel is fully implemented
    update();
  }

  Future<void> clearUserData() async {
    _token = '';
    _userData = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_userDataKey);

    update();
  }
}
