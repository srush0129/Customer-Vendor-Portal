import 'dart:convert';
import 'dart:io' as io;
import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:cv_portal/Common/common_methods.dart';
import 'package:cv_portal/Custom/DashSeparatorHorizontal.dart';
import 'package:cv_portal/Utils/AppColors.dart';
import 'package:cv_portal/Utils/StorageKey.dart';
import 'package:cv_portal/models/purchaseorder.dart';
import 'package:cv_portal/models/downloadPost.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/utils.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:excel/excel.dart' as excel;

import '../api/ApiMethods.dart';
import '../api/ApiUtils.dart';
import '../api/ResponseModel.dart';
import '../models/downloadGet.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';


enum SortingOptions {
  all,
  closed,
  overdue,
  pending,
}

class PurchaseOrdersScreen extends StatefulWidget {
  const PurchaseOrdersScreen({Key? key}) : super(key: key);

  @override
  State<PurchaseOrdersScreen> createState() => PurchaseOrdersScreenState();
}

// class PurchaseOrdersScreenState extends State<PurchaseOrdersScreen> {
//   TextEditingController _searchController = TextEditingController();
//   String _searchText = '';
//   SortingOptions _selectedOption = SortingOptions.all;
//
//   ResponseModel responseModel = ResponseModel(statusCode: 0);
//   ApiMethods apiMethods = ApiMethods();
//   GetStorage box = GetStorage();
//   CommonMethods commonMethods = CommonMethods();
//   List<PurchaseOrderList> purchaseOrderList = <PurchaseOrderList>[];
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance?.addPostFrameCallback((_) {
//       Future.delayed(const Duration(milliseconds: 100), () {
//         purchaseOrderAPICall();
//       });
//     });
//     _searchController.addListener(() {
//       setState(() {
//         _searchText = _searchController.text;
//       });
//     });
//   }
//
//   Future filteredApi(SortingOptions selectedOption) async {
//     String filterParameter;
//
//     switch (selectedOption) {
//       case SortingOptions.all:
//         filterParameter =
//             " and documentType eq 'Order' and status eq 'Released'";
//         break;
//       case SortingOptions.overdue:
//         filterParameter =
//             " and completelyShipped eq false and status eq 'Released' and promisedDeliveryDate lt ${DateFormat('yyy-MM-dd').format(DateTime.now())}";
//         break;
//       case SortingOptions.closed:
//         filterParameter =
//             " and completelyShipped eq true  and status eq 'Released'";
//         break;
//       case SortingOptions.pending:
//         filterParameter =
//             " and completelyShipped eq false and status eq 'Released' and promisedDeliveryDate ge ${DateFormat('yyy-MM-dd').format(DateTime.now())}";
//     }
//     try {
//       var accountId = box.read(StorageKey.acNovCod);
//       PurchaseOrders purchaseOrder = PurchaseOrders();
//       responseModel = await apiMethods.getApi(
//           "${ApiUtils.purchase_order}$accountId'" + filterParameter,
//           "filteredApi");
//       print(responseModel.statusCode);
//       if (responseModel.statusCode == 200) {
//         purchaseOrder = PurchaseOrders.fromJson(responseModel.data);
//         if (purchaseOrder.value != null && purchaseOrder.value!.length != 0) {
//           setState(() {
//             purchaseOrderList = purchaseOrder.value!;
//           });
//         } else {
//           setState(() {
//             purchaseOrderList = [];
//             Text(
//               'no_record_found'.tr,
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
//             );
//           });
//         }
//       } else {
//         CommonMethods.showToast('Error'.tr, responseModel.errorMessage ?? "");
//       }
//     } catch (e) {
//       throw Exception('Failed to make API call: $e');
//     }
//     setState(() {
//       _selectedOption = selectedOption;
//     });
//   }
//
//   Future purchaseOrderAPICall() async {
//     try {
//       var accountId = box.read(StorageKey.acNovCod);
//       PurchaseOrders purchaseOrder = PurchaseOrders();
//       responseModel = await apiMethods.getApi(
//           "${ApiUtils.purchase_order}$accountId'", "purchaseOrderAPICall");
//       print(responseModel.statusCode);
//       if (responseModel.statusCode == 200) {
//         purchaseOrder = PurchaseOrders.fromJson(responseModel.data);
//         if (purchaseOrder.value != null && purchaseOrder.value!.length != 0) {
//           setState(() {
//             purchaseOrderList.addAll(purchaseOrder.value as Iterable<PurchaseOrderList>);
//             print(purchaseOrderList.length);
//           });
//         } else {
//           CommonMethods.showToast('Error'.tr, responseModel!.errorMessage ?? "");
//         }
//       }
//     } catch (e) {
//       throw Exception('Failed to make API call: $e');
//     }
//   }
//
//   Future downloadPdfPost(String docNumber) async {
//     try {
//       var requestBody = {
//         "reportName": "Purchase Order",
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
//
//   Future getPermission(
//     String fileName,
//     String base64String,
//   ) async {
//     try {
//       if (io.Platform.isAndroid) {
//         PermissionStatus permission =
//             await Permission.manageExternalStorage.request();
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
//   List<List<dynamic>> jsonToExcel(List<PurchaseOrderList> data) {
//     List<List<dynamic>> excelData = [];
//     excelData.add([
//       'Order Date',
//       'Promised Receipt Date'	,
//       'Quote No',
//       'Vendor Order No',
//       'Order No',
//       'Purchaser Name',
//       'Payment Terms',
//       'Description',
//       'Qty',
//       'Outstanding Qty',
//       'UOM',
//       'Unit Cost',
//       'Line Discount(%)',
//       'Line Amount',
//       'Invoice Discount',
//       'Amount',
//       'GST Amount',
//       'Net Amount',
//       'Currency Code'
//
//     ]);
//     data.forEach((item) {
//       excelData.add([
//         DateFormat('dd/MM/yyyy')
//             .format(DateTime.parse(item.orderDate.toString())),
//         DateFormat('dd/MM/yyyy')
//             .format(DateTime.parse(item.promisedReceiptDate.toString())),
//         item.odataEtag.toString(),
//         item.documentType.toString(),
//         item.orderNo.toString(),
//         item.odataEtag.toString(),
//         item.documentType.toString(),
//         item.orderNo.toString(),
//         item.lineNo.toString(),
//         item.buyFromVendorNo.toString(),
//         item.completelyReceived.toString(),
//         item.orderDate.toString(),
//         item.promisedReceiptDate.toString(),
//         item.quoteNoGCode.toString(),
//         item.vendororderNoGDec.toString(),
//         item.purchasername.toString(),
//         item.paymentterms.toString(),
//         item.description.toString(),
//         item.description2.toString(),
//         item.quantity.toString(),
//         item.outstandingQuantity.toString(),
//         item.uom.toString(),
//         item.unitcost.toString(),
//         item.lineDiscount.toString(),
//         item.lineAmount.toString(),
//         item.invDiscountAmount.toString(),
//         item.amount.toString(),
//         item.gstAmount.toString(),
//         item.tDSAmountGDec.toString(),
//         item.totalExcl.toString(),
//         item.nettotal.toString(),
//         item.currencyCode.toString(),
//         item.status.toString(),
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
//       String dir = path;
//
//       List<int>? excelDataList = excel1.encode();
//       final excelFile = io.File('${dir}/purchase_order.xlsx');
//       await excelFile.writeAsBytes(excelDataList!);
//       CommonMethods.showToast('Success'.tr, 'Excel Downloaded successfully'.tr,
//           color: AppColors.appGreen);
//     } catch (e) {
//       CommonMethods.showToast('Failed'.tr, 'Export Excel failed'.tr);
//     }
//   }
//
//   void exportToExcel() {
//     List<List<dynamic>> excelData = jsonToExcel(purchaseOrderList);
//     generateExcel(excelData);
//   }
//
//   bool _sortAscending = true;
//   String? _selectedSortOption;
//
//   void _sortData() {
//     purchaseOrderList.sort((a, b) {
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
//           Row(
//             children: [
//
//               Padding(
//                 padding: EdgeInsets.only(top: 10.h),
//                 child: Container(
//                   padding: EdgeInsets.only(right: 15.w, left: 15.w),
//                   // Adjusted padding from the right
//                   child: Container(
//                     height: 35.h,
//                     width: 329.w,
//                     decoration: BoxDecoration(
//                       border:
//                           Border.all(color: Colors.grey.shade600, width: 1.0),
//                       borderRadius: BorderRadius.circular(10.0),
//                     ),
//                     child: PopupMenuButton<SortingOptions>(
//                       // onSelected: _sortOrders,
//                       onSelected: (SortingOptions selectedOption) async {
//                         await filteredApi(selectedOption);
//                       },
//                       itemBuilder: (BuildContext context) =>
//                           <PopupMenuEntry<SortingOptions>>[
//                         for (SortingOptions option in SortingOptions.values)
//                           PopupMenuItem<SortingOptions>(
//                             value: option,
//                             child: Text(
//                               _getOptionText(option),
//                               style: TextStyle(
//                                 color: option == _selectedOption
//                                     ? AppColors.appPrimary
//                                     : null, // Highlight the selected item
//                               ),
//                             ),
//                           ),
//                       ],
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Padding(
//                             padding: EdgeInsets.only(left: 20.w, right: 20.w),
//                             child: Text(
//                               _getOptionText(_selectedOption),
//                               style: TextStyle(fontSize: 16.0),
//                             ),
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: Icon(Icons.keyboard_arrow_down),
//                           )
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           Padding(
//             padding: EdgeInsets.fromLTRB(15.w, 5.h, 0.w, 8.h),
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
//                                 color: Colors.grey.shade600, width: 1.0.w),
//                             borderRadius: BorderRadius.circular(10.0.r),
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
//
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
//               child: purchaseOrderList.isNotEmpty
//                   ? ListView.builder(
//                       itemCount: purchaseOrderList.length,
//                       itemBuilder: (BuildContext context, int index) {
//                         PurchaseOrderList purchases =
//                             purchaseOrderList[index] as PurchaseOrderList;
//                         if (purchases.lineNo
//                                 .toString()
//                                 .contains(_searchText.toString()) ||
//                             purchases.orderNo
//                                 .toString()
//                                 .contains(_searchText.toString()) ||
//                             DateFormat('dd/MM/yyyy')
//                                 .format(
//                                     DateTime.parse(purchases.orderDate.toString()))
//                                 .contains(_searchText) ||
//                             DateFormat('dd/MM/yyyy')
//                                 .format(DateTime.parse(
//                                     purchases.promisedReceiptDate.toString()))
//                                 .contains(_searchText) ||
//                             purchases.quantity
//                                 .toString()
//                                 .contains(_searchText.toString()) ||
//                             purchases.outstandingQuantity
//                                 .toString()
//                                 .contains(_searchText.toString()) ||
//                             purchases.uom
//                                 .toString()
//                                 .contains(_searchText.toString()) ||
//                             purchases.description!
//                                 .toLowerCase()
//                                 .toString()
//                                 .contains(_searchText.toLowerCase()) ||
//                             purchases.amount
//                                 .toString()
//                                 .contains(_searchText.toString())) {
//                           return Container(
//                             margin: const EdgeInsets.symmetric(
//                                 vertical: 10.0, horizontal: 15.0),
//                             padding: const EdgeInsets.all(15.0),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(10.0),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.grey.withOpacity(0.5),
//                                   // Set shadow color
//                                   spreadRadius: 1,
//                                   blurRadius: 4,
//                                   offset: const Offset(
//                                       0, 2), // changes position of shadow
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
//                                         purchaseOrderList[index]
//                                             .orderNo
//                                             .toString(),
//                                         style: const TextStyle(
//                                             fontWeight: FontWeight.bold,
//                                             color: AppColors.appPrimary)),
//                                     Text(
//                                         DateFormat('dd/MM/yyyy').format(
//                                             DateTime.parse(purchaseOrderList[index]
//                                                 .orderDate
//                                                 .toString())),
//                                         style: const TextStyle(
//                                             fontWeight: FontWeight.bold,
//                                             color: AppColors.appPrimary)),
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
//                                               'Promised Receipt Date'.tr ,
//                                               style: TextStyle(
//                                                   fontWeight: FontWeight.bold),
//                                             ),
//                                             Text(
//                                               purchaseOrderList[index].promisedReceiptDate != null &&
//                                                   purchaseOrderList[index].promisedReceiptDate != "0001-01-01"
//                                                   ? DateFormat('dd/MM/yyyy').format(
//                                                   DateTime.parse(purchaseOrderList[index].promisedReceiptDate!))
//                                                   : "", // Print empty string if promisedDeliveryDate is null or "0001-01-01"
//                                             ),
//
//                                             const SizedBox(
//                                               height: 4,
//                                             ),
//                                             Row(
//                                               children: [
//                                                 Text(
//                                                   'qty'.tr,
//                                                   style: TextStyle(
//                                                       fontWeight:
//                                                           FontWeight.bold),
//                                                 ),
//                                                 Text(purchaseOrderList[index]
//                                                     .quantity
//                                                     .toString())
//                                               ],
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                       Expanded(
//                                         child: Column(
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.end,
//                                           children: [
//                                             Column(
//                                               crossAxisAlignment:
//                                                   CrossAxisAlignment.end,
//                                               children: [
//                                                 Text(
//                                                   'outstanding_qty'.tr,
//                                                   style: TextStyle(
//                                                       fontWeight:
//                                                           FontWeight.bold),
//                                                 ),
//                                                 Text(purchaseOrderList[index]
//                                                     .outstandingQuantity
//                                                     .toString())
//                                               ],
//                                             ),
//                                             const SizedBox(
//                                               height: 4,
//                                             ),
//                                             Row(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment.end,
//                                               children: [
//                                                 Text(
//                                                   'uom'.tr,
//                                                   style: TextStyle(
//                                                       fontWeight:
//                                                           FontWeight.bold),
//                                                 ),
//                                                 Text(purchaseOrderList[index]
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
//                                      Text('description'.tr,
//                                         style: TextStyle(
//                                             fontWeight: FontWeight.bold)),
//                                     Expanded(
//                                       child: Text(purchaseOrderList[index]
//                                           .description
//                                           .toString()),
//                                     ),
//                                   ],
//                                 ),
//                                 const Divider(color: AppColors.appPrimary),
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   children: [
//                                     Text('Amount: '.tr,
//                                         style: TextStyle(
//                                             fontWeight: FontWeight.bold)),
//                                     Text(
//                                         '${purchaseOrderList[index].amount.toString()}'
//                                         ' '
//                                         '${purchaseOrderList[index].currencyCode.toString()}',
//                                         style: const TextStyle(
//                                             fontWeight: FontWeight.bold,
//                                             color: AppColors.appPrimary)),
//                                     Spacer(),
//                                     GestureDetector(
//                                         onTap: () async {
//                                           await downloadPdfPost(
//                                             purchaseOrderList[index]
//                                                 .orderNo
//                                                 .toString(),
//                                           );
//                                         },
//                                         child: Icon(
//                                           Icons.download,
//                                           color: AppColors.appPrimary,
//                                           size: 21.sp,
//                                         ))
//                                   ],
//                                 )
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
//                     ))
//         ],
//       ),
//     );
//   }
//
//   String _getOptionText(SortingOptions option) {
//     switch (option) {
//       case SortingOptions.all:
//         return 'All Purchase Orders'.tr;
//       case SortingOptions.overdue:
//         return 'Closed Purchase Orders'.tr;
//       case SortingOptions.closed:
//         return 'Overdue Purchase Orders'.tr;
//       case SortingOptions.pending:
//         return 'Pending Purchase Orders'.tr;
//       default:
//         return '';
//     }
//   }
// }

class PurchaseOrdersScreenState extends State<PurchaseOrdersScreen> {
  TextEditingController _searchController = TextEditingController();
  String _searchText = '';
  SortingOptions _selectedOption = SortingOptions.all;

  List<PurchaseOrderList> purchaseOrderList = <PurchaseOrderList>[];

  bool _sortAscending = true;
  String? _selectedSortOption;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchText = _searchController.text;
      });
    });

    // Initialize with static data
    Future.delayed(const Duration(milliseconds: 100), () {
      purchaseOrderAPICall();
    });
  }

  Future filteredApi(SortingOptions selectedOption) async {
    // Filter static data based on selectedOption
    List<PurchaseOrderList> filteredList = List.from(_staticPurchaseOrders);

    switch (selectedOption) {
      case SortingOptions.all:
        break; // All orders
      case SortingOptions.overdue:
        filteredList = filteredList.where((po) {
          return !po.completelyReceived! &&
              po.promisedReceiptDate != null &&
              DateTime.parse(po.promisedReceiptDate!).isBefore(DateTime.now());
        }).toList();
        break;
      case SortingOptions.closed:
        filteredList = filteredList.where((po) => po.completelyReceived!).toList();
        break;
      case SortingOptions.pending:
        filteredList = filteredList.where((po) {
          return !po.completelyReceived! &&
              po.promisedReceiptDate != null &&
              DateTime.parse(po.promisedReceiptDate!).isAfter(DateTime.now());
        }).toList();
        break;
    }

    setState(() {
      purchaseOrderList = filteredList;
      _selectedOption = selectedOption;
    });
  }

  Future purchaseOrderAPICall() async {
    setState(() {
      purchaseOrderList = List.from(_staticPurchaseOrders);
    });
  }

  // Sample static data
  final List<PurchaseOrderList> _staticPurchaseOrders = [
    PurchaseOrderList(
      orderNo: 'PO1001',
      orderDate: '2025-09-01',
      promisedReceiptDate: '2025-09-25',
      quantity: 100,
      outstandingQuantity: 50,
      uom: 'PCS',
      description: 'Stationery Supplies',
      amount: 5000,
      currencyCode: 'INR',
      completelyReceived: false,
    ),
    PurchaseOrderList(
      orderNo: 'PO1002',
      orderDate: '2025-08-15',
      promisedReceiptDate: '2025-09-10',
      quantity: 200,
      outstandingQuantity: 0,
      uom: 'PCS',
      description: 'Office Chairs',
      amount: 25000,
      currencyCode: 'INR',
      completelyReceived: true,
    ),
    PurchaseOrderList(
      orderNo: 'PO1003',
      orderDate: '2025-09-20',
      promisedReceiptDate: '2025-10-05',
      quantity: 50,
      outstandingQuantity: 50,
      uom: 'PCS',
      description: 'Monitors',
      amount: 15000,
      currencyCode: 'INR',
      completelyReceived: false,
    ),
  ];

  void _sortData() {
    purchaseOrderList.sort((a, b) {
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
          // Sorting dropdown
          Padding(
            padding: EdgeInsets.only(top: 10.h, left: 15.w, right: 15.w),
            child: Container(
              height: 35.h,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade600, width: 1.0),
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: PopupMenuButton<SortingOptions>(
                onSelected: (SortingOptions selectedOption) async {
                  await filteredApi(selectedOption);
                },
                itemBuilder: (BuildContext context) =>
                <PopupMenuEntry<SortingOptions>>[
                  for (SortingOptions option in SortingOptions.values)
                    PopupMenuItem<SortingOptions>(
                      value: option,
                      child: Text(
                        _getOptionText(option),
                        style: TextStyle(
                          color: option == _selectedOption
                              ? AppColors.appPrimary
                              : null,
                        ),
                      ),
                    ),
                ],
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Text(
                        _getOptionText(_selectedOption),
                        style: const TextStyle(fontSize: 16.0),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Icon(Icons.keyboard_arrow_down),
                    )
                  ],
                ),
              ),
            ),
          ),

          // Search field
          Padding(
            padding: EdgeInsets.fromLTRB(15.w, 5.h, 15.w, 8.h),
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

          // Purchase order list
          Expanded(
            child: purchaseOrderList.isNotEmpty
                ? ListView.builder(
              itemCount: purchaseOrderList.length,
              itemBuilder: (BuildContext context, int index) {
                PurchaseOrderList po = purchaseOrderList[index];
                if (po.orderNo!
                    .toLowerCase()
                    .contains(_searchText.toLowerCase()) ||
                    po.description!
                        .toLowerCase()
                        .contains(_searchText.toLowerCase())) {
                  return ListTile(
                    title: Text(po.orderNo!),
                    subtitle: Text(po.description!),
                    trailing: Text('${po.amount} ${po.currencyCode}'),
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
            ),
          ),
        ],
      ),
    );
  }

  String _getOptionText(SortingOptions option) {
    switch (option) {
      case SortingOptions.all:
        return 'All Purchase Orders'.tr;
      case SortingOptions.overdue:
        return 'Overdue Purchase Orders'.tr;
      case SortingOptions.closed:
        return 'Closed Purchase Orders'.tr;
      case SortingOptions.pending:
        return 'Pending Purchase Orders'.tr;
      default:
        return '';
    }
  }

  // ⚡ Your jsonToExcel method remains completely unchanged
  List<List<dynamic>> jsonToExcel(List<PurchaseOrderList> data) {
    List<List<dynamic>> excelData = [];
    excelData.add([
      'Order Date',
      'Promised Receipt Date' ,
      'Quote No',
      'Vendor Order No',
      'Order No',
      'Purchaser Name',
      'Payment Terms',
      'Description',
      'Qty',
      'Outstanding Qty',
      'UOM',
      'Unit Cost',
      'Line Discount(%)',
      'Line Amount',
      'Invoice Discount',
      'Amount',
      'GST Amount',
      'Net Amount',
      'Currency Code'
    ]);
    data.forEach((item) {
      excelData.add([
        DateFormat('dd/MM/yyyy')
            .format(DateTime.parse(item.orderDate.toString())),
        DateFormat('dd/MM/yyyy')
            .format(DateTime.parse(item.promisedReceiptDate.toString())),
        item.odataEtag.toString(),
        item.documentType.toString(),
        item.orderNo.toString(),
        item.odataEtag.toString(),
        item.documentType.toString(),
        item.orderNo.toString(),
        item.lineNo.toString(),
        item.buyFromVendorNo.toString(),
        item.completelyReceived.toString(),
        item.orderDate.toString(),
        item.promisedReceiptDate.toString(),
        item.quoteNoGCode.toString(),
        item.vendororderNoGDec.toString(),
        item.purchasername.toString(),
        item.paymentterms.toString(),
        item.description.toString(),
        item.description2.toString(),
        item.quantity.toString(),
        item.outstandingQuantity.toString(),
        item.uom.toString(),
        item.unitcost.toString(),
        item.lineDiscount.toString(),
        item.lineAmount.toString(),
        item.invDiscountAmount.toString(),
        item.amount.toString(),
        item.gstAmount.toString(),
        item.tDSAmountGDec.toString(),
        item.totalExcl.toString(),
        item.nettotal.toString(),
        item.currencyCode.toString(),
        item.status.toString(),
      ]);
    });
    return excelData;
  }
}
