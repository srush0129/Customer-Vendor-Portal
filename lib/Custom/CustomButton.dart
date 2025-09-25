import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Utils/AppColors.dart';
import '../Utils/constants.dart';

class CustomButton extends StatelessWidget {
  CustomButton(
      {super.key,
        required this.text,
        required this.onTap,
        this.fontSize,
        this.backgroundColor,
        this.borderColor,
        this.fontWeight,
        this.textColor});

  final String text;
  Function()? onTap;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? textColor;
  final Color? borderColor;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: MediaQuery.of(context).size.width,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.w),
        decoration: BoxDecoration(
            color: backgroundColor ?? AppColors.appPrimary,
            borderRadius: BorderRadius.circular(8.r),
            border:
            Border.all(color: borderColor ?? AppColors.appPrimary)),
        child: Text(
          text,
          style: TextStyle(
              color: textColor ?? AppColors.appWhite,
              letterSpacing: 1.0,
              fontSize: fontSize ?? 14.sp,
              fontWeight: fontWeight ?? FontWeight.w700,
              fontFamily: AppConstants.fontFamily),
        ),
      ),
    );
  }
}
