import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:interacton_app/features/auth/binding/auth_binding/login_screen_binding.dart';
// import 'package:interacton_app/features/auth/views/selfie_verification_screen.dart';
import '../../../common/routes/route_names.dart';
import '../../../common/utils/CustomColors.dart';
import '../../../common/utils/dimens.dart';
import '../../../common/utils/string_path.dart';
import '../../../common/utils/string_resources.dart';
import 'login_screen.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      //checkSession();
      Get.toNamed(RouteNames.loginScreen);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Container(
          height: MediaQuery.of(context).size.height,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/splash.jpg',
                  fit: BoxFit.cover,
                ),
              ],
            ),
          ),
        ),
        // ),
      ),
    );
  }
}
