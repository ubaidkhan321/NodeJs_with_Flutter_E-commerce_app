import 'package:ecommerce_app_withbackends/common/widget/custom.button.dart';
import 'package:ecommerce_app_withbackends/common/widget/textformfield.dart';
import 'package:ecommerce_app_withbackends/constant/global.Variable.dart';
import 'package:ecommerce_app_withbackends/view_model/controller/auth_controller/auth.controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignUpBottomSheet extends StatefulWidget {
  const SignUpBottomSheet({super.key});

  @override
  State<SignUpBottomSheet> createState() => _SignUpBottomSheetState();
}

class _SignUpBottomSheetState extends State<SignUpBottomSheet> {
  late SignUpController controller;

  @override
  void initState() {
    super.initState();
    controller = context.read<SignUpController>();
  }

  @override
  void dispose() {
    controller.namecontroller.clear();
    controller.emailcontroller.clear();
    controller.passwordcontroller.clear();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: GloblsVariable.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Form(
          key: controller.signupformkey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "Create Account",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              CustomTextFormField(
                hinttext: "Enter your name",
                controller: controller.namecontroller,
                icon: const Icon(Icons.person),
              ),
              const SizedBox(height: 12),
              CustomTextFormField(
                hinttext: "Enter your email",
                controller: controller.emailcontroller,
                icon: const Icon(Icons.email),
              ),
              const SizedBox(height: 12),
              Selector<SignUpController, bool>(
                selector: (_, ctrl) => ctrl.showpassword,
                builder: (_, showPassword, __) {
                  return CustomTextFormField(
                    obscureText: showPassword,
                    icon: IconButton(
                      icon: Icon(
                        showPassword ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: controller.togglePasswordVisible,
                    ),
                    hinttext: "Enter your password",
                    controller: controller.passwordcontroller,
                  );
                },
              ),
              const SizedBox(height: 20),
              CustomButton(
                buttonColor: GloblsVariable.accent,
                isLoading: controller.isloading,
                onTap: () {
                  if (controller.signupformkey.currentState!.validate()) {
                    controller.signUp(
                      context,
                      controller.passwordcontroller.text,
                      controller.emailcontroller.text,
                      controller.namecontroller.text,
                    );
                  }
                },
                buttonText: 'SignUp',
                sizeWidth: double.infinity,
              ),
              const SizedBox(
                height: 10.0,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
