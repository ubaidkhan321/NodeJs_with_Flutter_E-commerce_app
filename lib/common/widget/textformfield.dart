import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String hinttext;
  final Widget? icon;
  final int? maxline;
  final bool obscureText;
  final FormFieldValidator? validator;
  const CustomTextFormField(
      {super.key,
      required this.controller,
      required this.hinttext,
      this.icon,
      this.validator,
      this.maxline = 1,
      this.obscureText = false});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: maxline,
      cursorColor: Colors.grey,
      obscureText: obscureText,
      controller: controller,
      decoration: InputDecoration(
        hintText: hinttext,
        border: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.black)),
        enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.black)),
        suffixIcon: icon,
      ),
      validator: validator,
    );
  }
}
