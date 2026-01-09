import 'package:ecommerce_app_withbackends/common/widget/bg.container.dart';
import 'package:ecommerce_app_withbackends/common/widget/bg.logo.dart';
import 'package:ecommerce_app_withbackends/common/widget/custom.button.dart';
import 'package:ecommerce_app_withbackends/common/widget/textformfield.dart';
import 'package:ecommerce_app_withbackends/constant/global.Variable.dart';
import 'package:ecommerce_app_withbackends/constant/list.dart';
import 'package:ecommerce_app_withbackends/futures/view/screen/auth/auth.signup.dart';
import 'package:ecommerce_app_withbackends/view_model/controller/auth_controller/auth.controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  @override
  void dispose() {
    final controller = context.read<SignUpController>();
    controller.signinpassword.text = '';
    controller.signinemail.text = '';
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return bgWidget(
      bgchild: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: kIsWeb ? null : Colors.transparent,
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                bgLogo(
                  height: MediaQuery.of(context).size.width * 0.2,
                  width: MediaQuery.of(context).size.width * 0.2,
                ),
                const SizedBox(
                  height: 10.0,
                ),
                const Text(
                  "Login to Store",
                  style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: GloblsVariable.white),
                ),
                Container(
                  width: MediaQuery.of(context).size.width - 70,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Consumer<SignUpController>(
                        builder:
                            (BuildContext context, controller, Widget? child) {
                          return Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(15),
                              ),
                              color: GloblsVariable.white,
                            ),
                            child: Form(
                              key: controller.signinformkey,
                              child: Column(
                                children: [
                                  CustomTextFormField(
                                    hinttext: " Enter Email",
                                    controller: controller.signinemail,
                                    icon: const Icon(Icons.email),
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return "Email is required";
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 10),
                                  CustomTextFormField(
                                    obscureText: controller.showpassword,
                                    hinttext: " Enter password",
                                    controller: controller.signinpassword,
                                    icon: IconButton(
                                      icon: Icon(
                                        controller.showpassword
                                            ? Icons.visibility_off
                                            : Icons.visibility,
                                      ),
                                      onPressed:
                                          controller.togglePasswordVisible,
                                    ),
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return "Password is required";
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 10),
                                  CustomButton(
                                    buttonColor: GloblsVariable.accent,
                                    isLoading: controller.isloading,
                                    onTap: () {
                                      if (controller.signinformkey.currentState!
                                          .validate()) {
                                        controller.sigin(
                                          context: context,
                                          email: controller.signinemail.text,
                                          password:
                                              controller.signinpassword.text,
                                        );
                                      }
                                    },
                                    buttonText: "Sign In",
                                    sizeWidth: double.infinity,
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const Text("Don't have an account?"),
                          TextButton(
                            onPressed: () {
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(20),
                                  ),
                                ),
                                builder: (context) => Padding(
                                  padding: EdgeInsets.only(
                                    bottom: MediaQuery.of(context)
                                        .viewInsets
                                        .bottom,
                                  ),
                                  child: const SignUpBottomSheet(),
                                ),
                              );
                            },
                            child: const Text(
                              "SignUp",
                              style: TextStyle(color: Colors.blue),
                            ),
                          ),
                        ],
                      ),
                      const Text(
                        "LoginWith",
                        style: TextStyle(
                            color: GloblsVariable.blackColor,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(
                        height: 5.0,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                            ListClass.socialList.length,
                            (index) => Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: CircleAvatar(
                                      backgroundColor:
                                          Colors.grey.withOpacity(0.2),
                                      radius: 25,
                                      child: Image.asset(
                                        ListClass.socialList[index],
                                        width: 30,
                                      )),
                                )),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
