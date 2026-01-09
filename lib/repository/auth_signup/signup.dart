import 'package:ecommerce_app_withbackends/constant/global.dart';
import 'package:ecommerce_app_withbackends/data/network/base_api.services.dart';
import 'package:ecommerce_app_withbackends/data/network/network_api.services.dart';
import 'package:ecommerce_app_withbackends/model/signup.model.dart';
import 'package:flutter/foundation.dart';

class SignUpRepository {
  static BaseApiServices apiServices = NetworkApiServices();
  static String signup = Globals.SIGNUP;
  Future<SignUpUser> userRegister(
      {required String password,
      required String email,
      required String name}) async {
    try {
      final response = await apiServices.postApi(
          signup, {'password': password, 'email': email, 'name': name});

      return SignUpUser.fromJson(response);
    } catch (e) {
      if (kDebugMode) {
        print(e.toString());
      }
      rethrow;
    }
  }
}
