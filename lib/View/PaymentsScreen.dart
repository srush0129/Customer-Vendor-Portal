import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:excel/excel.dart' as excel;

import 'package:cv_portal/Custom/DashSeparatorHorizontal.dart';
import 'package:cv_portal/Utils/AppColors.dart';
import 'package:cv_portal/api/ApiUtils.dart';
import 'package:cv_portal/models/payments.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/utils.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';

import '../Common/common_methods.dart';
import '../Utils/StorageKey.dart';
import '../api/ApiMethods.dart';
import '../api/ResponseModel.dart';

import '../models/downloadGet.dart';
import '../models/downloadPost.dart';

import 'dart:io' as io;
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart'; // Add this import


class PaymentsScreen extends StatefulWidget {
  const PaymentsScreen({Key? key}) : super(key: key);

  @override
  State<PaymentsScreen> createState() => PaymentsScreenState();
}

class PaymentsScreenState extends State<PaymentsScreen> {
  TextEditingController _searchController = TextEditingController();

  // ResponseModel responseModel = ResponseModel(statusCode: 0);
  // ApiMethods apiMethods = ApiMethods();
  // GetStorage box = GetStorage();
  CommonMethods commonMethods = CommonMethods();
  // Payments payments = Payments();
  List<PaymentsList> paymentsList = <PaymentsList>[];

  // Future getPayments() async {
  //   var accountcod = box.read(StorageKey.acNovCod);
  //   responseModel = await apiMethods.getApi(ApiUtils.payments + accountcod.toString() + "'", "getPayments");
  //   if(responseModel.statusCode == 200) {
  //     payments = Payments.fromJson(responseModel.data);
  //     if(payments.value!.length > 0 && payments.value != null) {
  //       setState(() {
  //         paymentsList.addAll(payments.value as Iterable<PaymentsList>);
  //       });
  //     }
  //   } else {
  //     CommonMethods.showToast('Error'.tr, responseModel.errorMessage ?? "");
  //   }
  // }

  // Future downloadPdfPost(String docNumber) async {
  //   print(docNumber);
  //   try {
  //     var requestBody = {
  //       "reportName": "Customer Payments",
  //       "reportDocumentNo": docNumber.toString(),
  //     };
  //     DownloadPostResponse downloadPostResponse = DownloadPostResponse();
  //     responseModel = await apiMethods.postApi(ApiUtils.downloadPost, requestBody, "downloadPdfPost");
  //     if(responseModel.statusCode == 201) {
  //       downloadPostResponse = DownloadPostResponse.fromJson(responseModel.data);
  //       if(downloadPostResponse.entryNo != null && downloadPostResponse.entryNo != "") {
  //         String entryNo = downloadPostResponse.entryNo.toString();
  //         downloadPdfGet(entryNo);
  //       }
  //     } else {
  //       CommonMethods.showToast('Error'.tr, responseModel.errorMessage ?? "");
  //     }
  //   } catch (e) {
  //     throw Exception('Failed to make API call: $e');
  //   }
  // }

  Future<void> downloadPdfPost(String docNumber) async {
    // 🔹 Create dummy PDF content as Base64
    String fileName = "$docNumber.pdf";
    String base64String = base64.encode(utf8.encode("Dummy PDF content for $docNumber"));

    await downloadFile(fileName, base64String);
  }


  // Future downloadPdfGet(String entryNo) async {
  //   try {
  //     DownloadGetResponse downloadGetResponse = DownloadGetResponse();
  //     responseModel = await apiMethods.getApi(ApiUtils.downloadGet + entryNo , "downloadPdfGet");
  //     if (responseModel.statusCode == 200) {
  //       downloadGetResponse = DownloadGetResponse.fromJson(responseModel.data);
  //       if (downloadGetResponse.value != null && downloadGetResponse.value!.isNotEmpty) {
  //         String base64String = downloadGetResponse.value![0].reportB64GTxt.toString();
  //         String fileName = downloadGetResponse.value![0].fileNameGTxt.toString();
  //         await downloadFile(fileName, base64String);
  //       }
  //     } else if (responseModel.statusCode == 400) {
  //       CommonMethods.showToast('Error'.tr, responseModel.errorMessage ?? "");
  //     } else {
  //       CommonMethods.showToast('Error.tr', responseModel.errorMessage ?? "");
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

  List<List<dynamic>> jsonToExcel(List<PaymentsList> data) {
    List<List<dynamic>> excelData = [];
    excelData.add([
     'Payment Date',
      'Payment Document No',
      'External Document no',
      'Payment Reference No',
      'Cheque No',
      'Cheque Date',
      'TDS Amount',
      'Total Amount',
      'Currency Code'
    ]);
    data.forEach((item) {
      excelData.add([
        DateFormat('dd/MM/yyyy').format(DateTime.parse(item.postingDate.toString())),
        item.documentNo.toString(),
        item.externalDocumentNo.toString(),
        item.paymentReference.toString(),
        item.checkNoGCode.toString(),
        item.totalTDSIncludingSHECESS.toString(),
        item.amount.toString(),
        item.currencyCode.toString(),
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
      final excelFile = File('${dir}/payments.xlsx');
      await excelFile.writeAsBytes(excelDataList!);
      CommonMethods.showToast('Success'.tr, 'Excel Downloaded successfully'.tr, color: AppColors.appGreen);
    } catch (e) {
      CommonMethods.showToast('Failed'.tr, 'Export Excel failed'.tr);
    }
  }

  void exportToExcel() {
    List<List<dynamic>> excelData = jsonToExcel(paymentsList);
    generateExcel(excelData);
  }

  String _searchText = '';
  String getFormattedDateCheckDate(String checkDate) {
    try {
      DateTime parsedDate = DateFormat('MM/dd/yyyy').parseStrict(checkDate);
      return DateFormat('dd/MM/yy').format(parsedDate);
    } catch (FormatException) {
      return checkDate;
    }
  }


  // @override
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance?.addPostFrameCallback((_) {
  //     Future.delayed(const Duration(milliseconds: 100), () {
  //       getPayments();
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

    // 🔹 Static dummy payment data
    paymentsList = [
      PaymentsList(
        postingDate: "2025-09-01",
        documentNo: "PAY001",
        externalDocumentNo: "EXT-PAY-001",
        paymentReference: "REF123",
        checkNoGCode: "CHQ12345",
        cehckDateGDate: "09/05/2025", // MM/dd/yyyy (for your getFormattedDateCheckDate method)
        totalTDSIncludingSHECESS: 100,
        amount: 5000,
        currencyCode: "INR",
      ),
      PaymentsList(
        postingDate: "2025-08-15",
        documentNo: "PAY002",
        externalDocumentNo: "EXT-PAY-002",
        paymentReference: "REF456",
        checkNoGCode: "CHQ67890",
        cehckDateGDate: "08/20/2025",
        totalTDSIncludingSHECESS: 50,
        amount: 3200,
        currencyCode: "USD",
      ),
      PaymentsList(
        postingDate: "2025-07-10",
        documentNo: "PAY003",
        externalDocumentNo: "EXT-PAY-003",
        paymentReference: "REF789",
        checkNoGCode: "CHQ11122",
        cehckDateGDate: "07/15/2025",
        totalTDSIncludingSHECESS: 200,
        amount: 7500,
        currencyCode: "EUR",
      ),
    ];

    _searchController.addListener(() {
      setState(() {
        _searchText = _searchController.text;
      });
    });
  }

  bool _sortAscending = true;
  String? _selectedSortOption;

  void _sortData() {
    paymentsList.sort((a,b) {
      final aAmount = double.parse(a.amount!.toString()) ;
      final bAmount = double.parse(b.amount!.toString()) ;
      return _sortAscending ? aAmount.compareTo(bAmount) : bAmount.compareTo(aAmount);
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
                            title:Text('High to Low'.tr),
                          )
                      )
                    ]
                )
              ],
            ),
          ),
          Expanded(
            child: paymentsList.isNotEmpty
                ? ListView.builder(
              itemCount: paymentsList.length,
              itemBuilder: (context, index) {
                PaymentsList payment = paymentsList[index] as PaymentsList;
                if (
                payment.documentNo!.toLowerCase().toString().contains(_searchText.toLowerCase()) ||
                    DateFormat('dd/MM/yyyy').format(DateTime.parse(payment.postingDate.toString())).contains(_searchText.toString()) ||
                    payment.checkNoGCode!.toLowerCase().toString().contains(_searchText.toLowerCase()) ||
                    payment.amount.toString().contains(_searchText.toString())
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
                                paymentsList[index].documentNo.toString(),
                                style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.appPrimary)),
                            Text(
                                DateFormat('dd/MM/yyyy').format(DateTime.parse(paymentsList[index].postingDate.toString())),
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
                                      'cheque_no'.tr,
                                      style:
                                      TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      paymentsList[index].checkNoGCode.toString(),
                                    ),

                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [

                                    Text(
                                      'cheque_date'.tr,
                                      style:
                                      TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                        getFormattedDateCheckDate(paymentsList[index].cehckDateGDate.toString())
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
                            Text('Amount: '.tr,
                                style: TextStyle(
                                    fontWeight: FontWeight.bold)),
                            Text('${paymentsList[index].amount.toString()}' ' ' '${paymentsList[index].currencyCode.toString()}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.appPrimary)),
                            Spacer(),
                            GestureDetector(
                                onTap: () async {
                                  await downloadPdfPost(paymentsList[index].documentNo.toString(),);
                                },
                                child: Icon(
                                  Icons.download,
                                  color: AppColors.appPrimary,
                                  size: 21.sp,
                                ))
                          ],
                        )                 ],
                    ),
                  );
                }
                else {
                  return  SizedBox.shrink();
                }
              },
            )
            : Center(
              child: Text(
                'no_record_found'.tr,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            )
          ),
        ],
      ),
    );
  }
}

