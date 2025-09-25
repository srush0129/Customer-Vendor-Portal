import 'dart:async';
import 'dart:convert';
import 'dart:io' as io;
import 'dart:io';

import 'dart:typed_data';

import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:cv_portal/Custom/DashSeparatorHorizontal.dart';
import 'package:cv_portal/Utils/AppColors.dart';
import 'package:cv_portal/Utils/StorageKey.dart';
import 'package:cv_portal/api/ApiUtils.dart';
import 'package:cv_portal/models/purchasereceipt.dart';
import 'package:excel/excel.dart' as excel;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/utils.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';

import '../Common/common_methods.dart';
import '../api/ApiMethods.dart';
import '../api/ResponseModel.dart';
import '../models/downloadGet.dart';
import '../models/downloadPost.dart';

class PurchaseReceiptsScreen extends StatefulWidget {
  const PurchaseReceiptsScreen({Key? key}) : super(key: key);

  @override
  State<PurchaseReceiptsScreen> createState() => PurchaseReceiptsScreenState();
}

// class PurchaseReceiptsScreenState extends State<PurchaseReceiptsScreen> {
//   TextEditingController _searchController = TextEditingController();
//
//   ResponseModel responseModel = ResponseModel(statusCode: 0);
//   ApiMethods apiMethods = ApiMethods();
//   GetStorage box = GetStorage();
//   CommonMethods commonMethods = CommonMethods();
//   List<PurchaseReceiptList> purchaseReceiptList = <PurchaseReceiptList>[];
//
//   Future getPurchaseReceipt() async {
//     var accountcod = box.read(StorageKey.acNovCod);
//     responseModel = await apiMethods.getApi(
//         ApiUtils.purchaseReceipt + accountcod + "'", "getPurchaseReceipt");
//     if(responseModel.statusCode == 200) {
//       if (responseModel.data.length > 0 && responseModel.data != null) {
//         for (var purchaseReceiptdata in responseModel.data["value"]) {
//           setState(() {
//             purchaseReceiptList.add(PurchaseReceiptList.fromJson(purchaseReceiptdata));
//           });
//         }
//       }
//     } else {
//       CommonMethods.showToast("Error", responseModel.errorMessage ?? "");
//     }
//   }
//
//   Future downloadPdfPost(String docNumber) async {
//     try {
//       var requestBody = {
//         "reportName": "Posted Purchase Receipt",
//         "reportDocumentNo": docNumber.toString(),
//       };
//       DownloadPostResponse downloadPostResponse = DownloadPostResponse();
//       responseModel = await apiMethods.postApi(
//           ApiUtils.downloadPost, requestBody, "downloadPdfPost");
//       if (responseModel.statusCode == 201) {
//         downloadPostResponse =
//             DownloadPostResponse.fromJson(responseModel.data);
//         if (downloadPostResponse.entryNo != null &&
//             downloadPostResponse.entryNo != "") {
//           String entryNo = downloadPostResponse.entryNo.toString();
//           downloadPdfGet(entryNo);
//         }
//       } else {
//         CommonMethods.showToast('Error'.tr, responseModel.errorMessage ?? "");
//       }
//     } catch (e) {
//       throw Exception('Failed to make API call: $e');
//     }
//   }
//
//   Future downloadPdfGet(String entryNo) async {
//     try {
//       DownloadGetResponse downloadGetResponse = DownloadGetResponse();
//       responseModel = await apiMethods.getApi(
//           ApiUtils.downloadGet + entryNo, "downloadPdfGet");
//       if (responseModel.statusCode == 200) {
//         downloadGetResponse = DownloadGetResponse.fromJson(responseModel.data);
//         if (downloadGetResponse.value != null &&
//             downloadGetResponse.value!.isNotEmpty) {
//           String base64String =
//               downloadGetResponse.value![0].reportB64GTxt.toString();
//           String fileName =
//               downloadGetResponse.value![0].fileNameGTxt.toString();
//           await getPermission(fileName, base64String);
//         }
//       } else if (responseModel.statusCode == 400) {
//         CommonMethods.showToast('Error'.tr, responseModel.errorMessage ?? "");
//       } else {
//         CommonMethods.showToast('Error'.tr, responseModel.errorMessage ?? "");
//       }
//     } catch (e) {
//       throw Exception('Failed to make API call: $e');
//     }
//   }
//   Future getPermission(
//       String fileName,
//       String base64String,
//       ) async {
//     try {
//       if (io.Platform.isAndroid) {
//         PermissionStatus permission =
//         await Permission.manageExternalStorage.request();
//
//         if (permission.isGranted) {
//           await downloadFile(fileName, base64String);
//         } else {
//           CommonMethods.showToast('Permission Denied!'.tr,
//               'App needs storage permission to download the file'.tr);
//         }
//       } else {
//         await downloadFile(fileName, base64String);
//       }
//     } catch (err) {
//       CommonMethods.showToast(
//           'Something went wrong'.tr, 'Please check your internet connection'.tr);
//     }
//   }
//
//   Future<void> downloadFile(
//       String fileName,
//       String base64String,
//       ) async {
//     try {
//       io.Directory savedDir = io.Directory("");
//
//       if (io.Platform.isAndroid) {
//         savedDir = io.Directory('/storage/emulated/0/Download');
//       } else if (io.Platform.isIOS) {
//         io.Directory? directory = await getApplicationDocumentsDirectory();
//         String localPath = '${directory!.path}${io.Platform.pathSeparator}';
//         savedDir = io.Directory(localPath);
//       }
//
//       bool hasExisted = await savedDir.exists();
//       if (!hasExisted) {
//         savedDir.create();
//       }
//       var path = savedDir.path;
//       Uint8List bytes = base64.decode(base64String);
//       String dir = path;
//
//       io.File file = io.File("$dir/$fileName");
//
//       await file.writeAsBytes(bytes);
//
//       // Once the file is downloaded, open it using PDFView
//       Navigator.of(context).push(
//         MaterialPageRoute(
//           builder: (context) => Scaffold(
//             appBar: AppBar(
//               title: Text(fileName), // Display file name in the app bar
//             ),
//             body: PDFView(
//               filePath: file.path,
//             ),
//           ),
//         ),
//       );
//
//       CommonMethods.showToast(
//         'Success'.tr,
//         'File Downloaded successfully'.tr,
//         color: AppColors.appGreen,
//       );
//     } catch (e) {
//       CommonMethods.showToast(
//         'Something went wrong'.tr,
//         'Something went wrong'.tr,
//       );
//     }
//   }
//
//   List<List<dynamic>> jsonToExcel(List<PurchaseReceiptList> data) {
//     List<List<dynamic>> excelData = [];
//     excelData.add([
//       'GRN Date',
//       'GRN No',
//       'Shipment No',
//       'Description',
//       'QTY',
//       'UOM'
//     ]);
//     data.forEach((item) {
//       excelData.add([
//         DateFormat('dd/MM/yyyy').format(DateTime.parse(item.postingDate.toString())),
//         item.documentNo.toString(),
//         item.shipmentNoGCode.toString(),
//         item.description.toString(),
//         item.quantity.toString(),
//         item.uom.toString(),
//
//       ]);
//     });
//     return excelData;
//   }
//
//   Future generateExcel(List<List<dynamic>> excelData) async {
//     try {
//       var excel1 = excel.Excel.createExcel();
//       var sheet = excel1['Sheet1'];
//       for (int i = 0; i < excelData.length; i++) {
//         for (int j = 0; j < excelData[i].length; j++) {
//           if (excelData[i][j] is String) {
//             sheet
//                 ?.cell(excel.CellIndex.indexByColumnRow(
//                     columnIndex: j, rowIndex: i))
//                 ?.value = excel.TextCellValue(excelData[i][j] as String);
//           } else {
//             sheet
//                 ?.cell(excel.CellIndex.indexByColumnRow(
//                     columnIndex: j, rowIndex: i))
//                 ?.value = excelData[i][j];
//           }
//         }
//       }
//
//       Directory savedDir = Directory("");
//
//       if (Platform.isAndroid) {
//         savedDir = Directory('/storage/emulated/0/Download');
//       } else if (Platform.isIOS) {
//         Directory? directory = await getApplicationDocumentsDirectory();
//         String localPath = '${directory!.path}${Platform.pathSeparator}';
//         savedDir = Directory(localPath);
//       }
//
//       bool hasExisted = await savedDir.exists();
//       if (!hasExisted) {
//         savedDir.create();
//       }
//       var path = savedDir.path;
//       String dir = path;
//
//       List<int>? excelDataList = excel1.encode();
//       final excelFile = File('${dir}/purchase_receipt.xlsx');
//       await excelFile.writeAsBytes(excelDataList!);
//       CommonMethods.showToast("Success", "Excel Downloaded successfully.",
//           color: AppColors.appGreen);
//     } catch (e) {
//       CommonMethods.showToast("Failed", "Export Excel failed");
//     }
//   }
//
//   void exportToExcel() {
//     List<List<dynamic>> excelData = jsonToExcel(purchaseReceiptList);
//     generateExcel(excelData);
//   }
//
//   String _searchText = '';
//
//   @override
//   void initState() {
//     WidgetsBinding.instance?.addPostFrameCallback((_) {
//       Future.delayed(const Duration(milliseconds: 100), () {
//         getPurchaseReceipt();
//       });
//     });
//     super.initState();
//     _searchController.addListener(() {
//       setState(() {
//         _searchText = _searchController.text;
//       });
//     });
//   }
//
//   final FocusNode _searchFocusNode = FocusNode();
//
//   bool _sortAscending = true;
//   String? _selectedSortOption;
//
//   void _sortData() {
//     purchaseReceiptList.sort((a, b) {
//       final aDescription = a.description ?? '';
//       final bDescription = b.description ?? '';
//       return _sortAscending
//           ? aDescription.compareTo(bDescription)
//           : bDescription.compareTo(aDescription);
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//
//           Padding(
//             padding: EdgeInsets.fromLTRB(15.w, 10.h, 0.w, 8.h),
//             // Adjusted padding values
//             child: Row(
//               children: [
//                 Expanded(
//                   child: Container(
//                     height: 45, // Reduced height of the text field
//                     child: TextField(
//                       controller: _searchController,
//                       decoration: InputDecoration(
//                         contentPadding:
//                             const EdgeInsets.symmetric(vertical: 8.0),
//                         // Adjusted content padding
//                         labelText: 'search'.tr,
//                         hintText: 'search'.tr,
//                         prefixIcon: const Icon(Icons.search),
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10.0),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 PopupMenuButton<String>(
//                     icon: Container(
//                       padding: EdgeInsets.only(right: 8.w),
//                       child: Container(
//                           height: 37.h,
//                           width: 40.w,
//                           decoration: BoxDecoration(
//                             border: Border.all(
//                                 color: Colors.grey.shade600, width: 1.0),
//                             borderRadius: BorderRadius.circular(10.0),
//                           ),
//                           child: const Icon(Icons.sort)),
//                     ),
//                     onSelected: (String value) {
//                       setState(() {
//                         _selectedSortOption = value;
//                         _sortAscending = value == 'a_to_z'.tr;
//                         _sortData();
//                       });
//                     },
//                     itemBuilder: (BuildContext context) =>
//                         <PopupMenuEntry<String>>[
//                           PopupMenuItem<String>(
//                               value: 'a_to_z'.tr,
//                               child: ListTile(
//                                 // contentPadding: const EdgeInsets.all(0),
//                                 leading: _selectedSortOption == 'a_to_z'.tr
//                                     ? const Icon(Icons.check)
//                                     : const SizedBox(),
//                                 title: Text('a_to_z'.tr),
//                                 // title: Text(
//                                 //   'A to Z',
//                                 //   style: TextStyle(
//                                 //     color: _selectedSortOption == 'A to Z'
//                                 //         ? AppColors.appPrimary
//                                 //         : Colors.black,
//                                 //   ),
//                                 // ),
//                               )),
//                           PopupMenuItem<String>(
//                               value: 'z_to_a'.tr,
//                               child: ListTile(
//                                 // contentPadding: const EdgeInsets.all(0),
//
//                                 leading: _selectedSortOption == 'z_to_a'.tr
//                                     ? const Icon(Icons.check)
//                                     : const SizedBox(),
//                                 title: Text('z_to_a'.tr),
//
//                               ))
//                         ])
//               ],
//             ),
//           ),
//           Expanded(
//               child: purchaseReceiptList.isNotEmpty
//                   ? ListView.builder(
//                       itemCount: purchaseReceiptList.length,
//                       itemBuilder: (context, index) {
//                         PurchaseReceiptList purReceipt = purchaseReceiptList[index];
//                         if (purReceipt.documentNo
//                                 .toString()
//                                 .toLowerCase()
//                                 .contains(_searchText.toLowerCase()) ||
//                             DateFormat('dd/MM/yyyy')
//                                 .format(DateTime.parse(
//                                     purReceipt.postingDate.toString()))
//                                 .contains(_searchText) ||
//                             purReceipt.shipmentNoGCode
//                                 .toString()
//                                 .contains(_searchText) ||
//                             purReceipt.quantity.toString().contains(_searchText) ||
//                             purReceipt.description
//                                 .toString()
//                                 .toUpperCase()
//                                 .contains(_searchText.toUpperCase()) ||
//                             purReceipt.description
//                                 .toString()
//                                 .toLowerCase()
//                                 .contains(_searchText.toLowerCase()) ||
//                             purReceipt.uom
//                                 .toString()
//                                 .toLowerCase()
//                                 .contains(_searchText.toLowerCase())) {
//                           return Container(
//                             margin: const EdgeInsets.symmetric(
//                                 vertical: 10.0, horizontal: 20.0),
//                             padding: const EdgeInsets.all(15.0),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(10.0),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.grey.withOpacity(0.5),
//                                   spreadRadius: 1,
//                                   blurRadius: 4,
//                                   offset: const Offset(0, 2),
//                                 ),
//                               ],
//                             ),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Text(
//                                       purchaseReceiptList[index].documentNo.toString(),
//                                       style: const TextStyle(
//                                           fontWeight: FontWeight.bold,
//                                           color: AppColors.appPrimary),
//                                     ),
//                                     Text(
//                                       DateFormat('dd/MM/yyyy').format(
//                                           DateTime.parse(purchaseReceiptList[index]
//                                               .postingDate
//                                               .toString())),
//                                       style: const TextStyle(
//                                           fontWeight: FontWeight.bold,
//                                           color: AppColors.appPrimary),
//                                     ),
//                                   ],
//                                 ),
//                                 const SizedBox(height: 8),
//                                 const DashSeparatorHorizontal(),
//                                 const SizedBox(height: 8),
//                                 IntrinsicHeight(
//                                   child: Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceAround,
//                                     children: [
//                                       Expanded(
//                                         child: Column(
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             Text(
//                                               'Shipment No'.tr,
//                                               style: TextStyle(
//                                                   fontSize: 14,
//                                                   fontWeight: FontWeight.bold),
//                                             ),
//                                             Text(
//                                               purchaseReceiptList[index]
//                                                   .shipmentNoGCode
//                                                   .toString(),
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                       // const VerticalDivider( indent: 3,endIndent: 3,color: AppColors.appprimary, thickness: 1,),
//                                       Expanded(
//                                         child: Column(
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.end,
//                                           children: [
//                                             Row(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment.end,
//                                               children: [
//                                                 Text(
//                                                   'Qty: '.tr,
//                                                   style: TextStyle(
//                                                       fontSize: 14,
//                                                       fontWeight:
//                                                           FontWeight.bold),
//                                                 ),
//                                                 Text(
//                                                   purchaseReceiptList[index]
//                                                       .quantity
//                                                       .toString(),
//                                                 ),
//                                               ],
//                                             ),
//                                             SizedBox(
//                                               height: 4.h,
//                                             ),
//                                             Row(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment.end,
//                                               children: [
//                                                 const Text(
//                                                   'UOM: ',
//                                                   style: TextStyle(
//                                                       fontWeight:
//                                                           FontWeight.bold),
//                                                 ),
//                                                 Text(purchaseReceiptList[index]
//                                                     .uom
//                                                     .toString()),
//                                               ],
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 const SizedBox(height: 8),
//                                 Row(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text('description'.tr,
//                                         style: TextStyle(
//                                             fontWeight: FontWeight.bold)),
//                                     Expanded(
//
//                                       child: Text(
//                                         purchaseReceiptList[index]
//                                             .description
//                                             .toString(),
//                                       ),
//                                     ),
//                                     GestureDetector(
//                                         onTap: () async {
//                                           await downloadPdfPost(
//                                             purchaseReceiptList[index]
//                                                 .documentNo
//                                                 .toString(),
//                                           );
//                                         },
//                                         child: Icon(Icons.download,
//                                             color: AppColors.appPrimary))
//
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           );
//                         } else {
//                           return const SizedBox.shrink();
//                         }
//                       },
//                     )
//                   : Center(
//                       child: Text(
//                         'no_record_found'.tr,
//                         style: TextStyle(
//                             fontSize: 18, fontWeight: FontWeight.w500),
//                       ),
//                     )),
//         ],
//       ),
//     );
//   }
// }

class PurchaseReceiptsScreenState extends State<PurchaseReceiptsScreen> {
  TextEditingController _searchController = TextEditingController();
  List<PurchaseReceiptList> purchaseReceiptList = <PurchaseReceiptList>[];

  String _searchText = '';
  final FocusNode _searchFocusNode = FocusNode();

  bool _sortAscending = true;
  String? _selectedSortOption;

  @override
  void initState() {
    super.initState();
    // Listen for search changes
    _searchController.addListener(() {
      setState(() {
        _searchText = _searchController.text;
      });
    });

    // Load static data
    Future.delayed(const Duration(milliseconds: 100), () {
      getPurchaseReceipt();
    });
  }

  // ⚡ Static/mock purchase receipt data
  void getPurchaseReceipt() {
    List<PurchaseReceiptList> staticData = [
      PurchaseReceiptList(
        documentNo: 'GRN1001',
        postingDate: '2025-09-01',
        shipmentNoGCode: 'SHP1001',
        description: 'Stationery items',
        quantity: 100,
        uom: 'PCS',
      ),
      PurchaseReceiptList(
        documentNo: 'GRN1002',
        postingDate: '2025-09-10',
        shipmentNoGCode: 'SHP1002',
        description: 'Office chairs',
        quantity: 50,
        uom: 'PCS',
      ),
      PurchaseReceiptList(
        documentNo: 'GRN1003',
        postingDate: '2025-09-20',
        shipmentNoGCode: 'SHP1003',
        description: 'Computer monitors',
        quantity: 25,
        uom: 'PCS',
      ),
    ];

    setState(() {
      purchaseReceiptList = staticData;
    });
  }

  // ⚡ PDF download functions remain the same (UI only)
  Future downloadPdfPost(String docNumber) async {
    CommonMethods.showToast('Info', 'PDF download simulated for $docNumber');
  }

  // ⚡ Excel export functions remain the same
  List<List<dynamic>> jsonToExcel(List<PurchaseReceiptList> data) {
    List<List<dynamic>> excelData = [];
    excelData.add([
      'GRN Date',
      'GRN No',
      'Shipment No',
      'Description',
      'QTY',
      'UOM'
    ]);
    data.forEach((item) {
      excelData.add([
        DateFormat('dd/MM/yyyy').format(DateTime.parse(item.postingDate.toString())),
        item.documentNo.toString(),
        item.shipmentNoGCode.toString(),
        item.description.toString(),
        item.quantity.toString(),
        item.uom.toString(),
      ]);
    });
    return excelData;
  }

  Future generateExcel(List<List<dynamic>> excelData) async {
    CommonMethods.showToast("Info", "Excel generation simulated");
  }

  void exportToExcel() {
    List<List<dynamic>> excelData = jsonToExcel(purchaseReceiptList);
    generateExcel(excelData);
  }

  void _sortData() {
    purchaseReceiptList.sort((a, b) {
      final aDescription = a.description ?? '';
      final bDescription = b.description ?? '';
      return _sortAscending
          ? aDescription.compareTo(bDescription)
          : bDescription.compareTo(aDescription);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Search & Sort Row
          Padding(
            padding: EdgeInsets.fromLTRB(15.w, 10.h, 0.w, 8.h),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 45,
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(vertical: 8.0),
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
                    padding: EdgeInsets.only(right: 8.w),
                    child: Container(
                        height: 37.h,
                        width: 40.w,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade600, width: 1.0),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: const Icon(Icons.sort)),
                  ),
                  onSelected: (String value) {
                    setState(() {
                      _selectedSortOption = value;
                      _sortAscending = value == 'a_to_z'.tr;
                      _sortData();
                    });
                  },
                  itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                    PopupMenuItem<String>(
                        value: 'a_to_z'.tr,
                        child: ListTile(
                          leading: _selectedSortOption == 'a_to_z'.tr
                              ? const Icon(Icons.check)
                              : const SizedBox(),
                          title: Text('a_to_z'.tr),
                        )),
                    PopupMenuItem<String>(
                        value: 'z_to_a'.tr,
                        child: ListTile(
                          leading: _selectedSortOption == 'z_to_a'.tr
                              ? const Icon(Icons.check)
                              : const SizedBox(),
                          title: Text('z_to_a'.tr),
                        )),
                  ],
                )
              ],
            ),
          ),

          // ListView of Purchase Receipts
          Expanded(
            child: purchaseReceiptList.isNotEmpty
                ? ListView.builder(
              itemCount: purchaseReceiptList.length,
              itemBuilder: (context, index) {
                PurchaseReceiptList purReceipt = purchaseReceiptList[index];
                if (purReceipt.documentNo
                    .toString()
                    .toLowerCase()
                    .contains(_searchText.toLowerCase()) ||
                    DateFormat('dd/MM/yyyy')
                        .format(DateTime.parse(purReceipt.postingDate.toString()))
                        .contains(_searchText) ||
                    purReceipt.shipmentNoGCode
                        .toString()
                        .contains(_searchText) ||
                    purReceipt.quantity.toString().contains(_searchText) ||
                    purReceipt.description
                        .toString()
                        .toLowerCase()
                        .contains(_searchText.toLowerCase()) ||
                    purReceipt.uom
                        .toString()
                        .toLowerCase()
                        .contains(_searchText.toLowerCase())) {
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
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
                              purReceipt.documentNo.toString(),
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.appPrimary),
                            ),
                            Text(
                              DateFormat('dd/MM/yyyy').format(
                                  DateTime.parse(purReceipt.postingDate.toString())),
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.appPrimary),
                            ),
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
                                      'Shipment No'.tr,
                                      style: TextStyle(
                                          fontSize: 14, fontWeight: FontWeight.bold),
                                    ),
                                    Text(purReceipt.shipmentNoGCode.toString()),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Text(
                                          'Qty: '.tr,
                                          style: TextStyle(
                                              fontSize: 14, fontWeight: FontWeight.bold),
                                        ),
                                        Text(purReceipt.quantity.toString()),
                                      ],
                                    ),
                                    SizedBox(height: 4.h),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        const Text('UOM: ',
                                            style: TextStyle(fontWeight: FontWeight.bold)),
                                        Text(purReceipt.uom.toString()),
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
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            Expanded(
                              child: Text(purReceipt.description.toString()),
                            ),
                            GestureDetector(
                                onTap: () async {
                                  await downloadPdfPost(purReceipt.documentNo.toString());
                                },
                                child: Icon(Icons.download, color: AppColors.appPrimary))
                          ],
                        ),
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
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
