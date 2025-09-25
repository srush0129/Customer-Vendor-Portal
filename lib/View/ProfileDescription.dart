import 'package:cv_portal/View/MainScreen.dart';
import 'package:cv_portal/Utils/AppColors.dart';
import 'package:cv_portal/Utils/AppImages.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/utils.dart';
import 'package:get_storage/get_storage.dart';

import '../Common/common_methods.dart';
import '../Utils/StorageKey.dart';
import '../api/ApiMethods.dart';
import '../api/ApiUtils.dart';
import '../api/ResponseModel.dart';
import '../models/profileDescription.dart';
import 'AccountStatementScreen.dart';

class ProfileDescription extends StatefulWidget {
  const ProfileDescription({Key? key}) : super(key: key);

  @override
  State<ProfileDescription> createState() => _ProfileDescriptionState();
}

class _ProfileDescriptionState extends State<ProfileDescription> {
  // ResponseModel responseModel = ResponseModel(statusCode: 0);
  // ApiMethods apiMethods = ApiMethods();
  // GetStorage box = GetStorage();
  // CommonMethods commonMethods = CommonMethods();
  Profile_Description profileDescription = new Profile_Description();

  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance?.addPostFrameCallback((_) {
  //     Future.delayed(const Duration(milliseconds: 100), () {
  //       ProfileDescriptionAPICall();
  //     });
  //   });
  // }

  @override
  void initState() {
    super.initState();

    // 🔹 Add static dummy profile description data
    profileDescription.value = [
      Value(
        name: "Srushti Malaviya",
        balance: 25000,
        balanceDue: 5000,
        outstandingOrders: 12000,
        amtRcdNotInvoiced: 3000,
        payments: 15000,
        gstVendorType: "Regular",
        gstRegistrationNo: "27ABCDE1234F1Z5",
        pANNo: "ABCDE1234F",
        assesseeGTxt: "Individual",
        purchaserNameGTxt: "ABC Pvt Ltd",
        mobilePhoneNo: "+91 9876543210",
        eMail: "srushti@example.com",
        address: "123, Green Park",
        address2: "Near City Mall",
        city: "Bangalore",
        postCode: "560001",
        countryGTxt: "India",
        paymenttermsGTxt: "Net 30 days",
      ),
    ];

    setState(() {});
  }


  // Future ProfileDescriptionAPICall() async {
  //   try {
  //     var accountId = box.read(StorageKey.acNovCod);
  //     // var accountNamevTxt= box.read(StorageKey.accountNamevTxt);
  //
  //     responseModel = await apiMethods.getApi(
  //         ApiUtils.profile_description + accountId.toString() + "'",
  //         "ProfileDescriptionAPICall");
  //     print(responseModel.statusCode);
  //     if (responseModel.statusCode == 200) {
  //       profileDescription = Profile_Description.fromJson(responseModel.data);
  //       if (profileDescription.value != null &&
  //           profileDescription.value!.length != 0) {
  //         setState(() {});
  //       } else {
  //         CommonMethods.showToast(
  //             "Profile Error", responseModel!.errorMessage ?? "");
  //       }
  //     }
  //   } catch (e) {
  //     throw Exception('Failed to make API call: $e');
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('profile'.tr),
        elevation: 4,
        shadowColor: Colors.grey,
        backgroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: profileDescription.value != null
              ? Column(
                  children: [
                    const SizedBox(height: 25),
                    Container(
                      margin: const EdgeInsets.symmetric(
                          vertical: 10.0, horizontal: 20.0),
                      padding: EdgeInsets.all(15.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.0),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 1,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(
                            profileDescription.value![0].name ?? "",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Divider(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => MainScreen(
                                          selectedIndex:
                                              1), // Pass the index of AccountStatementScreen
                                    ),
                                  );
                                },
                                child: Text(
                                  'Balance (INR)'.tr,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => MainScreen(
                                          selectedIndex:
                                              1), // Pass the index of AccountStatementScreen
                                    ),
                                  );
                                },
                                child: Text(
                                  profileDescription.value![0].balance
                                          .toString() ??
                                      "",
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Balance Due (INR)'.tr,
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                profileDescription.value![0].balanceDue
                                        .toString() ??
                                    "",
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => MainScreen(
                                          selectedIndex:
                                              2), // Pass the index of AccountStatementScreen
                                    ),
                                  );
                                },
                                child: Text(
                                  'Outstanding Orders (INR)'.tr,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => MainScreen(
                                          selectedIndex:
                                              2), // Pass the index of AccountStatementScreen
                                    ),
                                  );
                                },
                                child: Text(
                                  profileDescription.value![0].outstandingOrders
                                          .toString() ??
                                      "",
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Amount Received Not Invoiced (INR)'.tr,
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                profileDescription.value![0].amtRcdNotInvoiced
                                        .toString() ??
                                    "",
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => MainScreen(
                                          selectedIndex:
                                              6), // Pass the index of AccountStatementScreen
                                    ),
                                  );
                                },
                                child: Text(
                                  'Payments (INR)'.tr,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => MainScreen(
                                          selectedIndex:
                                              6), // Pass the index of AccountStatementScreen
                                    ),
                                  );
                                },
                                child: Text(
                                  profileDescription.value![0].payments
                                          .toString() ??
                                      "",
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 15),
                    Container(
                      margin: EdgeInsets.symmetric(
                          vertical: 10.0, horizontal: 20.0),
                      padding: EdgeInsets.all(15.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.0),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 1,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(
                            'TAX INFORMATION'.tr,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Divider(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'GST Vendor Type'.tr,
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                profileDescription.value![0].gstVendorType ??
                                    "",
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'GST Registration No'.tr,
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                profileDescription
                                        .value![0].gstRegistrationNo ??
                                    "",
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'P.A.N No'.tr,
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                profileDescription.value![0].pANNo ?? "",
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Assessee Code'.tr,
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                profileDescription.value![0].assesseeGTxt ?? "",
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 15),
                    Container(
                      margin: EdgeInsets.symmetric(
                          vertical: 10.0, horizontal: 20.0),
                      padding: EdgeInsets.all(15.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.0),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 1,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Text(
                              'ABOUT'.tr,
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          Divider(),
                          Row(
                            children: [
                              Icon(
                                Icons.person_outline,
                                size: 16,
                              ),
                              SizedBox(
                                width: 4,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Purchaser'.tr,
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                   // Fill with appropriate value
                                ],
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                profileDescription
                                    .value![0].purchaserNameGTxt ??
                                    "",
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Icon(
                                Icons.business,
                                size: 16,
                              ),
                              SizedBox(
                                width: 4,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Responsibility Center'.tr,
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  Text(''), // Fill with appropriate value
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Icon(
                                Icons.phone,
                                size: 16,
                              ),
                              SizedBox(
                                width: 4,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Phone'.tr,
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  // Fill with appropriate value
                                ],
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                profileDescription
                                    .value![0].mobilePhoneNo ??
                                    "",
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Icon(
                                Icons.email,
                                size: 16,
                              ),
                              SizedBox(
                                width: 4,
                              ),
                              Row(
                                // mainAxisAlignment:
                                //     MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Email'.tr,
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold),
                                  ),

                                  // Fill with appropriate value
                                ],
                              ),

                            ],
                          ),
                          Row(children: [
                            Text(
                              profileDescription.value![0].eMail ?? "",
                            ),
                          ]
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Icon(
                                Icons.language,
                                size: 16,
                              ),
                              SizedBox(
                                width: 4,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Website'.tr,
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  Text(''), // Fill with appropriate value
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Icon(
                                Icons.location_on,
                                size: 16,
                              ),
                              SizedBox(
                                width: 4,
                              ),
                              Row(
                                children: [
                                  Text(
                                    'Address'.tr,
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          // SizedBox(height: 4),
                          Row(
                            children: [
                              Text(
                                profileDescription.value![0].address ?? "",
                              ),
                            ],
                          ),
                          Text(
                            profileDescription.value![0].address2 ?? "",
                          ),
                          SizedBox(height: 5),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.location_city,
                                    size: 16,
                                  ),
                                  SizedBox(
                                    width: 4,
                                  ),
                                  Text(
                                    'City'.tr,
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                              Text(
                                profileDescription.value![0].city ?? "",
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.markunread_mailbox,
                                    size: 16,
                                  ),
                                  SizedBox(
                                    width: 4,
                                  ),
                                  Text(
                                    'Postcode'.tr,
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                              Text(
                                profileDescription.value![0].postCode ?? "",
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.public,
                                    size: 16,
                                  ),
                                  SizedBox(
                                    width: 4,
                                  ),
                                  Text(
                                    'Country'.tr,
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                              Text(
                                profileDescription.value![0].countryGTxt ?? "",
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.payment,
                                    size: 16,
                                  ),
                                  SizedBox(
                                    width: 4,
                                  ),
                                  Text(
                                    'Payment Terms'.tr,
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                              Text(
                                profileDescription.value![0].paymenttermsGTxt ??
                                    "",
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              : Container(),
        ),
      ),
    );
  }
}
