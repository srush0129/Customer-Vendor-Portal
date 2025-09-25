class AccountStatementReport {
  String? odataContext;
  String? odataEtag;
  int? entryNo;
  String? reportName;
  String? reportDocumentNo;
  String? startDate;
  String? endDate;

  AccountStatementReport(
      {this.odataContext,
        this.odataEtag,
        this.entryNo,
        this.reportName,
        this.reportDocumentNo,
        this.startDate,
        this.endDate});

  AccountStatementReport.fromJson(Map<String, dynamic> json) {
    odataContext = json['@odata.context'];
    odataEtag = json['@odata.etag'];
    entryNo = json['entryNo'];
    reportName = json['reportName'];
    reportDocumentNo = json['reportDocumentNo'];
    startDate = json['startDate'];
    endDate = json['endDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['@odata.context'] = this.odataContext;
    data['@odata.etag'] = this.odataEtag;
    data['entryNo'] = this.entryNo;
    data['reportName'] = this.reportName;
    data['reportDocumentNo'] = this.reportDocumentNo;
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    return data;
  }
}