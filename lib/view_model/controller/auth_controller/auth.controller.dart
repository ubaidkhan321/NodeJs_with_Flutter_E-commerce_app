// ignore_for_file: use_build_context_synchronously

import 'package:ecommerce_app_withbackends/constant/utils.dart';
import 'package:ecommerce_app_withbackends/model/Login.model.dart';
import 'package:ecommerce_app_withbackends/model/signup.model.dart';
import 'package:ecommerce_app_withbackends/repository/auth_signin/auth.signin.dart';
import 'package:ecommerce_app_withbackends/repository/auth_signup/signup.dart';
import 'package:ecommerce_app_withbackends/routes/routes.name.dart';
import 'package:ecommerce_app_withbackends/view_model/controller/session/session.controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class SignUpController extends ChangeNotifier {
  bool isloading = false;
  final signupRepo = SignUpRepository();
  final signinRepo = LoginRepository();
  bool _showPassword = true;
  bool get showpassword => _showPassword;
  final signupformkey = GlobalKey<FormState>();
  final signinformkey = GlobalKey<FormState>();
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();
  final TextEditingController namecontroller = TextEditingController();

  //remove
  final TextEditingController signinemail = TextEditingController();
  final TextEditingController signinpassword = TextEditingController();
  void togglePasswordVisible() {
    _showPassword = !_showPassword;
    notifyListeners();
  }

  void setLoading(bool value) {
    isloading = value;
    notifyListeners();
  }

  Future<SignUpUser> signUp(
      BuildContext context, String password, String email, String name) async {
    try {
      setLoading(true);
      SignUpUser result = await signupRepo.userRegister(
          password: password, email: email, name: name);

      if (result.statuscode == 200) {
        showToastMessage(result.message.toString());
        setLoading(false);
        if (context.mounted) {
          navigatToBack(context);
        }
      } else if (result.success == false) {
        showToastMessage(result.message ?? "Signup failed, try again!");
      }
      return result;
    } catch (e) {
      setLoading(false);
      if (kDebugMode) {
        print("masla ${e.toString()}");
      }
      rethrow;
    } finally {
      setLoading(false);
    }
  }

  void navigatToBack(context) {
    Navigator.pop(context);
  }

  Future<LoginModel> sigin(
      {BuildContext? context,
      required String email,
      required String password}) async {
    try {
      setLoading(true);
      LoginModel result =
          await signinRepo.loginRepo(email: email, password: password);
      final session = SessionController.instance;
      if (result.success == true) {
        final user = result.data!.user!;
        await session.setSession(user);
        if (kDebugMode) {
          print("UserId ${user.sId}");
          print("accessToken ${user.accessToken}");
        }
        navigateToNextScreen(context, user.type!);
        setLoading(false);

        showToastMessage("Login Successfully");
        signinemail.text = "";
        signinpassword.text = "";
      } else {
        setLoading(false);
        showToastMessage(result.message ?? "Something went wrong!");
      }
      return result;
    } catch (e) {
      setLoading(false);
      if (kDebugMode) {
        print("masla ${e.toString()}");
      }

      showToastMessage(e.toString());
      rethrow;
    } finally {
      setLoading(false);
    }
  }

  void navigateToNextScreen(context, String type) {
    if (type == "admin") {
      Navigator.pushNamed(context, RoutesName.bottomNavigationBarForAdmin);
    } else {
      Navigator.pushNamed(context, RoutesName.bottomNavigationBar);
    }
  }
}
