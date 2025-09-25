import 'package:flutter/material.dart';
import 'package:cv_portal/Utils/AppImages.dart';
import 'package:flutter/services.dart';
import 'package:cv_portal/Utils/AppColors.dart';
import 'package:cv_portal/View/MyProfile.dart';
import 'package:cv_portal/View/LoginScreen.dart';
import 'package:cv_portal/View/AccountStatementScreen.dart';
import 'package:cv_portal/View/ChangePasswordScreen.dart';
import 'package:cv_portal/View/DashboardScreen.dart';
import 'package:cv_portal/View/OverduePurchaseInvoiceScreen.dart';
import 'package:cv_portal/View/PaymentsScreen.dart';
import 'package:cv_portal/View/PurchaseDebitNotes.dart';
import 'package:cv_portal/View/PurchaseInvoicesScreen.dart';
import 'package:cv_portal/View/PurchaseOrdersScreen.dart';
import 'package:cv_portal/View/PurchaseReceiptsScreen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';


import '../Common/common_methods.dart';
import '../Utils/StorageKey.dart';
import '../models/DrawerItem.dart';
import 'PurchaseOrdersScreen.dart';
import 'PurchaseOrdersScreen.dart';

class MainScreen extends StatefulWidget {
  final int selectedIndex;

  MainScreen({required this.selectedIndex}); // Constructor accepting selectedIndex

  @override
  _MainScreenState createState() => _MainScreenState(selectedIndex: selectedIndex);
}

class _MainScreenState extends State<MainScreen> {
  GetStorage box = GetStorage();
  PurchaseOrdersScreenState purchaseOrdersScreenState = new PurchaseOrdersScreenState();
  PurchaseReceiptsScreenState purchaseReceiptsScreenState = new PurchaseReceiptsScreenState();
  PurchaseInvoicesScreenState purchaseInvoicesScreenState = new PurchaseInvoicesScreenState();
  PurchaseDebitNotesScreenState purchaseDebitNotesScreenState = new PurchaseDebitNotesScreenState();
  PaymentsScreenState paymentsScreenState = new PaymentsScreenState();
  OverduePurchaseInvoicesScreenState overduePurchaseInvoicesScreenState = new OverduePurchaseInvoicesScreenState();
  List<DrawerItem> drawerItems = [
    DrawerItem('dashboard'.tr, icon: Icons.dashboard),
    DrawerItem('acc_state'.tr, icon: Icons.description),
    DrawerItem('Purchase Orders'.tr, icon: Icons.shopping_cart),
    DrawerItem('Purchase Receipts'.tr, icon: Icons.local_shipping),
    DrawerItem('Purchase Invoices'.tr, icon: Icons.receipt),
    DrawerItem('Purchase Debit Notes'.tr, icon: Icons.credit_card),
    DrawerItem('payment'.tr, icon: Icons.payment),
    DrawerItem('Overdue Purchase Invoices'.tr, icon: Icons.warning),
    DrawerItem('profile'.tr, icon: Icons.person),
    DrawerItem('logout'.tr, icon: Icons.exit_to_app),
  ];

  late int selectedDrawerIndex; // Declare as late

  late String navHeader; // Declare as late

  _MainScreenState({required int selectedIndex}) {
    selectedDrawerIndex = selectedIndex; // Initialize selectedIndex
    navHeader = drawerItems[selectedIndex].title; // Initialize navHeader
  }


  // void exportToExcelgloble(int pos) {
  //     switch (pos) {
  //       case 2:
  //         purchaseOrdersScreenState.exportToExcel();
  //         break;
  //       case 3:
  //         purchaseReceiptsScreenState.exportToExcel();
  //         break;
  //       case 4:
  //         purchaseInvoicesScreenState.exportToExcel();
  //         break;
  //       case 5:
  //         purchaseDebitNotesScreenState.exportToExcel();
  //         break;
  //       case 6:
  //         paymentsScreenState.exportToExcel();
  //         break;
  //       case 7:
  //         overduePurchaseInvoicesScreenState.exportToExcel();
  //         break;
  //     }
  // }



  Widget _buildAppBarActions(int pos) {
    if ([2, 3, 4, 5, 6, 7].contains(pos)) {
      return Container(
        child: Row(
          children: [
            IconButton(
              icon: Icon(
                Icons.import_export_outlined,
                size: 30,

              ),
              onPressed: () {
                // exportToExcelgloble(selectedDrawerIndex);
              },
            ),
            Text('Export',style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),),
            SizedBox(width: 10,)
          ],
        ),

      );

    } else {
      return SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    CommonMethods commonMethods = CommonMethods();

    return Scaffold(
      appBar: AppBar(
        title: Text(navHeader),
        actions: [
          _buildAppBarActions(selectedDrawerIndex),
        ],
        elevation: 4,
        shadowColor: Colors.grey,
        backgroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: drawerItems.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return DrawerHeader(
                      decoration: BoxDecoration(color: AppColors.appPrimary,),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 8.5),

                          CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 36.r,
                            child: Container(

                                child: Image.asset(AppImages.SplashBg,fit: BoxFit.contain,height: 60.h,width: 60,)
                            ),
                          ),
                          SizedBox(height: 13),
                          Text(box.read(StorageKey.accountNamevTxt),style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
                        ],
                      ),
                    );
                  }
                  var item = drawerItems[index - 1];
                  return Container(
                    margin: EdgeInsets.zero,
                    color: selectedDrawerIndex == index - 1
                        ? AppColors.navSelection
                        : null,
                    child: Column(
                      children: [
                        ListTile(
                          leading: item.icon != null ? Icon(item.icon) : null,
                          title: Text(
                            item.title,
                            style: TextStyle(
                              fontWeight: selectedDrawerIndex == index - 1
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                          onTap: () {
                            if (index != 10) {
                              setState(() {
                                selectedDrawerIndex = index - 1;
                                navHeader = drawerItems[index - 1].title;
                              });
                              Navigator.of(context).pop();
                            } else {
                              // Handle logout
                              commonMethods.showLogoutDialog(context);

                            }
                          },
                        ),
                        Divider(height: 0.h),
                      ],
                    ),
                  );
                },
              ),
            ),
            // Versioning information
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              alignment: Alignment.centerLeft,
              color: Colors.grey[300],
              child: Center(
                child: Text(
                  'app_version'.tr,
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
      body: _getDrawerItemWidget(selectedDrawerIndex),
    );
  }

  Widget _getDrawerItemWidget(int pos) {
    switch (pos) {
      case 0:
        return const DashboardScreen();
      case 1:
        return const AccountStatementScreen();
      case 2:
        return const PurchaseOrdersScreen();
      case 3:
        return const PurchaseReceiptsScreen();
      case 4:
        return const PurchaseInvoicesScreen();
      case 5:
        return const PurchaseDebitNotesScreen();
      case 6:
        return const PaymentsScreen();
      case 7:
        return const OverduePurchaseInvoicesScreen();
      case 8:
        return MyProfile();
      case 9:
        return const LoginScreen();
      default:
        return Text('Error'.tr);
    }
  }
}
