import 'dart:convert';
import 'dart:io';

import 'package:cv_portal/View/LoginScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import '../Custom/SmallTextView.dart';
import '../Custom/TitleTextView.dart';
import '../Utils/AppColors.dart';
import '../Utils/AppMessage.dart';
import '../Utils/StorageKey.dart';
import '../Utils/strings.dart';
import '../api/ApiUtils.dart';
import 'navigator_key.dart';
enum ToasterType {
  success,
  error
}

class CommonMethods {
  // 🔹 Static headers (no API call, just dummy values)
  Map<String, String> getRequestHeader() {
    return {
      'Content-type': 'application/json',
      'Authorization': 'Basic dummyToken123'
    };
  }

  // 🔹 Simple toast using GetX snackbar
  static void showToast(String title, String message, {Color? color}) {
    Get.snackbar(
      title,
      message,
      backgroundColor: color ?? Colors.red,
      snackPosition: SnackPosition.BOTTOM,
      colorText: Colors.white,
      margin: const EdgeInsets.all(8),
    );
  }

  // 🔹 Basic Alert Dialog
  static void showAlert(BuildContext context, String title, String content) {
    showDialog<String>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: title.isNotEmpty ? Text(title, style: const TextStyle(fontWeight: FontWeight.bold)) : Container(),
        content: content.isNotEmpty ? Text(content) : Container(),
      ),
    );
  }

  // 🔹 Logout dialog (static — no API / GetStorage)
  void showLogoutDialog(BuildContext context) {
    Widget cancelButton = OutlinedButton(
      child: const Text("Cancel", style: TextStyle(color: Colors.blue)),
      onPressed: () {
        Get.back();
      },
    );
    Widget launchButton = OutlinedButton(
      child: const Text("Logout", style: TextStyle(color: Colors.black)),
      onPressed: () {
        // 🔹 Just show toast (no box.erase, no session clear)
        CommonMethods.showToast("Logout", "Logout successful", color: Colors.green);

        // 🔹 Navigate to LoginScreen
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
              (Route<dynamic> route) => false,
        );
      },
    );
    AlertDialog alert = AlertDialog(
      title: const Text("Logout", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
      content: const Text("Are you sure you want to logout?"),
      actions: [
        cancelButton,
        launchButton,
      ],
    );
    showDialog(
      context: context,
      builder: (BuildContext context) => alert,
    );
  }

  // 🔹 Confirmation dialog (static)
  static Future showConfirmation(BuildContext context, String title, String content) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: <Widget>[
          TextButton(
            onPressed: () => navigatorKey.currentState!.pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => exit(0), // close app
            child: const Text('Yes'),
          ),
        ],
      ),
    );
  }
}
