import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../Utils/AppColors.dart';

class Pill extends StatelessWidget {
  const Pill(
      {super.key,
        required this.text,
        this.fontSize,
        this.backgroundColor,
        this.borderColor,
        this.textColor});

  final String text;
  final double? fontSize;
  final Color? textColor;
  final Color? borderColor;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.symmetric(vertical: 5, horizontal:10),
        // alignment: Alignment.center,
        decoration: BoxDecoration(
            color: backgroundColor ?? AppColors.appLightGray,
            borderRadius: BorderRadius.circular(20.r)),
        child: Text(text,
            style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: textColor ?? AppColors.appGray)));
  }
}
