import 'package:ecommerce_app_withbackends/constant/global.Variable.dart';
import 'package:ecommerce_app_withbackends/futures/view/screen/category/categories.dart';
import 'package:ecommerce_app_withbackends/futures/view/screen/home/home.dart';
import 'package:ecommerce_app_withbackends/view_model/controller/bottomNavigation/bottom.navigation.controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NavigationBarScreen extends StatelessWidget {
  const NavigationBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var navbarScreen = [
      const HomeScreen(),
      const CategoriesScreen(),
      Container(color: Colors.deepOrange),
      Container(color: Colors.blue),
    ];

    var bottomnavbar = const [
      BottomNavigationBarItem(icon: Icon(Icons.home), label: "Dashboard"),
      BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: "Category"),
      BottomNavigationBarItem(
          icon: Icon(Icons.shopping_cart_outlined), label: "Orders"),
      BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
    ];

    return Scaffold(
      bottomNavigationBar:
          Consumer<BottonNavigationBar>(builder: (context, provider, child) {
        return BottomNavigationBar(
          items: bottomnavbar,
          onTap: provider.changeNavValue,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: GloblsVariable.accent,
          unselectedItemColor: GloblsVariable.buttonColor,
          currentIndex: provider.navindex,
        );
      }),
      body: Consumer<BottonNavigationBar>(builder: (context, provider, child) {
        return navbarScreen[provider.navindex];
      }),
    );
  }
}
