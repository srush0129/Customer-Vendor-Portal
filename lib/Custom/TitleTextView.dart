import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Utils/constants.dart';

class TitleTextView extends StatelessWidget {

  TitleTextView(
      this.text,
      {super.key,
        this.color,
        this.fontSize,
        this.decoration,
        this.fontWeight,
      }
      );

  final String text;
  Color? color = Colors.black;
  double? fontSize;
  TextDecoration? decoration;
  FontWeight? fontWeight;
  TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign ?? TextAlign.start,
      overflow: TextOverflow.clip,

      softWrap: true,
      style: TextStyle(
        color: (color == null) ? Theme.of(context).indicatorColor : color,
        fontSize: fontSize ?? 18.sp,
        decoration: decoration ?? TextDecoration.none,
        fontWeight: fontWeight ?? FontWeight.w500,
        fontFamily: AppConstants.fontFamily,
      ),

    );
  }
}
