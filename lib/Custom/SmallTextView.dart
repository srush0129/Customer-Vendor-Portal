import 'dart:ffi';
import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Utils/constants.dart';

class SmallTextView extends StatelessWidget {

  SmallTextView(
      this.text,
      {super.key,
        this.color,
        this.fontWeight,
        this.fontSize,
        this.textAlign,
        this.decoration,
        this.maxLine,
        this.fontStyle
      }
      );

  final String text;
  Color? color = Colors.black;
  FontWeight? fontWeight;
  double? fontSize;
  TextAlign? textAlign = TextAlign.center;
  TextDecoration? decoration;
  int? maxLine;
  FontStyle? fontStyle;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign ?? TextAlign.center,
      overflow: TextOverflow.clip,
      softWrap: true,
      maxLines: maxLine,
      style: TextStyle(
          fontStyle: fontStyle,
          color: (color == null) ? Theme.of(context).indicatorColor: color,
          fontSize: fontSize ?? 14.sp,
          decoration: decoration ?? TextDecoration.none,
          fontWeight: fontWeight,
          fontFamily: AppConstants.fontFamily
      ),
    );
  }
}
