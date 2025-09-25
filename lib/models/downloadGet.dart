import 'dart:convert';

class DownloadGetResponse {
  String? odataContext;
  List<Value>? value;

  DownloadGetResponse({
    this.odataContext,
    this.value,
  });

  factory DownloadGetResponse.fromRawJson(String str) => DownloadGetResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DownloadGetResponse.fromJson(Map<String, dynamic> json) => DownloadGetResponse(
    odataContext: json["@odata.context"],
    value: json["value"] == null ? [] : List<Value>.from(json["value"]!.map((x) => Value.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "@odata.context": odataContext,
    "value": value == null ? [] : List<dynamic>.from(value!.map((x) => x.toJson())),
  };
}

class Value {
  String? odataEtag;
  int? entryNo;
  String? reportName;
  String? reportDocumentNo;
  DateTime? startDateTxt;
  DateTime? endDateTxt;
  String? reportB64GTxt;
  String? fileNameGTxt;

  Value({
    this.odataEtag,
    this.entryNo,
    this.reportName,
    this.reportDocumentNo,
    this.startDateTxt,
    this.endDateTxt,
    this.reportB64GTxt,
    this.fileNameGTxt,
  });

  factory Value.fromRawJson(String str) => Value.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Value.fromJson(Map<String, dynamic> json) => Value(
    odataEtag: json["@odata.etag"],
    entryNo: json["entryNo"],
    reportName: json["reportName"],
    reportDocumentNo: json["reportDocumentNo"],
    startDateTxt: json["startDateTxt"] == null ? null : DateTime.parse(json["startDateTxt"]),
    endDateTxt: json["endDateTxt"] == null ? null : DateTime.parse(json["endDateTxt"]),
    reportB64GTxt: json["reportB64_gTxt"],
    fileNameGTxt: json["fileName_gTxt"],
  );

  Map<String, dynamic> toJson() => {
    "@odata.etag": odataEtag,
    "entryNo": entryNo,
    "reportName": reportName,
    "reportDocumentNo": reportDocumentNo,
    "startDateTxt": "${startDateTxt!.year.toString().padLeft(4, '0')}-${startDateTxt!.month.toString().padLeft(2, '0')}-${startDateTxt!.day.toString().padLeft(2, '0')}",
    "endDateTxt": "${endDateTxt!.year.toString().padLeft(4, '0')}-${endDateTxt!.month.toString().padLeft(2, '0')}-${endDateTxt!.day.toString().padLeft(2, '0')}",
    "reportB64_gTxt": reportB64GTxt,
    "fileName_gTxt": fileNameGTxt,
  };
}
