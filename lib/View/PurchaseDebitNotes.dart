import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cv_portal/Custom/DashSeparatorHorizontal.dart';
import 'package:cv_portal/Utils/AppColors.dart';
import 'package:cv_portal/api/ApiUtils.dart';
import 'package:cv_portal/models/purchasedebit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/utils.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:excel/excel.dart' as excel;

import '../Common/common_methods.dart';
import '../Utils/StorageKey.dart';
import '../api/ApiMethods.dart';
import '../api/ResponseModel.dart';
import '../models/downloadGet.dart';
import '../models/downloadPost.dart';

import 'dart:io' as io;
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart'; // Add this import


class PurchaseDebitNotesScreen extends StatefulWidget {
  const PurchaseDebitNotesScreen({Key? key}) : super(key: key);

  @override
  State<PurchaseDebitNotesScreen> createState() => PurchaseDebitNotesScreenState();
}

class PurchaseDebitNotesScreenState extends State<PurchaseDebitNotesScreen> {
  TextEditingController _searchController = TextEditingController();

  // ResponseModel responseModel = ResponseModel(statusCode: 0);
  // ApiMethods apiMethods = ApiMethods();
  // GetStorage box = GetStorage();
  // CommonMethods commonMethods = CommonMethods();
  // PurchaseDebitNotes purchaseDebitNotes = PurchaseDebitNotes();
  List<PurchaseDebitList> debitList = <PurchaseDebitList>[];

  // Future getCredit() async {
  //   var accountcod = box.read(StorageKey.acNovCod);
  //   responseModel = await apiMethods.getApi(
  //       ApiUtils.purchaseDebit + accountcod.toString() + "'", "getCredit");
  //   print(responseModel.statusCode);
  //   if (responseModel.statusCode == 200) {
  //     purchaseDebitNotes = PurchaseDebitNotes.fromJson(responseModel.data);
  //     if (purchaseDebitNotes.value!.length > 0 &&
  //         purchaseDebitNotes.value != null) {
  //       setState(() {
  //         debitList
  //             .addAll(purchaseDebitNotes.value as Iterable<PurchaseDebitList>);
  //       });
  //     }
  //   } else {
  //     CommonMethods.showToast('Error'.tr, responseModel.errorMessage ?? "");
  //   }
  // }
  //
  // Future downloadPdfPost(String docNumber) async {
  //   print(docNumber);
  //   try {
  //     var requestBody = {
  //       "reportName": "Posted Purchase Debit Notes",
  //       "reportDocumentNo": docNumber.toString(),
  //     };
  //     DownloadPostResponse downloadPostResponse = DownloadPostResponse();
  //     responseModel = await apiMethods.postApi(
  //         ApiUtils.downloadPost, requestBody, "downloadPdfPost");
  //     if (responseModel.statusCode == 201) {
  //       downloadPostResponse =
  //           DownloadPostResponse.fromJson(responseModel.data);
  //       if (downloadPostResponse.entryNo != null &&
  //           downloadPostResponse.entryNo != "") {
  //         String entryNo = downloadPostResponse.entryNo.toString();
  //         downloadPdfGet(entryNo);
  //       }
  //     } else {
  //       CommonMethods.showToast(
  //           'login error'.tr, responseModel.errorMessage ?? "");
  //     }
  //   } catch (e) {
  //     throw Exception('Failed to make API call: $e');
  //   }
  // }
  //
  // Future downloadPdfGet(String entryNo) async {
  //   try {
  //     DownloadGetResponse downloadGetResponse = DownloadGetResponse();
  //     responseModel = await apiMethods.getApi(
  //         ApiUtils.downloadGet + entryNo, "downloadPdfGet");
  //     if (responseModel.statusCode == 200) {
  //       downloadGetResponse = DownloadGetResponse.fromJson(responseModel.data);
  //       if (downloadGetResponse.value != null &&
  //           downloadGetResponse.value!.isNotEmpty) {
  //         String base64String =
  //             downloadGetResponse.value![0].reportB64GTxt.toString();
  //         String fileName =
  //             downloadGetResponse.value![0].fileNameGTxt.toString();
  //         await downloadFile(fileName, base64String);
  //       }
  //     } else if (responseModel.statusCode == 400) {
  //       CommonMethods.showToast(
  //           'Error'.tr, responseModel.errorMessage ?? "");
  //     } else {
  //       CommonMethods.showToast(
  //           'Error'.tr, responseModel.errorMessage ?? "");
  //     }
  //   } catch (e) {
  //     throw Exception('Failed to make API call: $e');
  //   }
  // }


// Modify downloadFile method to open PDF in PDFView
  Future<void> downloadFile(
      String fileName,
      String base64String,
      ) async {
    try {
      io.Directory savedDir = io.Directory("");

      if (io.Platform.isAndroid) {
        savedDir = io.Directory('/storage/emulated/0/Download');
      } else if (io.Platform.isIOS) {
        io.Directory? directory = await getApplicationDocumentsDirectory();
        String localPath = '${directory!.path}${io.Platform.pathSeparator}';
        savedDir = io.Directory(localPath);
      }

      bool hasExisted = await savedDir.exists();
      if (!hasExisted) {
        savedDir.create();
      }
      var path = savedDir.path;
      Uint8List bytes = base64.decode(base64String);
      String dir = path;

      io.File file = io.File("$dir/$fileName");

      await file.writeAsBytes(bytes);

      // Once the file is downloaded, open it using PDFView
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(
              title: Text(fileName), // Display file name in the app bar
            ),
            body: PDFView(
              filePath: file.path,
            ),
          ),
        ),
      );

      CommonMethods.showToast(
        'Success'.tr,
        'File Downloaded successfully'.tr,
        color: AppColors.appGreen,
      );
    } catch (e) {
      CommonMethods.showToast(
        'Something went wrong'.tr,
        'Something went wrong'.tr,
      );
    }
  }


  List<List<dynamic>> jsonToExcel(List<PurchaseDebitList> data) {
    List<List<dynamic>> excelData = [];
    excelData.add([
      'Posting Date',
      'Credit Memo No',
      'Vendor Credit Memo No',
      'Reason',
      'Description',
      'Qty',
      'UOM',
      'Unit Cost',
      'Amount',
      'GST amount',
      'Net Amount',
      'Currency Code'
    ]);
    data.forEach((item) {
      excelData.add([
        DateFormat('dd/MM/yyyy')
            .format(DateTime.parse(item.postingDate.toString())),
        item.documentNo.toString(),
        item.vendorCreditMemoNoGCode.toString(),
        item.reasonDescGTxt.toString(),
        item.description.toString(),
        item.quantity.toString(),
        item.uom.toString(),
        item.unitcost.toString(),
        item.amount.toString(),
        item.gstAmountGDec.toString(),
        item.netamountGDec.toString(),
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
            sheet
                ?.cell(excel.CellIndex.indexByColumnRow(
                    columnIndex: j, rowIndex: i))
                ?.value = excel.TextCellValue(excelData[i][j] as String);
          } else {
            sheet
                ?.cell(excel.CellIndex.indexByColumnRow(
                    columnIndex: j, rowIndex: i))
                ?.value = excelData[i][j];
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
      final excelFile = File('${dir}/purchase_debitnotes.xlsx');
      await excelFile.writeAsBytes(excelDataList!);
      CommonMethods.showToast('Success'.tr, 'Excel Downloaded successfully'.tr,
          color: AppColors.appGreen);
    } catch (e) {
      CommonMethods.showToast('Failed'.tr, 'Export Excel failed'.tr);
    }
  }

  void exportToExcel() {
    List<List<dynamic>> excelData = jsonToExcel(debitList);
    generateExcel(excelData);
  }

  String _searchText = '';
  bool _sortAscending = true;
  String? _selectedSortOption;

  void _sortData() {
    debitList.sort((a, b) {
      final aDescription = a.description ?? '';
      final bDescription = b.description ?? '';
      return _sortAscending
          ? aDescription.compareTo(bDescription)
          : bDescription.compareTo(aDescription);
    });
  }

  // @override
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance?.addPostFrameCallback((_) {
  //     Future.delayed(const Duration(milliseconds: 100), () {
  //       getCredit();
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

    // 🔹 Static dummy debit notes data
    debitList = [
      PurchaseDebitList(
        postingDate: DateTime.now().toString(),
        documentNo: "DN1001",
        vendorCreditMemoNoGCode: "VCM123",
        reasonDescGTxt: "Rate difference",
        description: "Purchase of raw materials",
        quantity: 50,
        uom: "PCS",
        unitcost: 100,
        amount: 5000,
        gstAmountGDec: 900,
        netamountGDec: 5900,
        currencyCodeGCode: "INR",
      ),
      PurchaseDebitList(
        postingDate: DateTime.now().subtract(Duration(days: 3)).toString(),
        documentNo: "DN1002",
        vendorCreditMemoNoGCode: "VCM124",
        reasonDescGTxt: "Quality issue",
        description: "Spare parts return",
        quantity: 20,
        uom: "BOX",
        unitcost: 200,
        amount: 4000,
        gstAmountGDec: 720,
        netamountGDec: 4720,
        currencyCodeGCode: "INR",
      ),
    ];

    setState(() {});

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
                        contentPadding: const EdgeInsets.symmetric(vertical: 8.0), // Adjusted content padding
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
                            border: Border.all(
                                color: Colors.grey.shade600, width: 1.0),
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          child: Icon(Icons.sort)),
                    ),
                    onSelected: (String value) {
                      setState(() {
                        _selectedSortOption = value;
                        _sortAscending = value == 'a_to_z'.tr;
                        _sortData();
                      });
                    },
                    itemBuilder: (BuildContext context) =>
                        <PopupMenuEntry<String>>[
                          PopupMenuItem<String>(
                              value: 'A to Z',
                              child: ListTile(
                                leading: _selectedSortOption == 'a_to_z'.tr
                                    ? Icon(Icons.check)
                                    : SizedBox(),
                                title: Text('a_to_z'.tr),
                              )),
                          PopupMenuItem<String>(
                              value: 'z_to_a'.tr,
                              child: ListTile(
                                leading: _selectedSortOption == 'z_to_a'.tr
                                    ? Icon(Icons.check)
                                    : SizedBox(),
                                title: Text('z_to_a'.tr),
                              ))
                        ])
              ],
            ),
          ),
          Expanded(
              child: debitList.isNotEmpty
                  ? ListView.builder(
                      itemCount: debitList.length,
                      itemBuilder: (context, index) {
                        PurchaseDebitList credit =
                            debitList[index] as PurchaseDebitList;
                        if (credit.documentNo!
                                .toLowerCase()
                                .toString()
                                .contains(_searchText.toLowerCase()) ||
                            credit.uom!
                                .toLowerCase()
                                .toString()
                                .contains(_searchText.toString()) ||
                            DateFormat('dd/MM/yyyy')
                                .format(DateTime.parse(
                                    credit.postingDate.toString()))
                                .contains(_searchText) ||
                            credit.description!
                                .toLowerCase()
                                .toString()
                                .contains(_searchText.toLowerCase()) ||
                            credit.quantity
                                .toString()
                                .contains(_searchText.toString()) ||
                            credit.netamountGDec
                                .toString()
                                .contains(_searchText.toString()) ||
                            credit.vendorCreditMemoNoGCode!
                                .toLowerCase()
                                .toString()
                                .contains(_searchText.toLowerCase())) {
                          return Container(
                            margin: const EdgeInsets.symmetric(
                                vertical: 10.0, horizontal: 20.0),
                            padding: const EdgeInsets.all(15.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10.0),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  // Set shadow color
                                  spreadRadius: 1,
                                  blurRadius: 4,
                                  offset: const Offset(
                                      0, 2), // changes position of shadow
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                        debitList[index].documentNo.toString(),
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.appPrimary)),
                                    Text(
                                        DateFormat('dd/MM/yyyy')
                                            .format(DateTime.parse(
                                          debitList[index]
                                              .postingDate
                                              .toString(),
                                        )),
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.appPrimary)),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                const DashSeparatorHorizontal(),
                                const SizedBox(height: 8),
                                IntrinsicHeight(
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Vendor Credit Memo No',
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            Text(
                                              debitList[index]
                                                  .vendorCreditMemoNoGCode
                                                  .toString(),
                                            ),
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
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              children: [
                                                 Text(
                                                  'qty'.tr,
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                                Text(
                                                  debitList[index]
                                                      .quantity
                                                      .toString(),
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              height: 4,
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              children: [
                                                Text(
                                                  'uom'.tr,
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                                Text(
                                                  debitList[index]
                                                      .uom
                                                      .toString(),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                     Text('description'.tr,
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold)),
                                    Expanded(
                                      child: Text(
                                        debitList[index]
                                            .description
                                            .toString(),
                                      ),
                                    ),
                                  ],
                                ),
                                const Divider(color: AppColors.appPrimary),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Amount: '.tr,
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold)),
                                    Text(
                                        '${debitList[index].netamountGDec.toString()}'
                                        ' '
                                        '${debitList[index].currencyCodeGCode.toString()}',
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.appPrimary)),
                                    Spacer(),
                                    GestureDetector(
                                        onTap: () async {
                                          // await downloadPdfPost(
                                          //     debitList[index]
                                          //         .documentNo
                                          //         .toString());
                                        },
                                        child: Icon(
                                          Icons.download,
                                          color: AppColors.appPrimary,
                                          size: 21.sp,
                                        ))
                                  ],
                                )
                              ],
                            ),
                          );
                        } else {
                          return const SizedBox.shrink();
                        }
                      },
                    )
                  :  Center(
                      child: Text(
                        'no_record_found'.tr,
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w500),
                      ),
                    )),
        ],
      ),
    );
  }
}
