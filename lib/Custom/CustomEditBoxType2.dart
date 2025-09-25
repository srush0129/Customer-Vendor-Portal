import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../Utils/AppColors.dart';
import '../Utils/constants.dart';
import 'SmallTextView.dart';

class CustomEditBoxType2 extends StatelessWidget {
  final bool enabled;
  int? maxLines, maxLength;
  TextInputType? textInputType = TextInputType.text;
  TextInputAction? textInputAction;
  final TextEditingController? textEditingController;
  TextCapitalization? textCapitalization;
  List<TextInputFormatter>? inputFormatter;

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
  bool? readOnly;
  bool? showCursor;
  Color? textColor;

  CustomEditBoxType2(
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
        this.obscureText,
        this.readOnly,
        this.textColor,
        this.showCursor});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SmallTextView(labelText),
        SizedBox(height: 5.h),
        TextFormField(
          readOnly: readOnly ?? false,
          showCursor: showCursor,
          keyboardType: textInputType,
          obscureText: obscureText ?? false,
          inputFormatters: inputFormatter,
          textAlign: TextAlign.left,
          enabled: enabled,
          textInputAction: textInputAction,
          controller: textEditingController,
          maxLength: maxLength,
          decoration: prefixIcon != null
              ? InputDecoration(
            border: InputBorder.none,
            filled: true,
            fillColor:  Theme.of(context).disabledColor,
            prefixIcon: Icon(prefixIcon, color: AppColors.appGray),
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
            hintText: hintText,
            hintStyle: const TextStyle(fontFamily: AppConstants.fontFamily),
          )
              : InputDecoration(
            border: InputBorder.none,
            filled: true,
            fillColor: Theme.of(context).disabledColor,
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
            hintText: hintText,
            hintStyle: const TextStyle(
                fontFamily: AppConstants.fontFamily),
          ),
          style: TextStyle(
              fontSize: fontSize ?? 14.sp,
              color: textColor ?? AppColors.appGray,
              fontFamily: AppConstants.fontFamily),
          focusNode: focusNode,
          onChanged: onChanged,
          onEditingComplete: onEditingComplete,
          onTap: onTap,
          validator: validator,
        ),
      ],
    );
  }
}
