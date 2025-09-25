import 'dart:convert';

class DownloadPostResponse {
  String? odataContext;
  String? odataEtag;
  int? entryNo;
  String? reportName;
  String? reportDocumentNo;
  DateTime? startDate;
  DateTime? endDate;

  DownloadPostResponse({
    this.odataContext,
    this.odataEtag,
    this.entryNo,
    this.reportName,
    this.reportDocumentNo,
    this.startDate,
    this.endDate,
  });

  factory DownloadPostResponse.fromRawJson(String str) => DownloadPostResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DownloadPostResponse.fromJson(Map<String, dynamic> json) => DownloadPostResponse(
    odataContext: json["@odata.context"],
    odataEtag: json["@odata.etag"],
    entryNo: json["entryNo"],
    reportName: json["reportName"],
    reportDocumentNo: json["reportDocumentNo"],
    startDate: json["startDate"] == null ? null : DateTime.parse(json["startDate"]),
    endDate: json["endDate"] == null ? null : DateTime.parse(json["endDate"]),
  );

  Map<String, dynamic> toJson() => {
    "@odata.context": odataContext,
    "@odata.etag": odataEtag,
    "entryNo": entryNo,
    "reportName": reportName,
    "reportDocumentNo": reportDocumentNo,
    "startDate": "${startDate!.year.toString().padLeft(4, '0')}-${startDate!.month.toString().padLeft(2, '0')}-${startDate!.day.toString().padLeft(2, '0')}",
    "endDate": "${endDate!.year.toString().padLeft(4, '0')}-${endDate!.month.toString().padLeft(2, '0')}-${endDate!.day.toString().padLeft(2, '0')}",
  };
}
