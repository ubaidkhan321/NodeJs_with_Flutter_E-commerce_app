import 'package:ecommerce_app_withbackends/constant/assets.dart';
import 'package:ecommerce_app_withbackends/constant/global.Variable.dart';
import 'package:flutter/material.dart';

Widget bgLogo({double? width, double? height}) {
  return Container(
      padding: const EdgeInsets.all(8),
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: GloblsVariable.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Image.asset(Assets.logo));
}
