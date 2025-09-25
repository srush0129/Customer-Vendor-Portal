import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cv_portal/Utils/AppColors.dart';
import 'package:get/utils.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import '../Common/common_methods.dart';
import '../Utils/StorageKey.dart';
import '../api/ApiMethods.dart';
import '../api/ApiUtils.dart';
import '../api/ResponseModel.dart';
import '../models/AccountStatement_report.dart';
import '../models/AccountStatement_report_get.dart';
import 'package:get/get.dart';

import 'dart:io' as io;
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart'; // Add this import


class AccountStatementScreen extends StatefulWidget {
  const AccountStatementScreen({Key? key}) : super(key: key);

  @override
  _AccountStatementScreenState createState() => _AccountStatementScreenState();
}

class _AccountStatementScreenState extends State<AccountStatementScreen> {
  DateTime? _selectedStartDate; // State variable for selected start date
  DateTime? _selectedEndDate; // State variable for selected end date
  String? _selectedFormat; // State variable for selected format
  final _formats = ['pdf'.tr, 'excel'.tr]; // List of format options
  String? _selectedOption; // State variable for selected option
  final _options = ['This month'.tr, 'Last 1 month'.tr, 'Last 6 months'.tr, 'Custom'.tr]; // List of options
  ResponseModel responseModel = ResponseModel(statusCode: 0);
  ApiMethods apiMethods = ApiMethods();
  GetStorage box = GetStorage();
  CommonMethods commonMethods = CommonMethods();

  @override
  void initState() {
    super.initState();
    _selectedOption = _options[0];  // Initialize selected option to the first option
    _selectedFormat = 'pdf'.tr; // Initialize selected format to PDF
    _updateDateRange(_selectedOption); // Update date range based on selected option
  }

  // Method to update date range based on selected option
  void _updateDateRange(String? option) {
    if (option == 'This month'.tr) {
      // Set date range to current month
      _selectedStartDate = DateTime.now().subtract(Duration(days: DateTime.now().day - 1));
      _selectedEndDate = DateTime.now();
    } else if (option == 'Last 1 month'.tr) {
      // Set date range to last month
      _selectedStartDate = DateTime.now().subtract(Duration(days: 30));
      _selectedEndDate = DateTime.now();
    } else if (option == 'Last 6 months'.tr) {
      // Set date range to last 6 months
      _selectedStartDate = DateTime.now().subtract(Duration(days: 180));
      _selectedEndDate = DateTime.now();
    } else {
      // Set date range to custom, defaulting to current month's start and today's date
      _selectedStartDate = DateTime.now().subtract(Duration(days: DateTime.now().day - 1));
      _selectedEndDate = DateTime.now();
    }
  }

  // Future generateReportPdfPost(String startdate,String enddate) async {
  //   try {
  //     var accountNovCod= box.read(StorageKey.acNovCod);
  //
  //     // Format start date and end date to yyyy-MM-dd format
  //     String formattedStartDate = DateFormat('yyyy-MM-dd').format(DateTime.parse(startdate));
  //     String formattedEndDate = DateFormat('yyyy-MM-dd').format(DateTime.parse(enddate));
  //
  //     var requestBody = {
  //       "startDate": formattedStartDate,
  //       "endDate": formattedEndDate,
  //       "reportDocumentNo" : accountNovCod.toString(),
  //       "reportName": "Vendor Statement",
  //     };
  //     AccountStatementReport accountStatementReport = AccountStatementReport();
  //     responseModel = await apiMethods.postApi(ApiUtils.accountStatementReport, requestBody, "generateReportPdfPost");
  //     if(responseModel.statusCode == 201) {
  //       accountStatementReport = AccountStatementReport.fromJson(responseModel.data);
  //       if(accountStatementReport.entryNo != null && accountStatementReport.entryNo != "") {
  //         String entryNo = accountStatementReport.entryNo.toString();
  //         generateReportPdfGet(entryNo);
  //       }
  //     } else {
  //       CommonMethods.showToast('Response error'.tr, responseModel.errorMessage ?? "");
  //     }
  //   } catch (e) {
  //     throw Exception('Failed to make API call: $e');
  //   }
  // }
  //
  // Future generateReportPdfGet(String entryNo) async {
  //   try {
  //     AccountStatementReportGet accountStatementReportGet = AccountStatementReportGet();
  //     responseModel = await apiMethods.getApi(ApiUtils.accountStatementReport_get + entryNo , "downloadPdfGet");
  //     if (responseModel.statusCode == 200) {
  //       accountStatementReportGet = AccountStatementReportGet.fromJson(responseModel.data);
  //       if (accountStatementReportGet.value != null && accountStatementReportGet.value!.isNotEmpty) {
  //         String base64String = accountStatementReportGet.value![0].reportB64GTxt.toString();
  //         String fileName = accountStatementReportGet.value![0].fileNameGTxt.toString();
  //         await downloadFile(fileName, base64String);
  //       }
  //     } else if (responseModel.statusCode == 400) {
  //       CommonMethods.showToast('login error'.tr, responseModel.errorMessage ?? "");
  //     } else {
  //       CommonMethods.showToast('login error'.tr, responseModel.errorMessage ?? "");
  //     }
  //   } catch (e) {
  //     throw Exception('Failed to make API call: $e');
  //   }
  // }
  //
  // Future generateReportExcelPost(String startdate,String enddate) async {
  //   try {
  //     var accountNovCod= box.read(StorageKey.acNovCod);
  //
  //     String formattedStartDate = DateFormat('yyyy-MM-dd').format(DateTime.parse(startdate));
  //     String formattedEndDate = DateFormat('yyyy-MM-dd').format(DateTime.parse(enddate));
  //
  //     var requestBody = {
  //       "startDate": formattedStartDate.toString(),
  //       "endDate": formattedEndDate.toString(),
  //       "reportDocumentNo" : accountNovCod.toString(),
  //       "reportName": "Vendor Statement (Excel)",
  //     };
  //     AccountStatementReport accountStatementReport = AccountStatementReport();
  //     responseModel = await apiMethods.postApi(ApiUtils.accountStatementReport, requestBody, "generateReportPdfPost");
  //     if(responseModel.statusCode == 201) {
  //       accountStatementReport = AccountStatementReport.fromJson(responseModel.data);
  //       if(accountStatementReport.entryNo != null && accountStatementReport.entryNo != "") {
  //         String entryNo = accountStatementReport.entryNo.toString();
  //         generateReportPdfGet(entryNo);
  //       }
  //     } else {
  //       CommonMethods.showToast('Response error'.tr, responseModel.errorMessage ?? "");
  //     }
  //   } catch (e) {
  //     throw Exception('Failed to make API call: $e');
  //   }
  // }
  //
  // Future generateReportExcelGet(String entryNo) async {
  //   try {
  //     AccountStatementReportGet accountStatementReportGet = AccountStatementReportGet();
  //     responseModel = await apiMethods.getApi(ApiUtils.accountStatementReport_get + entryNo , "downloadPdfGet");
  //     if (responseModel.statusCode == 200) {
  //       accountStatementReportGet = AccountStatementReportGet.fromJson(responseModel.data);
  //       if (accountStatementReportGet.value != null && accountStatementReportGet.value!.isNotEmpty) {
  //         String base64String = accountStatementReportGet.value![0].reportB64GTxt.toString();
  //         String fileName = accountStatementReportGet.value![0].fileNameGTxt.toString();
  //         await downloadFileExcel(fileName, base64String);
  //       }
  //     } else if (responseModel.statusCode == 400) {
  //       CommonMethods.showToast('login error'.tr, responseModel.errorMessage ?? "");
  //     } else {
  //       CommonMethods.showToast('login error'.tr, responseModel.errorMessage ?? "");
  //     }
  //   } catch (e) {
  //     throw Exception('Failed to make API call: $e');
  //   }
  // }

  Future<void> generateReportPdfPost(String startdate, String enddate) async {
    // 🔹 Simulate a static PDF file
    String fileName = "AccountStatement.pdf";
    String base64String = base64.encode(utf8.encode(
        "Dummy PDF Content\nStart Date: $startdate\nEnd Date: $enddate"));

    await downloadFile(fileName, base64String);
  }

  Future<void> generateReportExcelPost(String startdate, String enddate) async {
    // 🔹 Simulate a static Excel file
    String fileName = "AccountStatement.xlsx";
    String base64String = base64.encode(utf8.encode(
        "Dummy Excel Content\nStart Date: $startdate\nEnd Date: $enddate"));

    await downloadFileExcel(fileName, base64String);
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

  Future<void> downloadFileExcel(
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

  Widget _buildOptionDropdown() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.blueGrey[50],
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          DropdownButton<String>(
            value: _selectedOption,
            onChanged: (String? newValue) {
              setState(() {
                _selectedOption = newValue;
                _updateDateRange(newValue); // Update date range based on selected option
              });
            },
            items: _options.map((String option) {
              return DropdownMenuItem<String>(
                value: option,
                child: Text(option,style: TextStyle(fontSize: 18),),
              );
            }).toList(),
            style: TextStyle(color: Colors.black),
            underline: SizedBox(),
          ),
        ],
      ),
    );
  }

  Widget _buildFormatSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'select_format'.tr,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Row(
          children: _formats.map((format) {
            return Expanded(
              child: RadioListTile<String>(
                title: Text(
                  format,
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
                value: format,
                groupValue: _selectedFormat,
                onChanged: (value) {
                  setState(() {
                    _selectedFormat = value;
                  });
                },
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildDatePicker(String label, DateTime? selectedDate, Function(DateTime?) onChanged, DateTime? minDate, DateTime? maxDate) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              final DateTime? pickedDate = await showDatePicker(
                context: context,
                initialDate: selectedDate ?? DateTime.now(),
                firstDate: minDate ?? DateTime(2000),
                lastDate: maxDate ?? DateTime.now(),
                selectableDayPredicate: (DateTime date) {
                  return (minDate == null || date.isAfter(minDate.subtract(Duration(days: 1)))) &&
                      (maxDate == null || date.isBefore(maxDate.add(Duration(days: 1))));
                },
              );
              if (pickedDate != null) {
                onChanged(pickedDate);
              }
            },
            style: ElevatedButton.styleFrom(
              foregroundColor: AppColors.appPrimary,
              backgroundColor: Colors.white,
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            child: Text(
              selectedDate != null ? '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}' : 'select_date'.tr,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          color: Colors.white,
          child: Column(
            children: [
              SizedBox(height: 10,),
              Row(
                children: [
                  Expanded(
                      flex: 4,
                      child: Container(
                          margin: EdgeInsets.only(left: 20.w),
                          child: Text('Duration: '.tr,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 19),))),
                  Expanded(
                      flex: 6,
                      child: Container(
                          margin: EdgeInsets.only(right: 10.w),

                          child: _buildOptionDropdown())),
                ],
              ),
              Padding(
                padding: EdgeInsets.only(top: 4.h, bottom: 370.h),
                child: _selectedOption == 'Custom'.tr // Conditional rendering based on selected option
                    ? _buildContainerWithDatePickers()
                    : _buildContainerWithFormatSelection(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContainerWithFormatSelection() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 20.0),
      padding: const EdgeInsets.all(15.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5.r),
            spreadRadius: 1.r,
            blurRadius: 4.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildFormatSelection(),
          ElevatedButton(
            onPressed: () {
              if (_selectedFormat == 'pdf'.tr) {
                // Call generateReportPdfPost method
                if (_selectedStartDate != null && _selectedEndDate != null) {
                  generateReportPdfPost(
                    _selectedStartDate!.toString(),
                    _selectedEndDate!.toString(),
                  );
                } else {
                  CommonMethods.showToast('Error'.tr, 'Please select start and end dates'.tr);
                }
              } else if (_selectedFormat == 'excel'.tr) {
                // Call generateReportExcelPost method
                if (_selectedStartDate != null && _selectedEndDate != null) {
                  generateReportExcelPost(
                    _selectedStartDate!.toString(),
                    _selectedEndDate!.toString(),
                  );
                } else {
                  CommonMethods.showToast('Error'.tr, 'Please select start and end dates'.tr);
                }
              } else {
                // Handle if no format is selected
                CommonMethods.showToast('Error'.tr, 'Please select a format'.tr);
              }
            },
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
              backgroundColor: AppColors.appPrimary,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'generate_report'.tr,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 17,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContainerWithDatePickers() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 20.0),
      padding: const EdgeInsets.all(15.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5.r),
            spreadRadius: 1.r,
            blurRadius: 4.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Column(
            children: [
              Row(
                children: [
                  _buildDatePicker('start_date'.tr, _selectedStartDate, (date) {
                    setState(() {
                      _selectedStartDate = date;
                    });
                  }, null, _selectedEndDate),

                ],
              ),
              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildDatePicker('end_date'.tr, _selectedEndDate, (date) {
                    setState(() {
                      _selectedEndDate = date;
                    });
                  }, _selectedStartDate, null),
                ],
              )
            ],
          ),
          SizedBox(height: 10.h),
          const Divider(),
          SizedBox(height: 10.h),
          _buildFormatSelection(),
          ElevatedButton(
            onPressed: () {
              if (_selectedFormat == 'pdf'.tr) {
                // Call generateReportPdfPost method
                if (_selectedStartDate != null && _selectedEndDate != null) {
                  generateReportPdfPost(
                    _selectedStartDate!.toString(),
                    _selectedEndDate!.toString(),
                  );
                } else {
                  CommonMethods.showToast('Error'.tr, 'Please select start and end dates'.tr);
                }
              } else if (_selectedFormat == 'excel'.tr) {
                // Call generateReportExcelPost method
                if (_selectedStartDate != null && _selectedEndDate != null) {
                  generateReportExcelPost(
                    _selectedStartDate!.toString(),
                    _selectedEndDate!.toString(),
                  );
                } else {
                  CommonMethods.showToast('Error'.tr, 'Please select start and end dates'.tr);
                }
              } else {
                // Handle if no format is selected
                CommonMethods.showToast('Error'.tr, 'Please select a format'.tr);
              }
            },
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
              backgroundColor: AppColors.appPrimary,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'generate_report'.tr,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 17,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
