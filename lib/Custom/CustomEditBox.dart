
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Utils/AppColors.dart';
import '../Utils/constants.dart';

class CustomEditBox extends StatelessWidget {


  final bool enabled;
  int? maxLines,maxLength;
  TextInputType? textInputType = TextInputType.text;
  TextInputAction? textInputAction;
  final TextEditingController? textEditingController;
  TextCapitalization? textCapitalization;
  List<TextInputFormatter>? inputFormatter ;
  Function(String)? onChanged;
  Function()? onTap;
  FocusNode? focusNode;
  Function()? onEditingComplete;
  String hintText;
  String labelText;
  double? fontSize;
  var prefixIcon;
  var suffixIcon;
  String? Function(String?)? validator;
  Function()? onSuffixIconPressed;
  bool? obscureText;

  CustomEditBox(
      {super.key,
        this.enabled = true,
        this.maxLines,
        this.maxLength,
        this.textInputType,
        this.textInputAction,
        this.textEditingController,
        this.textCapitalization,
        this.inputFormatter,
        this.onChanged,
        this.focusNode,
        this.onEditingComplete,
        this.hintText = "",
        this.labelText = "",
        this.fontSize,
        this.onTap,
        this.prefixIcon,
        this.suffixIcon,
        this.validator,
        this.onSuffixIconPressed,
        this.obscureText
      }
      );


  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: textInputType,
      obscureText: obscureText ?? false,
      inputFormatters: inputFormatter,
      textAlign: TextAlign.left,
      enabled: enabled,
      textInputAction: textInputAction,
      controller: textEditingController,
      maxLength: maxLength,
      decoration: prefixIcon != null ? InputDecoration(
        prefixIcon: prefixIcon.runtimeType == IconData
            ? Icon(prefixIcon, color: AppColors.appPrimary)
            : Align(
          widthFactor: 1.0,
          heightFactor: 1.0,
          child: (prefixIcon),
        ),
        border: const OutlineInputBorder(),
        suffixIcon: suffixIcon.runtimeType == IconData
            ? IconButton(
            icon: Icon(suffixIcon),
            color: AppColors.appGray,
            onPressed: onSuffixIconPressed)
            : InkWell(
          onTap: onSuffixIconPressed,
          child: Align(
            widthFactor: 1.0,
            heightFactor: 1.0,
            child: (suffixIcon),
          ),
        ),
        labelText: labelText,
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.bordercolor),
        ),
        labelStyle: TextStyle(
            color: AppColors.appBlack,
            fontSize: fontSize ?? 14.sp,
            fontWeight: FontWeight.w500,
            fontFamily: AppConstants.fontFamily
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        floatingLabelAlignment: FloatingLabelAlignment.start,
        hintText: hintText,
        hintStyle:  const TextStyle(
            color: AppColors.appBlack,
            fontWeight: FontWeight.w500
        ),
      ): InputDecoration(
        labelText: labelText,
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.bordercolor),
        ),
        suffixIcon: suffixIcon.runtimeType == IconData
            ? IconButton(
            icon: Icon(suffixIcon),
            color: AppColors.appPrimary,
            onPressed: onSuffixIconPressed)
            : InkWell(
          onTap: onSuffixIconPressed,
          child: Align(
            widthFactor: 1.0,
            heightFactor: 1.0,
            child: (suffixIcon),
          ),
        ),
        labelStyle: TextStyle(
            color: AppColors.appBlack,
            fontSize: fontSize ?? 14.sp,
            fontWeight: FontWeight.w500,
            fontFamily: AppConstants.fontFamily),
        border: const OutlineInputBorder(),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        floatingLabelAlignment: FloatingLabelAlignment.start,
        hintText: hintText,
        hintStyle: const TextStyle(
            color: AppColors.appBlack,
            fontWeight: FontWeight.w500,
            fontFamily: AppConstants.fontFamily),
      ),
      style: TextStyle(
          fontSize: fontSize ?? 14.sp,
          color: Theme.of(context).indicatorColor,
          fontFamily: AppConstants.fontFamily
      ),
      focusNode: focusNode,
      onChanged: onChanged,
      onEditingComplete: onEditingComplete,
      onTap: onTap,
      validator: validator,
    );
  }
}