import 'package:ecommerce_app_withbackends/constant/assets.dart';
import 'package:flutter/material.dart';

Widget bgWidget({Widget? bgchild}) {
  return Container(
    decoration: const BoxDecoration(
        image: DecorationImage(
            image: AssetImage(Assets.background), fit: BoxFit.fill)),
    child: bgchild,
  );
}
