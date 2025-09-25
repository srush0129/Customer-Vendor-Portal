import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Utils/AppColors.dart';

class MyBehavior extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }
}

class CustomMainContainer extends StatelessWidget {
  Widget childWidget;

  CustomMainContainer({super.key, required this.childWidget});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          color: AppColors.appPrimary,
        ),
        ScrollConfiguration(
          behavior: MyBehavior(),
          child: Container(
              decoration: BoxDecoration(
                color: AppColors.appBackground,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20.r),
                    topRight: Radius.circular(20.r)),
              ),
              padding: EdgeInsets.only(top: 20.r, left: 20.r, right: 20.r),
              child: childWidget),
        )
      ],
    );
  }
}
