import 'package:cv_portal/Controller/LocalStrings.dart';
import 'package:cv_portal/View/SplashScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'common/navigator_key.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      minTextAdapt: true,
      splitScreenMode: true,
      designSize: const Size(360, 690),
      child: GetMaterialApp(
        translations: LocalString(),
        locale: const Locale('en', 'US'), // Set default locale
        fallbackLocale: const Locale('en', 'US'), // Fallback locale if translation for the current locale is not available
        debugShowCheckedModeBanner: false,
        navigatorKey: navigatorKey,
        home: SplashScreen(),
      ),
    );
  }
}

