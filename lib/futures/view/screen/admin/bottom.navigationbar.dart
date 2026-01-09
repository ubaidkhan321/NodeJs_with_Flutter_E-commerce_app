import 'package:ecommerce_app_withbackends/constant/global.Variable.dart';
import 'package:ecommerce_app_withbackends/futures/view/screen/admin/post.screen.dart';
import 'package:ecommerce_app_withbackends/view_model/controller/admin/bottomnavigation/admin.bottom.navigation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NavigationBarScreenForAdmin extends StatelessWidget {
  const NavigationBarScreenForAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    var navbarScreen = [
      const PostScreen(),
      Container(color: Colors.black),
      Container(color: Colors.deepOrange),
    ];

    var bottomnavbar = const [
      BottomNavigationBarItem(icon: Icon(Icons.home), label: "Dashboard"),
      BottomNavigationBarItem(icon: Icon(Icons.analytics), label: "Analytic"),
      BottomNavigationBarItem(
          icon: Icon(Icons.shopping_cart_outlined), label: "cart"),
    ];

    return Scaffold(
      bottomNavigationBar: Consumer<BottonNavigationBarForAdmin>(
          builder: (context, provider, child) {
        return BottomNavigationBar(
          items: bottomnavbar,
          onTap: provider.changeNavValue,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: GloblsVariable.accent,
          unselectedItemColor: GloblsVariable.buttonColor,
          currentIndex: provider.navindex,
        );
      }),
      body: Consumer<BottonNavigationBarForAdmin>(
          builder: (context, provider, child) {
        return navbarScreen[provider.navindex];
      }),
    );
  }
}
