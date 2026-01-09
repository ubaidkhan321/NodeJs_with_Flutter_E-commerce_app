import 'package:ecommerce_app_withbackends/constant/global.Variable.dart';
import 'package:ecommerce_app_withbackends/futures/view/splash/splash.dart';
import 'package:ecommerce_app_withbackends/routes/routes.dart';
import 'package:ecommerce_app_withbackends/view_model/controller/admin/add_product/add.product.controller.dart';
import 'package:ecommerce_app_withbackends/view_model/controller/admin/bottomnavigation/admin.bottom.navigation.dart';
import 'package:ecommerce_app_withbackends/view_model/controller/admin/get_product/get.product.admin.controller.dart';
import 'package:ecommerce_app_withbackends/view_model/controller/auth_controller/auth.controller.dart';
import 'package:ecommerce_app_withbackends/view_model/controller/bottomNavigation/bottom.navigation.controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:responsive_framework/responsive_framework.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    if (kDebugMode) {
      print(dotenv.env['BASE_URL']);
      print(dotenv.env['SECRET_KEY']);
    }

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SignUpController()),
        ChangeNotifierProvider(create: (_) => BottonNavigationBar()),
        ChangeNotifierProvider(create: (_) => BottonNavigationBarForAdmin()),
        ChangeNotifierProvider(create: (_) => AddproductController()),
        ChangeNotifierProvider(create: (_) => GetProductForAdmin()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Amazon Clone',
        theme: ThemeData(
          colorScheme: const ColorScheme.light(
            primary: GloblsVariable.accent,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: GloblsVariable.accent,
            elevation: 0,
            titleTextStyle: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
            iconTheme: IconThemeData(color: GloblsVariable.blackColor),
          ),
          useMaterial3: true,
        ),
        home: const SplashScreen(),
        onGenerateRoute: genrateRoute,
        builder: (context, widget) => ResponsiveWrapper.builder(
          ClampingScrollWrapper.builder(context, widget!),
          breakpoints: const [
            ResponsiveBreakpoint.resize(480, name: MOBILE),
            ResponsiveBreakpoint.autoScale(800, name: TABLET),
            ResponsiveBreakpoint.resize(1000, name: DESKTOP),
            ResponsiveBreakpoint.resize(1920, name: 'DESKTOP_HD'),
          ],
        ),
      ),
    );
  }
}
