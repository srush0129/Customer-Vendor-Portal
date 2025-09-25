import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:io' as io;
import 'dart:typed_data';
import 'package:excel/excel.dart' as excel;
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:cv_portal/Custom/DashSeparatorHorizontal.dart';
import 'package:cv_portal/Utils/AppColors.dart';
import 'package:cv_portal/api/ApiMethods.dart';
import 'package:cv_portal/api/ResponseModel.dart';
import 'package:cv_portal/models/invoiceresponse.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/utils.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';

import '../Common/common_methods.dart';
import '../Utils/StorageKey.dart';
import '../api/ApiUtils.dart';
import '../models/downloadGet.dart';
import '../models/downloadPost.dart';

class PurchaseInvoicesScreen extends StatefulWidget {
  const PurchaseInvoicesScreen({Key? key}) : super(key: key);

  @override
  State<PurchaseInvoicesScreen> createState() => PurchaseInvoicesScreenState();
}

class PurchaseInvoicesScreenState extends State<PurchaseInvoicesScreen> {
  TextEditingController _searchController = TextEditingController();

  ResponseModel responseModel = ResponseModel(statusCode: 0);
  ApiMethods apiMethods = ApiMethods();
  GetStorage box = GetStorage();
  CommonMethods commonMethods = CommonMethods();
  InvoiceResponse invoiceResponse = InvoiceResponse();
  List<InvoiceResponseList> invoiceList = <InvoiceResponseList>[];

  // Future getInvoiceList() async {
  //   var accountcod = box.read(StorageKey.acNovCod);
  //   responseModel = await apiMethods.getApi(
  //       ApiUtils.purchaseInvoice + accountcod.toString() + "'", "getInvoiceList");
  //   print(responseModel.statusCode);
  //   if (responseModel.statusCode == 200) {
  //     invoiceResponse = InvoiceResponse.fromJson(responseModel.data);
  //     if (invoiceResponse.value!.length > 0 && invoiceResponse.value != null) {
  //       setState(() {
  //         invoiceList
  //             .addAll(invoiceResponse.value as Iterable<InvoiceResponseList>);
  //       });
  //     } else {
  //       CommonMethods.showToast("Error", responseModel.errorMessage ?? "");
  //     }
  //   }
  // }
  //
  // Future downloadPdfPost(String docNumber) async {
  //   print(docNumber);
  //   try {
  //     var requestBody = {
  //       "reportName": "Posted Purchase Invoice",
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
  //           'Error'.tr, responseModel.errorMessage ?? "");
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

  Future getPermission(
      String fileName,
      String base64String,
      ) async {
    try {
      if (io.Platform.isAndroid) {
        PermissionStatus permission =
        await Permission.manageExternalStorage.request();

        if (permission.isGranted) {
          await downloadFile(fileName, base64String);
        } else {
          CommonMethods.showToast('Permission Denied!'.tr,
              'App needs storage permission to download the file'.tr);
        }
      } else {
        await downloadFile(fileName, base64String);
      }
    } catch (err) {
      CommonMethods.showToast(
          'Something went wrong'.tr, 'Please check your internet connection'.tr);
    }
  }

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

  List<List<dynamic>> jsonToExcel(List<InvoiceResponseList> data) {
    List<List<dynamic>> excelData = [];
    excelData.add([
      'Posting Date',
      'Due Date',
      'Vendor Invoice No',
      'Invoice no',
      'Order no',
      'Purchaser Name',
      'Payment Terms',
      'Description',
      'Qty',
      'Unit cost',
      'Line Discount%',
      'Line Amount',
      'Invoice Discount Amount'
      'Amount',
      'GST Amount',
      'TDS Amount',
      'Net Amount',
      'Currency Code'
    ]);
    data.forEach((item) {
      excelData.add([
        DateFormat('dd/MM/yyyy')
            .format(DateTime.parse(item.postingDate.toString())),
        DateFormat('dd/MM/yyyy')
            .format(DateTime.parse(item.dueDateGDate.toString())),
        item.vendorInvoiceNoGDec.toString(),
        item.orderNo.toString(),
        item.purchaserDescGTxt.toString(),
        item.paymentTermsDescGTxt.toString(),
        item.description.toString(),
        item.quantity.toString(),
        item.unitcost.toString(),
        item.lineDiscount.toString(),
        item.lineAmount.toString(),
        item.invDiscountAmount.toString(),
        item.amount.toString(),
        item.gSTAmountGDec.toString(),
        item.tDSAmountGDec.toString(),
        item.netAmountGDec.toString(),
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
      final excelFile = File('${dir}/purchase_invoice.xlsx');
      await excelFile.writeAsBytes(excelDataList!);
      CommonMethods.showToast('Success'.tr, 'Excel Downloaded successfully'.tr,
          color: AppColors.appGreen);
    } catch (e) {
      CommonMethods.showToast('Failed'.tr, 'Export Excel failed'.tr);
    }
  }

  void exportToExcel() {
    List<List<dynamic>> excelData = jsonToExcel(invoiceList);
    generateExcel(excelData);
  }

  String _searchText = '';
  bool _sortAscending = true;
  String? _selectedSortOption;

  void _sortData() {
    invoiceList.sort((a, b) {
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
  //       getInvoiceList();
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

    // 🔹 Static dummy invoice data
    invoiceList = [
      InvoiceResponseList(
        postingDate: DateTime.now().toString(),
        dueDateGDate: DateTime.now().add(Duration(days: 30)).toString(),
        documentNo: "PI1001",
        vendorInvoiceNoGDec: "VIN123",
        orderNo: "ORD1001",
        purchaserDescGTxt: "John Doe",
        paymentTermsDescGTxt: "30 Days",
        description: "Purchase of office supplies",
        quantity: 10,
        uom: "PCS",
        unitcost: 150,
        lineDiscount: 10,
        lineAmount: 1500,
        invDiscountAmount: 50,
        amount: 1450,
        gSTAmountGDec: 261,
        tDSAmountGDec: 0,
        netAmountGDec: 1711,
        currencyCodeGCode: "INR",
      ),
      InvoiceResponseList(
        postingDate: DateTime.now().subtract(Duration(days: 5)).toString(),
        dueDateGDate: DateTime.now().add(Duration(days: 25)).toString(),
        documentNo: "PI1002",
        vendorInvoiceNoGDec: "VIN124",
        orderNo: "ORD1002",
        purchaserDescGTxt: "Jane Smith",
        paymentTermsDescGTxt: "45 Days",
        description: "Purchase of hardware parts",
        quantity: 5,
        uom: "BOX",
        unitcost: 500,
        lineDiscount: 0,
        lineAmount: 2500,
        invDiscountAmount: 0,
        amount: 2500,
        gSTAmountGDec: 450,
        tDSAmountGDec: 0,
        netAmountGDec: 2950,
        currencyCodeGCode: "INR",
      ),
    ];

    // Update UI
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
                    height: 45, // Set height of the text field
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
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
                        _sortAscending = value == 'A to Z';
                        _sortData();
                      });
                    },
                    itemBuilder: (BuildContext context) =>
                        <PopupMenuEntry<String>>[
                          PopupMenuItem<String>(
                              value: 'a_to_z'.tr,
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
                        ]) // Increased space between search bar and dropdown menu
              ],
            ),
          ),
          Expanded(
              child: invoiceList.isNotEmpty
                  ? ListView.builder(
                      itemCount: invoiceList.length,
                      itemBuilder: (context, index) {
                        InvoiceResponseList invoice =
                            invoiceList[index] as InvoiceResponseList;
                        if (invoice.uom!
                                .toLowerCase()
                                .toString()
                                .contains(_searchText.toLowerCase()) ||
                            invoice.documentNo!
                                .toLowerCase()
                                .toString()
                                .contains(_searchText.toLowerCase()) ||
                            invoice.vendorInvoiceNoGDec
                                .toString()
                                .contains(_searchText.toString()) ||
                            invoice.description!
                                .toLowerCase()
                                .toString()
                                .contains(_searchText.toLowerCase()) ||
                            invoice.description!
                                .toUpperCase()
                                .toString()
                                .contains(_searchText.toUpperCase()) ||
                            invoice.netAmountGDec!
                                .toString()
                                .contains(_searchText.toString()) ||
                            invoice.quantity
                                .toString()
                                .contains(_searchText.toString()) ||
                            DateFormat('dd/MM/yyyy')
                                .format(DateTime.parse(
                                    invoice.postingDate.toString()))
                                .contains(_searchText)) {
                          return Container(
                            margin: const EdgeInsets.symmetric(
                              vertical: 10.0,
                              horizontal: 20.0,
                            ),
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                        invoiceList[index]
                                            .documentNo
                                            .toString(),
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.appPrimary)),
                                    Text(
                                        DateFormat('dd/MM/yyyy')
                                            .format(DateTime.parse(
                                          invoiceList[index]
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
                                             'Vendor Invoice No'.tr ,
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            Text(
                                              invoiceList[index]
                                                  .vendorInvoiceNoGDec
                                                  .toString(),
                                            ),
                                            const SizedBox(
                                              height: 4,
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
                                                  invoiceList[index]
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
                                                  invoiceList[index]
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
                                        invoiceList[index]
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
                                        '${invoiceList[index].netAmountGDec}'
                                        ' '
                                        '${invoiceList[index].currencyCodeGCode.toString()}',
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.appPrimary)),
                                    Spacer(),
                                    GestureDetector(
                                        onTap: () async {
                                          // await downloadPdfPost(
                                          //   invoiceList[index]
                                          //       .documentNo
                                          //       .toString(),
                                          // );
                                        },
                                        child: Icon(
                                          Icons.download,
                                          color: AppColors.appPrimary,
                                          size: 21.sp,
                                        )),]
                                )
                              ],
                            ),
                          );
                        } else {
                          return const SizedBox.shrink();
                        }
                      },
                    )
                  : Center(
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
