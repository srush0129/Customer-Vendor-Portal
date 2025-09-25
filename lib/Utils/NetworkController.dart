import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../Custom/SmallTextView.dart';
import 'AppColors.dart';

class NetworkController extends GetxController {
  final Connectivity _connectivity = Connectivity();

  @override
  void onInit() {
    super.onInit();
    _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
  }

  void _updateConnectionStatus(ConnectivityResult connectivityResult) {
    if (connectivityResult == ConnectivityResult.none) {
      if (!Get.isDialogOpen!) {
        Get.defaultDialog(
          title: "No Internet Connection",
          content: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                SmallTextView(
                  "We're unable to load page data".toUpperCase(),
                  fontWeight: FontWeight.w800,
                  fontSize: 16.sp,
                  color: AppColors.appDarkGray,
                ),
                SizedBox(height: 10.h),
                SmallTextView(
                    "Please check your internet connection or try again later.", fontWeight: FontWeight.w500)
              ],
            ),
          ),
          barrierDismissible: false, // Set to true if you want to dismiss the dialog by tapping outside
        );
      }
    } else {
      if (Get.isDialogOpen!) {
        Get.back();
      }
    }
  }
}