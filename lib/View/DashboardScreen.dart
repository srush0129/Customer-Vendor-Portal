import 'dart:async';
import 'dart:io' as io;
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:cv_portal/Utils/AppColors.dart';
import 'package:permission_handler/permission_handler.dart';

import '../Common/common_methods.dart';
import '../Utils/StorageKey.dart';
import '../api/ApiMethods.dart';
import '../api/ApiUtils.dart';
import '../api/ResponseModel.dart';
import '../models/dashboard.dart';
import '../models/receivableByMonthWeek.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

// class _DashboardScreenState extends State<DashboardScreen> {
//   ResponseModel responseModel = ResponseModel(statusCode: 0);
//   ApiMethods apiMethods = ApiMethods();
//   GetStorage box = GetStorage();
//   CommonMethods commonMethods = CommonMethods();
//   List<_purchasesAged> purchasesGraphList = <_purchasesAged>[];
//   List<_purchasesAged> purchasesGraphList2 = <_purchasesAged>[];
//   List<_purchasesAged> purchasesGraphList3 = <_purchasesAged>[];
//
//   List<_receivableMonth> receivableGraphList = <_receivableMonth>[];
//   List<_receivableMonth> receivableGraphWeekList = <_receivableMonth>[];
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance?.addPostFrameCallback((_) {
//       Future.delayed(const Duration(milliseconds: 100), () {
//         // getPermission();
//         purchasesDashboardAPICall();
//         receivableMonthAndWeekAPICall();
//
//         // payableMonthAndWeekAPICall();
//
//       });
//     });
//   }
//
//   Future<void> purchasesDashboardAPICall() async {
//     try {
//       var accountId = box.read(StorageKey.acNovCod);
//       DashboardPurchasesGraph purchasesGraph = DashboardPurchasesGraph();
//       responseModel = await apiMethods.getApi(ApiUtils.purchases_graph + accountId.toString() + "'", "purchasesDashboardAPICall");
//       if (responseModel.statusCode == 200) {
//         purchasesGraph = DashboardPurchasesGraph.fromJson(responseModel.data);
//         if (purchasesGraph.value != null && purchasesGraph.value!.isNotEmpty) {
//           setState(() {
//             purchasesGraphList.clear(); // Clear the existing list
//             for (int i = 0; i < purchasesGraph.value!.length; i++) {
//               if(purchasesGraph.value![i].year == 2024) {
//                 purchasesGraphList.add(
//                     _purchasesAged(purchasesGraph.value![i].caption.toString(),
//                         double.parse(
//                             purchasesGraph.value![i].amount.toString())));
//               }
//             }
//           });
//         } else {
//           CommonMethods.showToast("login error", responseModel.errorMessage ?? "");
//         }
//         purchasesDashboardAPICall2();
//       }
//
//     } catch (e) {
//       throw Exception('Failed to make API call: $e');
//     }
//   }
//
//   Future<void> purchasesDashboardAPICall2() async {
//     try {
//       var accountId = box.read(StorageKey.acNovCod);
//       DashboardPurchasesGraph purchasesGraph2 = DashboardPurchasesGraph();
//       responseModel = await apiMethods.getApi("${ApiUtils.purchases_graph + accountId}'", "purchasesDashboardAPICall2");
//       if (responseModel.statusCode == 200) {
//         purchasesGraph2 = DashboardPurchasesGraph.fromJson(responseModel.data);
//         if (purchasesGraph2.value != null && purchasesGraph2.value!.isNotEmpty) {
//           setState(() {
//             purchasesGraphList2.clear(); // Clear the existing list
//             for (int i = 0; i <purchasesGraph2.value!.length; i++) {
//               if(purchasesGraph2.value![i].year == 2023) {
//                 purchasesGraphList2.add(
//                     _purchasesAged(purchasesGraph2.value![i].caption.toString(),
//                         double.parse(
//                             purchasesGraph2.value![i].amount.toString())));
//               }
//             }
//           });
//         } else {
//           CommonMethods.showToast("login error", responseModel.errorMessage ?? "");
//         }
//         purchasesDashboardAPICall3();
//
//       }
//
//     } catch (e) {
//       throw Exception('Failed to make API call: $e');
//     }
//   }
//
//   Future<void> purchasesDashboardAPICall3() async {
//     try {
//       var accountId = box.read(StorageKey.acNovCod);
//       DashboardPurchasesGraph purchasesGraph3 = DashboardPurchasesGraph();
//       responseModel = await apiMethods.getApi("${ApiUtils.purchases_graph + accountId}'", "purchasesDashboardAPICall3");
//       if (responseModel.statusCode == 200) {
//         purchasesGraph3 = DashboardPurchasesGraph.fromJson(responseModel.data);
//         if (purchasesGraph3.value != null && purchasesGraph3.value!.isNotEmpty) {
//           setState(() {
//             purchasesGraphList3.clear(); // Clear the existing list
//             for (int i = 0; i < purchasesGraph3.value!.length; i++) {
//               if(purchasesGraph3.value![i].year == 2023) {
//                 purchasesGraphList3.add(
//                     _purchasesAged(purchasesGraph3.value![i].caption.toString(),
//                         double.parse(
//                             purchasesGraph3.value![i].amount.toString())));
//               }
//             }
//           });
//         } else {
//           CommonMethods.showToast("login error", responseModel.errorMessage ?? "");
//         }
//       }
//
//     } catch (e) {
//       throw Exception('Failed to make API call: $e');
//     }
//   }
//
//   Future receivableMonthAndWeekAPICall() async {
//     try {
//       var accountId = box.read(StorageKey.acNovCod);
//       ReceivableByMonthWeek receivableGraph = ReceivableByMonthWeek();
//       responseModel = await apiMethods.getApi("${ApiUtils.receivableMonthWeek_graph + accountId}'", "receivableMonthAndWeekAPICall");
//       print(responseModel.statusCode);
//       if (responseModel.statusCode == 200) {
//         receivableGraph = ReceivableByMonthWeek.fromJson(responseModel.data);
//         if (receivableGraph.value != null && receivableGraph.value!.isNotEmpty) {
//           receivableGraphList.clear(); // Clear the existing list
//           receivableGraphWeekList.clear(); // Clear the existing week list
//           for (int i = 0; i < receivableGraph.value!.length; i++) {
//             if(receivableGraph.value![i].ageBy != "Week") {
//               receivableGraphList.add(
//                   _receivableMonth(receivableGraph.value![i].caption.toString(),
//                       double.parse(
//                           receivableGraph.value![i].amount.toString())));
//             }else{
//               receivableGraphWeekList.add(_receivableMonth(receivableGraph.value![i].caption.toString(),
//                   double.parse(
//                       receivableGraph.value![i].amount.toString())));
//             }
//           }
//         }
//         else {
//           CommonMethods.showToast("Graph Loading error", responseModel.errorMessage ?? "");
//         }
//         if (Get.isDialogOpen!) {
//           Get.back();
//         }
//         setState(() {
//         });
//       }
//     } catch (e) {
//       throw Exception('Failed to make API call: $e');
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // Generate placeholders for missing months
//     purchasesGraphList = _purchasesAged.generatePlaceholders(purchasesGraphList);
//
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             purchasesGraphList.isNotEmpty
//                 ? Container(
//               height: 300.h,
//               child: SfCartesianChart(
//
//                 primaryXAxis: CategoryAxis(
//                   labelPlacement: LabelPlacement.onTicks,
//                 ),
//                 primaryYAxis: NumericAxis(
//
//                   numberFormat: NumberFormat.compactCurrency(symbol: '₹', decimalDigits: 0),
//                 ),
//                 title: ChartTitle(text: 'Purchases'.tr,  textStyle: TextStyle(fontWeight: FontWeight.bold),
//                 ),
//                 tooltipBehavior: TooltipBehavior(enable: true),
//                 series: <CartesianSeries>[
//                   LineSeries<_purchasesAged, String>(
//                     color: Colors.red,
//                     dataSource: purchasesGraphList,
//                     xValueMapper: (_purchasesAged sales, _) => sales.getShortenedCaption(),
//                     yValueMapper: (_purchasesAged sales, _) => sales.amount,
//                     name: '2024',
//                   ),
//                   LineSeries<_purchasesAged, String>(
//                     color: Colors.green,
//                     dataSource: purchasesGraphList2,
//                     xValueMapper: (_purchasesAged sales, _) => sales.getShortenedCaption(),
//                     yValueMapper: (_purchasesAged sales, _) => sales.amount,
//                     name: '2023',
//                   ),
//                   LineSeries<_purchasesAged, String>(
//                     color: Colors.blueAccent,
//                     dataSource: purchasesGraphList3,
//                     xValueMapper: (_purchasesAged sales, _) => sales.getShortenedCaption(),
//                     yValueMapper: (_purchasesAged sales, _) => sales.amount,
//                     name: '2022',
//                   ),
//                 ],
//                 legend: Legend(
//                   isVisible: true,
//                   position: LegendPosition.top,
//                   overflowMode: LegendItemOverflowMode.wrap,
//                   alignment: ChartAlignment.far,
//                   // padding: EdgeInsets.all(8),
//                   legendItemBuilder: (String name, dynamic series, dynamic point, int index) {
//                     List<Color> colors = [Colors.red, Colors.green, Colors.blueAccent];
//
//                     return Column(
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       crossAxisAlignment: CrossAxisAlignment.end,
//                       children: [
//                         Container(
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             mainAxisAlignment: MainAxisAlignment.end,
//                             children: [
//                               Container(
//                                 width: 15.h,
//                                 height: 7.h,
//                                 margin: EdgeInsets.only(right: 4),
//                                 color: colors[index],
//                               ),
//                               Text(
//                                 name,
//                                 style: TextStyle(
//                                   color: AppColors.appPrimary,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     );
//                   },
//                 ),
//               ),
//             )
//                 : Container(),
//             SizedBox(height: 10.h,),
//             receivableGraphList.isNotEmpty
//                 ? Container(
//               height: 300.h,
//               child: SfCartesianChart(
//                 title: ChartTitle(text: 'Receivables by Month'.tr,  textStyle: TextStyle(fontWeight: FontWeight.bold),
//                 ),
//                 legend: Legend(isVisible: true,position: LegendPosition.top,
//                   overflowMode: LegendItemOverflowMode.wrap,
//                   alignment: ChartAlignment.far,),
//                 tooltipBehavior: TooltipBehavior(enable: true),
//                 primaryXAxis: CategoryAxis(),
//                 primaryYAxis: NumericAxis(
//                   minimum: 0,
//                   maximum: 30000,
//                   interval: 5000,
//                   numberFormat: NumberFormat.compactCurrency(symbol: '₹', decimalDigits: 0),
//                 ),
//                 plotAreaBorderColor: Colors.transparent,
//                 series: <CartesianSeries>[
//                   ColumnSeries<_receivableMonth, String>(
//                     color: AppColors.appPrimary,
//                     dataSource: receivableGraphList,
//                     xValueMapper: (_receivableMonth sales, _) => sales.caption,
//                     yValueMapper: (_receivableMonth sales, _) => sales.amount,
//                     name: 'Receivables by Month'.tr,
//                   ),
//                 ],
//               ),
//             )
//                 : Container(),
//             SizedBox(height: 10.h,),
//             receivableGraphWeekList.isNotEmpty
//                 ? Container(
//               height: 300.h,
//               child: SfCartesianChart(
//                 title: ChartTitle(text: 'Receivables by Week'.tr,  textStyle: TextStyle(fontWeight: FontWeight.bold),
//                 ),
//                 legend: Legend(isVisible: true,position: LegendPosition.top,
//                   overflowMode: LegendItemOverflowMode.wrap,
//                   alignment: ChartAlignment.far,),
//                 tooltipBehavior: TooltipBehavior(enable: true),
//                 primaryXAxis: CategoryAxis(),
//                 primaryYAxis: NumericAxis(
//                   minimum: 0,
//                   maximum: 30000,
//                   interval: 5000,
//                   numberFormat: NumberFormat.compactCurrency(symbol: '₹', decimalDigits: 0),
//                 ),
//                 plotAreaBorderColor: Colors.transparent,
//                 series: <CartesianSeries>[
//                   ColumnSeries<_receivableMonth, String>(
//                     color: AppColors.appPrimary,
//                     dataSource: receivableGraphWeekList,
//                     xValueMapper: (_receivableMonth sales, _) => sales.caption,
//                     yValueMapper: (_receivableMonth sales, _) => sales.amount,
//                     name: 'Receivables by Week'.tr,
//                   ),
//                 ],
//               ),
//             )
//                 : Container(),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class _purchasesAged {
//   final String caption;
//   late final double amount;
//
//   _purchasesAged(this.caption, this.amount);
//
//   String getShortenedCaption() {
//     return caption.substring(0, 3);
//   }
//
//   static List<_purchasesAged> generatePlaceholders(List<_purchasesAged> data) {
//     // Define a list of months
//     List<String> months = [
//       'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
//     ];
//
//     // Find the missing months
//     List<String> missingMonths = months.where((month) => !data.any((element) => element.caption == month)).toList();
//
//     // Create placeholders for missing months
//     List<_purchasesAged> placeholders = missingMonths.map((month) => _purchasesAged(month, 0)).toList();
//
//     // Combine placeholders with existing data
//     List<_purchasesAged> combinedData = [...placeholders, ...data];
//
//     // Sort the combined data by the index of months to ensure correct order
//     combinedData.sort((a, b) => months.indexOf(a.caption).compareTo(months.indexOf(b.caption)));
//
//     return combinedData;
//   }
// }
//
// class _receivableMonth {
//   final String caption;
//   final double amount;
//
//   _receivableMonth(this.caption, this.amount);
// }


class _DashboardScreenState extends State<DashboardScreen> {
  List<_purchasesAged> purchasesGraphList = <_purchasesAged>[];
  List<_purchasesAged> purchasesGraphList2 = <_purchasesAged>[];
  List<_purchasesAged> purchasesGraphList3 = <_purchasesAged>[];

  List<_receivableMonth> receivableGraphList = <_receivableMonth>[];
  List<_receivableMonth> receivableGraphWeekList = <_receivableMonth>[];

  @override
  void initState() {
    super.initState();
    // Instead of calling APIs, load static data
    Future.delayed(const Duration(milliseconds: 100), () {
      _loadStaticData();
    });
  }

  void _loadStaticData() {
    setState(() {
      // Purchases static data (Year-wise)
      purchasesGraphList = [
        _purchasesAged("Jan", 12000),
        _purchasesAged("Feb", 15000),
        _purchasesAged("Mar", 10000),
        _purchasesAged("Apr", 8000),
        _purchasesAged("May", 17000),
      ];

      purchasesGraphList2 = [
        _purchasesAged("Jan", 10000),
        _purchasesAged("Feb", 9000),
        _purchasesAged("Mar", 11000),
        _purchasesAged("Apr", 7000),
        _purchasesAged("May", 12000),
      ];

      purchasesGraphList3 = [
        _purchasesAged("Jan", 7000),
        _purchasesAged("Feb", 6000),
        _purchasesAged("Mar", 8000),
        _purchasesAged("Apr", 5000),
        _purchasesAged("May", 9000),
      ];

      // Receivables by month
      receivableGraphList = [
        _receivableMonth("Jan", 18000),
        _receivableMonth("Feb", 22000),
        _receivableMonth("Mar", 25000),
        _receivableMonth("Apr", 20000),
        _receivableMonth("May", 27000),
      ];

      // Receivables by week
      receivableGraphWeekList = [
        _receivableMonth("Week 1", 5000),
        _receivableMonth("Week 2", 7000),
        _receivableMonth("Week 3", 6000),
        _receivableMonth("Week 4", 8000),
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    // Generate placeholders for missing months
    purchasesGraphList = _purchasesAged.generatePlaceholders(purchasesGraphList);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            purchasesGraphList.isNotEmpty
                ? Container(
              height: 300.h,
              child: SfCartesianChart(
                primaryXAxis: CategoryAxis(
                  labelPlacement: LabelPlacement.onTicks,
                ),
                primaryYAxis: NumericAxis(
                  numberFormat: NumberFormat.compactCurrency(symbol: '₹', decimalDigits: 0),
                ),
                title: ChartTitle(
                  text: 'Purchases'.tr,
                  textStyle: TextStyle(fontWeight: FontWeight.bold),
                ),
                tooltipBehavior: TooltipBehavior(enable: true),
                series: <CartesianSeries>[
                  LineSeries<_purchasesAged, String>(
                    color: Colors.red,
                    dataSource: purchasesGraphList,
                    xValueMapper: (_purchasesAged sales, _) => sales.getShortenedCaption(),
                    yValueMapper: (_purchasesAged sales, _) => sales.amount,
                    name: '2024',
                  ),
                  LineSeries<_purchasesAged, String>(
                    color: Colors.green,
                    dataSource: purchasesGraphList2,
                    xValueMapper: (_purchasesAged sales, _) => sales.getShortenedCaption(),
                    yValueMapper: (_purchasesAged sales, _) => sales.amount,
                    name: '2023',
                  ),
                  LineSeries<_purchasesAged, String>(
                    color: Colors.blueAccent,
                    dataSource: purchasesGraphList3,
                    xValueMapper: (_purchasesAged sales, _) => sales.getShortenedCaption(),
                    yValueMapper: (_purchasesAged sales, _) => sales.amount,
                    name: '2022',
                  ),
                ],
                legend: Legend(
                  isVisible: true,
                  position: LegendPosition.top,
                  overflowMode: LegendItemOverflowMode.wrap,
                  alignment: ChartAlignment.far,
                  legendItemBuilder: (String name, dynamic series, dynamic point, int index) {
                    List<Color> colors = [Colors.red, Colors.green, Colors.blueAccent];
                    return Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 15.h,
                          height: 7.h,
                          margin: EdgeInsets.only(right: 4),
                          color: colors[index],
                        ),
                        Text(
                          name,
                          style: TextStyle(
                            color: AppColors.appPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            )
                : Container(),

            SizedBox(height: 10.h),

            receivableGraphList.isNotEmpty
                ? Container(
              height: 300.h,
              child: SfCartesianChart(
                title: ChartTitle(
                  text: 'Receivables by Month'.tr,
                  textStyle: TextStyle(fontWeight: FontWeight.bold),
                ),
                legend: Legend(
                  isVisible: true,
                  position: LegendPosition.top,
                  overflowMode: LegendItemOverflowMode.wrap,
                  alignment: ChartAlignment.far,
                ),
                tooltipBehavior: TooltipBehavior(enable: true),
                primaryXAxis: CategoryAxis(),
                primaryYAxis: NumericAxis(
                  minimum: 0,
                  maximum: 30000,
                  interval: 5000,
                  numberFormat: NumberFormat.compactCurrency(symbol: '₹', decimalDigits: 0),
                ),
                series: <CartesianSeries>[
                  ColumnSeries<_receivableMonth, String>(
                    color: AppColors.appPrimary,
                    dataSource: receivableGraphList,
                    xValueMapper: (_receivableMonth sales, _) => sales.caption,
                    yValueMapper: (_receivableMonth sales, _) => sales.amount,
                    name: 'Receivables by Month'.tr,
                  ),
                ],
              ),
            )
                : Container(),

            SizedBox(height: 10.h),

            receivableGraphWeekList.isNotEmpty
                ? Container(
              height: 300.h,
              child: SfCartesianChart(
                title: ChartTitle(
                  text: 'Receivables by Week'.tr,
                  textStyle: TextStyle(fontWeight: FontWeight.bold),
                ),
                legend: Legend(
                  isVisible: true,
                  position: LegendPosition.top,
                  overflowMode: LegendItemOverflowMode.wrap,
                  alignment: ChartAlignment.far,
                ),
                tooltipBehavior: TooltipBehavior(enable: true),
                primaryXAxis: CategoryAxis(),
                primaryYAxis: NumericAxis(
                  minimum: 0,
                  maximum: 30000,
                  interval: 5000,
                  numberFormat: NumberFormat.compactCurrency(symbol: '₹', decimalDigits: 0),
                ),
                series: <CartesianSeries>[
                  ColumnSeries<_receivableMonth, String>(
                    color: AppColors.appPrimary,
                    dataSource: receivableGraphWeekList,
                    xValueMapper: (_receivableMonth sales, _) => sales.caption,
                    yValueMapper: (_receivableMonth sales, _) => sales.amount,
                    name: 'Receivables by Week'.tr,
                  ),
                ],
              ),
            )
                : Container(),
          ],
        ),
      ),
    );
  }
}

class _purchasesAged {
  final String caption;
  late final double amount;

  _purchasesAged(this.caption, this.amount);

  String getShortenedCaption() {
    return caption.substring(0, 3);
  }

  static List<_purchasesAged> generatePlaceholders(List<_purchasesAged> data) {
    List<String> months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];

    List<String> missingMonths =
    months.where((month) => !data.any((element) => element.caption == month)).toList();

    List<_purchasesAged> placeholders = missingMonths.map((month) => _purchasesAged(month, 0)).toList();

    List<_purchasesAged> combinedData = [...placeholders, ...data];

    combinedData.sort((a, b) => months.indexOf(a.caption).compareTo(months.indexOf(b.caption)));

    return combinedData;
  }
}

class _receivableMonth {
  final String caption;
  final double amount;

  _receivableMonth(this.caption, this.amount);
}
