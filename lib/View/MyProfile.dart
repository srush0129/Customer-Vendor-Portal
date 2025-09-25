import 'package:cv_portal/View/MainScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:cv_portal/View/LoginScreen.dart';

import '../Common/common_methods.dart';
import '../Utils/AppImages.dart';
import '../Utils/StorageKey.dart';
import 'ChangePasswordScreen.dart';
import 'ProfileDescription.dart';

class MyProfile extends StatelessWidget {
  GetStorage box = GetStorage();

  @override
  Widget build(BuildContext context) {
    CommonMethods commonMethods = CommonMethods();
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(
                height: 40,
              ),
              CircleAvatar(
                backgroundColor: Colors.white,
                radius: 60.0,
                child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10)
                    ),
                    child: Image.asset(AppImages.SplashBg,fit: BoxFit.contain,height: 80,width: 100,)
                ),
              ),
              SizedBox(height: 10),
              Text(box.read(StorageKey.accountNamevTxt),
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
              SizedBox(height: 20),
              Container(
                margin:
                const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
                padding: const EdgeInsets.all(5.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 1,
                      blurRadius: 4,
                      offset: const Offset(1, 1),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        // Navigate to ChangePasswordScreen
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ProfileDescription()),
                        );
                      },
                      child: ListTile(
                        leading: Icon(Icons.person),
                        title: Text('profile'.tr),
                      ),
                    ),
                    const Divider(),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      decoration: BoxDecoration(
                        // color: Colors.blueGrey[50],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      // padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: Column(
                        children: [
                          Row(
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
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => MainScreen(selectedIndex: 8),
                                    ),
                                  );
                                },
                                items: <String>['en', 'zh'].map<DropdownMenuItem<String>>((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Column(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(vertical: 14),
                                          child: Text(
                                            value == 'en' ? 'English' : 'Chinese',
                                            style: TextStyle(color: Colors.black, fontSize: 17),
                                          ),
                                        ),
                                        // Divider(height: 1, color: Colors.grey), // Divider
                                      ],
                                    ),
                                  );
                                }).toList(),
                                style: TextStyle(color: Colors.black),
                                underline: SizedBox(),
                                icon: Icon(Icons.arrow_drop_down, color: Colors.black),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Divider(),

                    GestureDetector(
                      onTap: () {
                        // Navigate to ChangePasswordScreen
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ChangePasswordScreen()),
                        );
                      },
                      child: ListTile(
                        leading: Icon(Icons.lock),
                        title: Text('change_password'.tr),
                      ),
                    ),
                    const Divider(),
                    GestureDetector(
                      onTap: () {
                        commonMethods.showLogoutDialog(context);

                      },
                      child: ListTile(
                        leading: Icon(Icons.exit_to_app),
                        title: Text('logout'.tr),
                      ),
                    ),

                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
