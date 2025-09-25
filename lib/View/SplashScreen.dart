import 'dart:async';

import 'package:cv_portal/Utils/AppImages.dart';
import 'package:cv_portal/View/LoginScreen.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

import 'MainScreen.dart';
import '../Utils/StorageKey.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}): super(key:key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  GetStorage box = GetStorage();

  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () => navigateToHomeScreen()
    );
  }

  navigateToHomeScreen() async {
    if(box.read(StorageKey.uidicode) == null)
    {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation1, animation2) => const LoginScreen(),
          transitionsBuilder: (context, animation1, animation2, child) {
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;
            final tween = Tween(begin: begin, end: end);
            final offsetAnimation = animation1.drive(tween);

            return SlideTransition(
              position: offsetAnimation,
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds:700),
        ),
      );
    }
    else {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation1, animation2) => MainScreen(selectedIndex: 0),
          transitionsBuilder: (context, animation1, animation2, child) {
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;
            final tween = Tween(begin: begin, end: end);
            final offsetAnimation = animation1.drive(tween);

            return SlideTransition(
              position: offsetAnimation,
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds:700),
        ),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Set background color to white
      body: Center(
        child: Image.asset(
              AppImages.SplashBg, // Replace 'your_image.png' with your actual image file path
              width: 200, // Adjust width as needed
              height: 200, // Adjust height as needed
            )
      ),
    );

  }
}
