import 'package:ecommerce_app_withbackends/constant/global.dart';
import 'package:ecommerce_app_withbackends/data/network/base_api.services.dart';
import 'package:ecommerce_app_withbackends/data/network/network_api.services.dart';
import 'package:ecommerce_app_withbackends/model/Login.model.dart';
import 'package:flutter/foundation.dart';

class LoginRepository {
  static String loginurl = Globals.SIGNIN;
  static BaseApiServices apiServices = NetworkApiServices();

  Future<LoginModel> loginRepo(
      {required String email, required String password}) async {
    try {
      final response = await apiServices
          .postApi(loginurl, {'email': email, 'password': password});
      return LoginModel.fromJson(response);
    } catch (e) {
      if (kDebugMode) {
        print(e.toString());
      }
      rethrow;
    }
  }
}
