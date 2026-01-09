import 'package:ecommerce_app_withbackends/constant/global.Variable.dart';
import 'package:flutter/material.dart';

Widget bottombutton({String? title, String? bottomimges}) {
  return Container(
    width: 200,
    margin: const EdgeInsets.symmetric(horizontal: 6),
    padding: const EdgeInsets.all(5),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Row(
      children: [
        Image.asset(
          bottomimges ?? "",
          width: 60,
          fit: BoxFit.fill,
        ),
        const SizedBox(width: 5),
        Text(
          title ?? "",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: GloblsVariable.textfieldGrey,
          ),
        ),
      ],
    ),
  );
}
