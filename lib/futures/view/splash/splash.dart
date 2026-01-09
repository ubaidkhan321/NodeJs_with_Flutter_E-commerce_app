import 'dart:async';
import 'package:ecommerce_app_withbackends/constant/assets.dart';
import 'package:ecommerce_app_withbackends/routes/routes.name.dart';
import 'package:ecommerce_app_withbackends/view_model/controller/session/session.controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  Timer? _timer;

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.3, curve: Curves.easeIn),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.5, curve: Curves.easeOutBack),
      ),
    );

    _controller.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkLoginStatusAndNavigate();
    });
  }

  Future<void> _checkLoginStatusAndNavigate() async {
    final session = SessionController.instance;
    await session.loadSession();

    if (kDebugMode) {
      print('Splash Screen login_id: ${session.currentUser?.sId}');
    }

    _timer = Timer(const Duration(seconds: 5), () {
      if (session.currentUser?.sId != null &&
          !session.isAccessTokenExpired &&
          session.currentUser?.type == "user") {
        Navigator.pushReplacementNamed(context, RoutesName.bottomNavigationBar);
      } else if (session.currentUser?.sId != null &&
          !session.isAccessTokenExpired &&
          session.currentUser?.type == "admin") {
        Navigator.pushReplacementNamed(
            context, RoutesName.bottomNavigationBarForAdmin);
      } else {
        Navigator.pushReplacementNamed(context, RoutesName.authRoute);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Padding(
                padding: const EdgeInsets.all(13.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      Assets.logo,
                      height: MediaQuery.of(context).size.height * 0.3,
                    ),
                  ],
                )),
          ),
        ),
      ),
    );
  }
}
