// ignore_for_file: must_be_immutable

import 'package:ecommerce_app_withbackends/constant/assets.dart';
import 'package:ecommerce_app_withbackends/constant/global.Variable.dart';
import 'package:ecommerce_app_withbackends/routes/routes.name.dart';
import 'package:ecommerce_app_withbackends/view_model/controller/session/session.controller.dart';
import 'package:flutter/material.dart';

class DrawerNavigate extends StatelessWidget {
  const DrawerNavigate({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
        backgroundColor: Colors.white,
        child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
          Container(
            height: 200,
            decoration: const BoxDecoration(
                color: GloblsVariable.accent,
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30.0),
                    bottomRight: Radius.circular(30.0))),
            child: Padding(
              padding: const EdgeInsets.only(left: 5.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    margin: const EdgeInsets.all(5.0),
                    width: 80,
                    height: 80,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      image: DecorationImage(
                          image: AssetImage(Assets.logo), fit: BoxFit.contain),
                    ),
                  ),
                  const SizedBox(
                    width: 5.0,
                  ),
                  const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: SizedBox(
                          width: 180,
                          child: Text(
                            "ubaid khan",
                            textAlign: TextAlign.start,
                            maxLines: 2,
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 180.0,
                        child: Text(
                          "Kobaidkhan321@gmail.com",
                          maxLines: 2,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 13.0,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          Container(
            margin: const EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: GloblsVariable.accent,
                width: 1, //
              ),
            ),
            child: InkWell(
              onTap: () {},
              child: const ListTile(
                leading: Icon(
                  Icons.home,
                  color: GloblsVariable.accent,
                ),
                title: Center(
                    child: Text(
                  'Dashboard',
                )),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: GloblsVariable.accent,
                width: 1, //
              ),
            ),
            child: InkWell(
              onTap: () {
                final session = SessionController.instance;
                session.clearSession();
                Navigator.pushNamed(context, RoutesName.authRoute);
              },
              child: const ListTile(
                leading: Icon(
                  Icons.logout,
                  color: GloblsVariable.accent,
                ),
                title: Center(
                    child: Text(
                  'Logout',
                )),
              ),
            ),
          ),
        ]));
  }
}
