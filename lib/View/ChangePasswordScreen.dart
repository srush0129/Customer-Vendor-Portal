import 'dart:async';
import 'dart:convert';

import 'package:cv_portal/Utils/StorageKey.dart';
import 'package:cv_portal/models/changepass.dart';
import 'package:flutter/material.dart';
import 'package:cv_portal/Utils/AppColors.dart';
import 'package:cv_portal/Utils/AppImages.dart';
import 'package:get/utils.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';

import '../Common/common_methods.dart';
import 'MainScreen.dart';
import '../api/ApiMethods.dart';
import '../api/ApiUtils.dart';
import '../api/ResponseModel.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({Key? key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final resetPassFormKey = GlobalKey<FormState>();
  bool passToggle = true;
  bool passToggle2 = true;
  bool passToggle3 = true;
  var passwordController = TextEditingController();
  var newPasswordController = TextEditingController();
  var confirmPasswordController = TextEditingController();

  ResponseModel responseModel = ResponseModel(statusCode: 0);
  ApiMethods apiMethods = ApiMethods();
  GetStorage box = GetStorage();
  CommonMethods commonMethods = CommonMethods();
  ChangePassword response = ChangePassword();

  // Future changePass() async {
  //
  //   try {
  //     var requestBody = {
  //       "uerIDiCod": box.read(StorageKey.uidicode),
  //       "passwordiCod": passwordController.text,
  //       "newPasswordiCod": newPasswordController.text,
  //     };
  //
  //     responseModel = await apiMethods.postApi(ApiUtils.changePass, requestBody, "changePass");
  //     if (responseModel.statusCode == 201) {
  //       response = ChangePassword.fromJson(responseModel.data);
  //       print(responseModel.data);
  //       CommonMethods.showToast('resetpass'.tr, 'Password change successfully'.tr,
  //           color: AppColors.appGreen);
  //       Navigator.of(context).pop();
  //     }
  //     else if(responseModel.statusCode == 400 ) {
  //       CommonMethods.showToast('Error'.tr, responseModel.errorMessage ?? "");
  //     }
  //   } catch (e) {
  //     throw Exception('Failed to make API call: $e');
  //   }
  //
  // }
  Future changePass() async {
    // Static current password
    const String currentPassword = "123456";
    const String newPassword = "abcdef";

    if (passwordController.text != currentPassword) {
      CommonMethods.showToast(
          'Error'.tr, 'Current password is incorrect'.tr,
          color: Colors.red);
      return;
    }

    if (newPasswordController.text != confirmPasswordController.text) {
      CommonMethods.showToast(
          'Error'.tr, 'New password and Confirm password do not match'.tr,
          color: Colors.red);
      return;
    }

    if (newPasswordController.text == currentPassword) {
      CommonMethods.showToast(
          'Error'.tr, 'New password cannot be same as current password'.tr,
          color: Colors.red);
      return;
    }

    // Simulate success
    CommonMethods.showToast(
        'resetpass'.tr, 'Password changed successfully'.tr,
        color: AppColors.appGreen);

    Navigator.of(context).pop();
  }

  Widget _buildPassword() {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
      ),
      child: TextFormField(
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Enter current Password'.tr;
          }
          return null; // Return null if validation succeeds
        },
        controller: passwordController,
        obscureText: passToggle,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0), // Adjust padding as needed
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: AppColors.appsecondary),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: AppColors.appsecondary),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: AppColors.appsecondary),
          ),
          filled: true,
          fillColor: AppColors.appWhite,
          prefixIcon: Icon(Icons.lock_outline_rounded),
          hintText: 'Enter current Password'.tr,
          suffixIcon: InkWell(
            onTap: (){
              setState(() {
                passToggle = !passToggle;
              });
            },
            child: Icon(passToggle ? Icons.visibility : Icons.visibility_off,color: AppColors.appprimary,),
          ),

        ),
      ),
    );
  }

  Widget _buildNewPassword() {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
      ),
      child: TextFormField(
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Enter New Password'.tr;
          }
          return null; // Return null if validation succeeds
        },
        controller: newPasswordController,
        obscureText: passToggle2,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0), // Adjust padding as needed
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: AppColors.appsecondary),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: AppColors.appsecondary),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: AppColors.appsecondary),
          ),
          filled: true,
          fillColor: AppColors.appWhite,
          prefixIcon: Icon(Icons.lock_outline_rounded),
          hintText: 'Enter New Password'.tr,
          suffixIcon: InkWell(
            onTap: (){
              setState(() {
                passToggle2 = !passToggle2;
              });
            },
            child: Icon(passToggle2 ? Icons.visibility : Icons.visibility_off,color: AppColors.appprimary,),
          ),

        ),
      ),
    );
  }

  Widget _buildConfirmPassword() {
    return Container(
      height: 60, // Adjust the height as needed
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
      ),
      child: TextFormField(
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Enter confirm New Password'.tr;
          } else if (value != newPasswordController.text) {
            return 'Confirm Password doesn\'t match with New Password.'.tr;
          }
          return null; // Return null if validation succeeds
        },
        controller: confirmPasswordController,
        obscureText: passToggle3,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0), // Adjust padding as needed
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: AppColors.appsecondary),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: AppColors.appsecondary),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: AppColors.appsecondary),
          ),
          filled: true,
          fillColor: AppColors.appWhite,
          prefixIcon: Icon(Icons.lock_outline_rounded),
          hintText: 'Enter confirm New Password'.tr,
          suffixIcon: InkWell(
            onTap: (){
              setState(() {
                passToggle3 = !passToggle3;
              });
            },
            child: Icon(passToggle3 ? Icons.visibility : Icons.visibility_off,color: AppColors.appprimary,),
          ),

        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text('change_password'.tr),
        elevation: 1,
        shadowColor: Colors.grey,
        backgroundColor: Colors.white,
      ),
      resizeToAvoidBottomInset: false,
      body: Form(
        key: resetPassFormKey,
        child: SingleChildScrollView(
          child: Center(
            child: Container(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        Text('Current password'.tr,style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),),
                        const SizedBox(height: 10),
          
                        _buildPassword(),
                        const SizedBox(height: 20),
          
                        Text('New password'.tr,style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),),
                        const SizedBox(height: 10),
          
                        _buildNewPassword(),
                        const SizedBox(height: 20),
          
                        Text('Confirm New password'.tr,style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),),
                        const SizedBox(height: 10),
          
                        _buildConfirmPassword(),
                         SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () async {
                            if(resetPassFormKey.currentState!.validate()) {
                              await changePass();
                            }
                            // Add onPressed functionality
                          },
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            backgroundColor: AppColors.appPrimary,
                          ),
                          child:Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'SET PASSWORD'.tr,
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 17,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
