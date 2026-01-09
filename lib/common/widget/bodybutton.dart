import 'package:ecommerce_app_withbackends/constant/global.Variable.dart';
import 'package:flutter/material.dart';

Widget bodybutton({
  double? width,
  double? height,
  required String icon,
  String? title,
  VoidCallback? onpress,
  Color? color,
}) {
  return GestureDetector(
    onTap: onpress,
    child: Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color ?? GloblsVariable.accent.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(icon, width: 26),
          const SizedBox(height: 10.0),
          Text(
            title ?? "",
            style: const TextStyle(color: GloblsVariable.blackColor),
          ),
        ],
      ),
    ),
  );
}
