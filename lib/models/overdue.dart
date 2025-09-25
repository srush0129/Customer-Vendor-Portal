class Overdue {
  String? odataContext;
  List<OverdueList>? value;

  Overdue({this.odataContext, this.value});

  Overdue.fromJson(Map<String, dynamic> json) {
    odataContext = json['@odata.context'];
    if (json['value'] != null) {
      value = <OverdueList>[];
      json['value'].forEach((v) {
        value!.add(new OverdueList.fromJson(v));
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

class OverdueList {
  String? odataEtag;
  int? entryNo;
  String? vendorNo;
  String? postingDate;
  String? dueDate;
  String? externalDocumentNo;
  String? documentNo;
  int? totalTDSIncludingSHECESS;
  int? amount;
  int? remainingAmount;
  int? remainingamountGDec;
  int? amountGDec;
  String? currencyCodeGCode;

  OverdueList(
      {this.odataEtag,
        this.entryNo,
        this.vendorNo,
        this.postingDate,
        this.dueDate,
        this.externalDocumentNo,
        this.documentNo,
        this.totalTDSIncludingSHECESS,
        this.amount,
        this.remainingAmount,
        this.remainingamountGDec,
        this.amountGDec,
        this.currencyCodeGCode});

  OverdueList.fromJson(Map<String, dynamic> json) {
    odataEtag = json['@odata.etag'];
    entryNo = json['entryNo'];
    vendorNo = json['vendorNo'];
    postingDate = json['postingDate'];
    dueDate = json['dueDate'];
    externalDocumentNo = json['externalDocumentNo'];
    documentNo = json['documentNo'];
    totalTDSIncludingSHECESS = json['totalTDSIncludingSHECESS'];
    amount = json['amount'];
    remainingAmount = json['remainingAmount'];
    remainingamountGDec = json['remainingamount_gDec'];
    amountGDec = json['amount_gDec'];
    currencyCodeGCode = json['CurrencyCode_gCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['@odata.etag'] = this.odataEtag;
    data['entryNo'] = this.entryNo;
    data['vendorNo'] = this.vendorNo;
    data['postingDate'] = this.postingDate;
    data['dueDate'] = this.dueDate;
    data['externalDocumentNo'] = this.externalDocumentNo;
    data['documentNo'] = this.documentNo;
    data['totalTDSIncludingSHECESS'] = this.totalTDSIncludingSHECESS;
    data['amount'] = this.amount;
    data['remainingAmount'] = this.remainingAmount;
    data['remainingamount_gDec'] = this.remainingamountGDec;
    data['amount_gDec'] = this.amountGDec;
    data['CurrencyCode_gCode'] = this.currencyCodeGCode;
    return data;
  }
}
