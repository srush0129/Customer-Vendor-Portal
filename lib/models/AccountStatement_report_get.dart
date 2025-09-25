class AccountStatementReportGet {
  String? odataContext;
  List<Value>? value;

  AccountStatementReportGet({this.odataContext, this.value});

  AccountStatementReportGet.fromJson(Map<String, dynamic> json) {
    odataContext = json['@odata.context'];
    if (json['value'] != null) {
      value = <Value>[];
      json['value'].forEach((v) {
        value!.add(new Value.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['@odata.context'] = this.odataContext;
    if (this.value != null) {
      data['value'] = this.value!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Value {
  String? odataEtag;
  int? entryNo;
  String? reportName;
  String? reportDocumentNo;
  String? startDateTxt;
  String? endDateTxt;
  String? reportB64GTxt;
  String? fileNameGTxt;

  Value(
      {this.odataEtag,
        this.entryNo,
        this.reportName,
        this.reportDocumentNo,
        this.startDateTxt,
        this.endDateTxt,
        this.reportB64GTxt,
        this.fileNameGTxt});

  Value.fromJson(Map<String, dynamic> json) {
    odataEtag = json['@odata.etag'];
    entryNo = json['entryNo'];
    reportName = json['reportName'];
    reportDocumentNo = json['reportDocumentNo'];
    startDateTxt = json['startDateTxt'];
    endDateTxt = json['endDateTxt'];
    reportB64GTxt = json['reportB64_gTxt'];
    fileNameGTxt = json['fileName_gTxt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['@odata.etag'] = this.odataEtag;
    data['entryNo'] = this.entryNo;
    data['reportName'] = this.reportName;
    data['reportDocumentNo'] = this.reportDocumentNo;
    data['startDateTxt'] = this.startDateTxt;
    data['endDateTxt'] = this.endDateTxt;
    data['reportB64_gTxt'] = this.reportB64GTxt;
    data['fileName_gTxt'] = this.fileNameGTxt;
    return data;
  }
}
