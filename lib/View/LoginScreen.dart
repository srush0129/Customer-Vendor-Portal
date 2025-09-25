import 'dart:convert';

import 'package:cv_portal/View/ForgotPasswordScreen.dart';
import 'package:cv_portal/api/ApiMethods.dart';
import 'package:cv_portal/api/ResponseModel.dart';
import 'package:cv_portal/models/loginresponse.dart';
import 'package:flutter/material.dart';
import 'package:cv_portal/View/MainScreen.dart';
import 'package:cv_portal/Utils/AppColors.dart';
import 'package:cv_portal/Utils/AppImages.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../Common/common_methods.dart';
import '../Utils/StorageKey.dart';
import '../api/ApiUtils.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final loginFormKey = GlobalKey<FormState>();
  bool passToggle = true;
  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  ResponseModel responseModel = ResponseModel(statusCode: 0);
  ApiMethods apiMethods = ApiMethods();
  GetStorage box = GetStorage();
  CommonMethods commonMethods = CommonMethods();

  // Future makeAPICall(String email, String passwordPram) async {
  //
  //   try {
  //      var requestBody = {
  //       "userID_iCod": email,
  //       "password_iCod": passwordPram,
  //     };
  //      Loginresponse response = Loginresponse();
  //      responseModel = await apiMethods.postApi(ApiUtils.login, requestBody, "makeAPICall");
  //      if (responseModel.statusCode == 201) {
  //         response = Loginresponse.fromJson(responseModel.data);
  //         print(responseModel.data);
  //        if (response.accountNovCod != null && response.accountNovCod != "" && response.accountNamevTxt != "") {
  //          box.write(StorageKey.uidicode, response!.userIdICod!);
  //          box.write(StorageKey.acNovCod, response!.accountNovCod!);
  //          box.write(StorageKey.accountNamevTxt, response!.accountNamevTxt!);
  //          Navigator.pushReplacement(
  //            context,
  //            MaterialPageRoute(
  //              builder: (context) => MainScreen(selectedIndex: 0),
  //            )
  //          );
  //
  //        }
  //         // CommonMethods.showToast("login", "Login Successful",
  //         //     color: AppColors.appGreen);
  //      }
  //      else if(responseModel.statusCode == 400 ) {
  //        CommonMethods.showToast("login error", responseModel.errorMessage ?? "");
  //      }
  //   } catch (e) {
  //     throw Exception('Failed to make API call: $e');
  //   }
  // }

  Widget _buildEmail() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        color: Colors.white,

      ),
      child: TextFormField(
        validator: (value) {
          var emailValid = r"([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,3})";
          if (value!.isEmpty) {
            return 'enter_email'.tr;
          }else if (!RegExp(emailValid).hasMatch(value)) {
            return 'Enter a valid email';
          }
          return null;
        },
        controller: emailController,
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(color: AppColors.appprimary),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(color: AppColors.appprimary),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(color: AppColors.appprimary),
          ),
          filled: true,
          fillColor: AppColors.appWhite,
          // border: InputBorder.none,
          prefixIcon: const Icon(
            Icons.email_outlined,
          ),
          hintText: 'enter_email'.tr,
        ),
      ),
    );
  }

  Widget _buildPassword() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        color: Colors.white,
        // boxShadow: [
        //   BoxShadow(
        //     offset: Offset(3, 3),
        //     blurRadius: 6,
        //     color: Colors.grey.shade400,
        //   )
        // ],
      ),
      child: TextFormField(
        controller: passwordController,
        obscureText: passToggle,
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(color: AppColors.appprimary),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(color: AppColors.appprimary),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(color: AppColors.appprimary),
          ),
          filled: true,
          fillColor: AppColors.appWhite,
          // border: InputBorder.none,
          prefixIcon: const Icon(
            Icons.lock_outline_rounded,
          ),
          hintText: 'enter_pass'.tr,
          suffixIcon: InkWell(
            onTap: (){
              setState(() {
                passToggle = !passToggle;
              });
            },
            child: Icon(passToggle ? Icons.visibility : Icons.visibility_off,color: AppColors.appprimary,),
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'enter_pass'.tr;
          }
          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),

            child: Form(
              key: loginFormKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 90),

                  Image.asset(
                    AppImages.SplashBg, // Adjust path as per your image location
                    height: 150.h,
                    width: 150.w, // Adjust height as needed
                  ),
                  // const SizedBox(height: 10), // Add some space between image and text
                  Text(
                    'welcome'.tr,
                    style: const TextStyle(
                      color: AppColors.appPrimary,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                   SizedBox(height: 10.h,),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.blueGrey[50],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        Icon(Icons.language, color: Colors.black),
                        SizedBox(width: 10),
                        Text(
                          'Language'.tr,
                          style: TextStyle(color: Colors.black, fontSize: 17),
                        ),
                        Spacer(),
                        DropdownButton<String>(
                          value: Get.locale?.languageCode,
                          onChanged: (String? newValue) {
                            if (newValue == 'en') {
                              Get.updateLocale(const Locale('en', 'US'));
                            } else if (newValue == 'zh') {
                              Get.updateLocale(const Locale('zh', 'CN'));
                            }
                          },
                          items: <String>['en', 'zh']
                              .map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value == 'en' ? 'English' : 'Chinese'),
                            );
                          }).toList(),
                          style: TextStyle(color: Colors.black,fontSize: 17),
                          underline: SizedBox(),
                          icon: Icon(Icons.arrow_drop_down, color: Colors.black),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    'message'.tr,
                    style: const TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 17,
                    ),
                  ),
                  SizedBox(height: 18.h),
                  _buildEmail(),
                  SizedBox(height: 20.h),
                  _buildPassword(),
                  SizedBox(height: 20.h),
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const ForgotPasswordScreen()),
                        );
                      },
                      child: Text(
                        'forgot'.tr,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.appPrimary,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  ElevatedButton(
                    onPressed: () async {
                      if (loginFormKey.currentState!.validate()) {
                        // Replace API call with static validation
                        String email = emailController.text.trim();
                        String password = passwordController.text.trim();

                        // Static test data
                        const String testEmail = "test@example.com";
                        const String testPassword = "123456";

                        if (email == testEmail && password == testPassword) {
                          // Save to storage if you want
                          box.write("uidicode", "12345");
                          box.write("acNovCod", "AC987654");
                          box.write("accountNamevTxt", "Test User");

                          // Navigate to Dashboard/MainScreen
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MainScreen(selectedIndex: 0),
                            ),
                          );

                          // Show success toast
                          CommonMethods.showToast("Login", "Login Successful",
                              color: AppColors.appGreen);
                        } else {
                          CommonMethods.showToast(
                              "Login Failed", "Invalid email or password",
                              color: Colors.red);
                        }
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      backgroundColor: AppColors.appPrimary,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'login'.tr,
                          style: const TextStyle(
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
            ),
          ),
        ),
      ),
    );
  }
}

