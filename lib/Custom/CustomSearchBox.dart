import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../Utils/AppColors.dart';
import '../Utils/constants.dart';

class CustomSearchBox extends StatelessWidget {
  final bool enabled;
  int? maxLines, maxLength;
  TextInputType? textInputType = TextInputType.text;
  TextInputAction? textInputAction;
  final TextEditingController? textEditingController;
  TextCapitalization? textCapitalization;
  List<TextInputFormatter>? inputFormatter;

  Function(String)? onChanged;
  Function()? onTap;
  Function(String)? onSubmitted;
  FocusNode? focusNode;
  Function()? onEditingComplete;
  String hintText;
  String labelText;
  double? fontSize;
  IconData? prefixIcon;
  IconData? suffixIcon;
  String? Function(String?)? validator;
  Function()? onSuffixIconPressed;
  Function()? onFilterIconPressed;

  CustomSearchBox(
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
        this.onFilterIconPressed,
        this.onSubmitted});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
            child: TextField(
              keyboardType: textInputType,
              inputFormatters: inputFormatter,
              textAlign: TextAlign.left,
              enabled: enabled,
              textInputAction: textInputAction,
              controller: textEditingController,
              maxLength: maxLength,
              decoration: InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.all(10.r),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5.r),
                    borderSide: const BorderSide(
                      width: 0,
                      style: BorderStyle.none,
                    ),
                  ),
                  filled: true,
                  fillColor: Theme.of(context).cardColor,
                  suffixIcon: suffixIcon != null
                      ? IconButton(
                    icon: Icon(suffixIcon),
                    color: AppColors.appGray,
                    onPressed: onSuffixIconPressed,
                  )
                      : null,
                  hintText: hintText,
                  hintStyle: const TextStyle(color: AppColors.appGray)),
              style: TextStyle(
                  fontSize: fontSize ?? 14.sp,
                  color: AppColors.appBlack,
                  fontFamily: AppConstants.fontFamily),
              focusNode: focusNode,
              onChanged: onChanged,
              onSubmitted: onSubmitted,
              onEditingComplete: onEditingComplete,
              onTap: onTap,
            )),
        SizedBox(width: 5.w),
        InkWell(
          onTap: onFilterIconPressed,
          child: Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5.r),
                color: AppColors.appPrimary),
            padding: EdgeInsets.all(10.r),
            child: Icon(
              Icons.filter_list,
              color: Theme.of(context).canvasColor,
            ),
          ),
        )
      ],
    );
  }
}
