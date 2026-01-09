import 'package:ecommerce_app_withbackends/futures/view/screen/admin/add.product.dart';
import 'package:ecommerce_app_withbackends/futures/view/screen/admin/bottom.navigationbar.dart';
import 'package:ecommerce_app_withbackends/futures/view/screen/auth/auth.screen.dart';
import 'package:ecommerce_app_withbackends/futures/view/screen/bottomNavigationBar/bottom.navigationbar.dart';
import 'package:ecommerce_app_withbackends/futures/view/screen/home/home.dart';
import 'package:ecommerce_app_withbackends/routes/routes.name.dart';
import 'package:flutter/material.dart';

Route<dynamic> genrateRoute(RouteSettings settings) {
  switch (settings.name) {
    case RoutesName.authRoute:
      return MaterialPageRoute(builder: (_) => const AuthScreen());
    case RoutesName.bottomNavigationBar:
      return MaterialPageRoute(builder: (_) => const NavigationBarScreen());
    case RoutesName.home:
      return MaterialPageRoute(builder: (_) => const HomeScreen());
    //admin Side
    case RoutesName.bottomNavigationBarForAdmin:
      return MaterialPageRoute(
          builder: (_) => const NavigationBarScreenForAdmin());
    case RoutesName.addproduct:
      return MaterialPageRoute(builder: (_) => const AddProduct());

    default:
      return MaterialPageRoute(
          builder: (_) => const Scaffold(
                body: Center(
                  child: Text("Screen Does not exits"),
                ),
              ));
  }
}
