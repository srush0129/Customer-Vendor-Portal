import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cv_portal/Custom/DashSeparatorHorizontal.dart';
import 'package:cv_portal/Utils/AppColors.dart';
import 'package:cv_portal/Utils/StorageKey.dart';
import 'package:cv_portal/models/overdue.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/utils.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:excel/excel.dart' as excel;
import 'package:path_provider/path_provider.dart';

import '../Common/common_methods.dart';
import '../api/ApiMethods.dart';
import '../api/ApiUtils.dart';
import '../api/ResponseModel.dart';
import '../models/downloadGet.dart';
import '../models/downloadPost.dart';

class OverduePurchaseInvoicesScreen extends StatefulWidget {
  const OverduePurchaseInvoicesScreen({Key? key}) : super(key: key);

  @override
  State<OverduePurchaseInvoicesScreen> createState() => OverduePurchaseInvoicesScreenState();
}

class OverduePurchaseInvoicesScreenState extends State<OverduePurchaseInvoicesScreen> {
  TextEditingController _searchController = TextEditingController();

  // ResponseModel responseModel = ResponseModel(statusCode: 0);
  // ApiMethods apiMethods = ApiMethods();
  // GetStorage box = GetStorage();
  CommonMethods commonMethods = CommonMethods();
  // Overdue overdue = Overdue();
  List<OverdueList> overdueList = <OverdueList>[];

  // Future getOverdue() async {
  //   var accountId = box.read(StorageKey.acNovCod);
  //   responseModel = await apiMethods.getApi(ApiUtils.purchaseOverdue + accountId.toString() + "'", "getOverdue");
  //   if(responseModel.statusCode == 200) {
  //     overdue = Overdue.fromJson(responseModel.data);
  //     if(overdue.value!.length > 0 && overdue.value != null) {
  //       setState(() {
  //         overdueList.addAll(overdue.value as Iterable<OverdueList>);
  //       });
  //     }
  //   } else {
  //     CommonMethods.showToast('Error'.tr, responseModel.errorMessage ?? "");
  //   }
  // }

  List<List<dynamic>> jsonToExcel(List<OverdueList> data) {
    List<List<dynamic>> excelData = [];
    excelData.add([
      'Posting date',
      'Due date',
      'Document No',
      'External Document No',
      'TDS amount',
      'Amount',
      'Remaining Amount',
      'Currency Code'
    ]);
    data.forEach((item) {
      excelData.add([
        DateFormat('dd/MM/yyyy').format(DateTime.parse(item.postingDate.toString())),
        DateFormat('dd/MM/yyyy').format(DateTime.parse(item.dueDate.toString())),
        item.documentNo.toString(),
        item.externalDocumentNo.toString(),
        item.totalTDSIncludingSHECESS.toString(),
        item.amount.toString(),
        item.remainingAmount.toString(),
        item.currencyCodeGCode.toString(),
      ]);
    });
    return excelData;
  }

  Future generateExcel(List<List<dynamic>> excelData) async {
    try {
      var excel1 = excel.Excel.createExcel();
      var sheet = excel1['Sheet1'];
      for (int i = 0; i < excelData.length; i++) {
        for (int j = 0; j < excelData[i].length; j++) {
          if (excelData[i][j] is String) {
            sheet?.cell(excel.CellIndex.indexByColumnRow(columnIndex: j, rowIndex: i))?.value =
                excel.TextCellValue(excelData[i][j] as String);
          } else {
            sheet?.cell(excel.CellIndex.indexByColumnRow(columnIndex: j, rowIndex: i))?.value = excelData[i][j];
          }
        }
      }

      Directory savedDir = Directory("");

      if (Platform.isAndroid) {
        savedDir = Directory('/storage/emulated/0/Download');
      } else if (Platform.isIOS) {
        Directory? directory = await getApplicationDocumentsDirectory();
        String localPath = '${directory!.path}${Platform.pathSeparator}';
        savedDir = Directory(localPath);
      }

      bool hasExisted = await savedDir.exists();
      if (!hasExisted) {
        savedDir.create();
      }
      var path = savedDir.path;
      String dir = path;

      List<int>? excelDataList = excel1.encode();
      final excelFile = File('${dir}/overdue_purchaseInvoice.xlsx');
      await excelFile.writeAsBytes(excelDataList!);
      CommonMethods.showToast('Success'.tr, 'Excel Downloaded successfully'.tr, color: AppColors.appGreen);
    } catch (e) {
      CommonMethods.showToast('Failed'.tr, 'Export Excel failed'.tr);
    }
  }

  void exportToExcel() {
    List<List<dynamic>> excelData = jsonToExcel(overdueList);
    generateExcel(excelData);
  }

  String _searchText = '';
  bool _sortAscending = true;
  String? _selectedSortOption;

  void _sortData() {
    overdueList.sort((a,b) {
      final aAmount = double.parse(a.remainingAmount!.toString()) ;
      final bAmount = double.parse(b.remainingAmount!.toString()) ;
      return _sortAscending ? aAmount.compareTo(bAmount) : bAmount.compareTo(aAmount);
    });
  }


  // @override
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance?.addPostFrameCallback((_) {
  //     Future.delayed(const Duration(milliseconds: 100), () {
  //       getOverdue();
  //     });
  //   });
  //   _searchController.addListener(() {
  //     setState(() {
  //       _searchText = _searchController.text;
  //     });
  //   });
  // }

  @override
  void initState() {
    super.initState();

    // 🔹 Add static dummy overdue data
    overdueList = [
      OverdueList(
        postingDate: "2025-09-01",
        dueDate: "2025-09-15",
        documentNo: "DOC001",
        externalDocumentNo: "EXT001",
        totalTDSIncludingSHECESS: 100,
        amount: 500,
        remainingAmount: 300,
        currencyCodeGCode: "INR",
      ),
      OverdueList(
        postingDate: "2025-08-10",
        dueDate: "2025-08-30",
        documentNo: "DOC002",
        externalDocumentNo: "EXT002",
        totalTDSIncludingSHECESS: 50,
        amount: 1000,
        remainingAmount: 750,
        currencyCodeGCode: "USD",
      ),
      OverdueList(
        postingDate: "2025-07-05",
        dueDate: "2025-07-20",
        documentNo: "DOC003",
        externalDocumentNo: "EXT003",
        totalTDSIncludingSHECESS: 200,
        amount: 2000,
        remainingAmount: 1500,
        currencyCodeGCode: "EUR",
      ),
    ];

    // 🔹 Keep search listener
    _searchController.addListener(() {
      setState(() {
        _searchText = _searchController.text;
      });
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [

          Padding(
            padding: EdgeInsets.fromLTRB(15.w, 10.h, 0.w, 8.h),
            // Adjusted padding values
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 45, // Reduced height of the text field
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        contentPadding:
                        const EdgeInsets.symmetric(vertical: 8.0),
                        // Adjusted content padding
                        labelText: 'search'.tr,
                        hintText: 'search'.tr,
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),
                    ),
                  ),
                ),
                PopupMenuButton<String>(
                    icon: Container(
                      padding: EdgeInsets.only(right: 10.0),
                      child: Container(
                          height: 37.h,
                          width: 40.w,
                          decoration: BoxDecoration(
                            border:
                            Border.all(color: Colors.grey.shade600, width: 1.0),
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          child: Icon(Icons.sort)
                      ),
                    ),
                    onSelected: (String value) {
                      setState(() {
                        _selectedSortOption = value;
                        _sortAscending = value == 'Low to High'.tr;
                        _sortData();
                      });
                    },
                    itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                      PopupMenuItem<String>(
                          value: 'Low to High'.tr,
                          child: ListTile (
                            leading: _selectedSortOption == 'Low to High'.tr ? Icon(Icons.check) : SizedBox(),
                            title: Text('Low to High'.tr),
                          )
                      ),
                      PopupMenuItem<String>(
                          value: 'High to Low'.tr,
                          child: ListTile (
                            leading: _selectedSortOption == 'High to Low'.tr ? Icon(Icons.check) : SizedBox(),
                            title: Text('High to Low'.tr),
                          )
                      )
                    ]
                )
              ],
            ),
          ),
          Expanded(
            child: overdueList.isNotEmpty
            ? ListView.builder(
              itemCount: overdueList.length,
              itemBuilder: (context, index) {
                OverdueList overdue = overdueList[index] as OverdueList;
                if (
                overdue.documentNo.toString().contains(_searchText.toString()) ||
                    overdue.externalDocumentNo!.toLowerCase().toString().contains(_searchText.toLowerCase()) ||
                    DateFormat('dd/MM/yyyy').format(DateTime.parse(overdue.postingDate.toString())).contains(_searchText) ||
                    DateFormat('dd/MM/yyyy').format(DateTime.parse(overdue.dueDate.toString())).contains(_searchText) ||
                    overdue.remainingAmount.toString().contains(_searchText.toString())
                ) {
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0,),
                    padding: const EdgeInsets.all(15.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 1,
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                                overdueList[index].documentNo.toString(),
                                style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.appPrimary)),
                            Text(
                                DateFormat('dd/MM/yyyy').format(
                                    DateTime.parse(overdueList[index]
                                        .postingDate
                                        .toString())),
                                style: const TextStyle(fontWeight: FontWeight.bold,color: AppColors.appPrimary)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const DashSeparatorHorizontal(),
                        const SizedBox(height: 8),
                        IntrinsicHeight(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Due Date'.tr,
                                      style:
                                      TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                        DateFormat('dd/MM/yyyy').format(
                                            DateTime.parse(overdueList[index]
                                                .dueDate
                                                .toString()))                                    ),

                                  ],
                                ),
                              ),
                              // const VerticalDivider(
                              //   indent: 3,
                              //   endIndent: 3,
                              //   color: AppColors.verticalDivider,
                              //   thickness: 0.7,
                              // ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      'external_doc_no'.tr,
                                      style:
                                      TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      overdueList[index].externalDocumentNo.toString(),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(color: AppColors.appPrimary),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text('${overdueList[index].remainingAmount.toString()}' ' ' '${overdueList[index].currencyCodeGCode.toString()}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.appPrimary)),

                          ],
                        )
                      ],
                    ),
                  );
                }
                else {
                  return const SizedBox.shrink();
                }
              },
            )
            : Center(
              child: Text(
                'no_record_found'.tr,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            )
          ),
        ],
      ),
    );
  }
}

