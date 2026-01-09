import 'package:ecommerce_app_withbackends/model/Login.model.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SessionController {
  SessionController._internal();
  static final SessionController _instance = SessionController._internal();
  static SessionController get instance => _instance;

  LoginModel loginModel = LoginModel();

  //  Future<void> updateAccessToken(String newToken) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setString('accessToken', newToken);

  //   if (loginModel.data?.user != null) {
  //     loginModel.data!.user!.accessToken = newToken;
  //   }
  // }

  Future<void> setSession(User user) async {
    loginModel.data ??= Data();
    loginModel.data!.user = user;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('_id', user.sId ?? "");
    await prefs.setString('name', user.name ?? "");
    await prefs.setString('email', user.email ?? "");
    await prefs.setString('address', user.address ?? "");
    await prefs.setString('type', user.type ?? "");
    await prefs.setString('accessToken', user.accessToken ?? "");
    await prefs.setString('refreshToken', user.refreshToken ?? "");
  }

  Future<void> loadSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final sId = prefs.getString('_id');

      if (sId != null && sId.isNotEmpty) {
        final user = User(
          sId: sId,
          name: prefs.getString('name'),
          email: prefs.getString('email'),
          address: prefs.getString('address'),
          type: prefs.getString('type'),
          accessToken: prefs.getString('accessToken'),
          refreshToken: prefs.getString('refreshToken'),
        );
        if (user.sId == null &&
            user.accessToken == null &&
            user.refreshToken == null) {
          await clearSession();
        }

        loginModel.data ??= Data();
        loginModel.data!.user = user;
      }
    } catch (e) {
      await clearSession();
    }
  }

  Future<void> clearSession() async {
    loginModel = LoginModel();
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  bool get isAccessTokenExpired {
    if (token == null || token!.isEmpty) return true;
    try {
      return JwtDecoder.isExpired(token!);
    } catch (_) {
      return true;
    }
  }

  User? get currentUser => loginModel.data?.user;
  String? get userId => currentUser?.sId;
  String? get token => currentUser?.accessToken;
  String? get refreshToken => currentUser?.refreshToken;
  String? get email => currentUser?.email;
}
