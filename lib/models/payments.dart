class Payments {
  String? odataContext;
  List<PaymentsList>? value;

  Payments({this.odataContext, this.value});

  Payments.fromJson(Map<String, dynamic> json) {
    odataContext = json['@odata.context'];
    if (json['value'] != null) {
      value = <PaymentsList>[];
      json['value'].forEach((v) {
        value!.add(new PaymentsList.fromJson(v));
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

class PaymentsList {
  String? odataEtag;
  int? entryNo;
  String? vendorNo;
  String? postingDate;
  String? documentNo;
  String? externalDocumentNo;
  String? paymentReference;
  String? currencyCode;
  String? checkNoGCode;
  String? cehckDateGDate;
  int? totalTDSIncludingSHECESS;
  int? amount;

  PaymentsList(
      {this.odataEtag,
        this.entryNo,
        this.vendorNo,
        this.postingDate,
        this.documentNo,
        this.externalDocumentNo,
        this.paymentReference,
        this.currencyCode,
        this.checkNoGCode,
        this.cehckDateGDate,
        this.totalTDSIncludingSHECESS,
        this.amount});

  PaymentsList.fromJson(Map<String, dynamic> json) {
    odataEtag = json['@odata.etag'];
    entryNo = json['entryNo'];
    vendorNo = json['vendorNo'];
    postingDate = json['postingDate'];
    documentNo = json['documentNo'];
    externalDocumentNo = json['externalDocumentNo'];
    paymentReference = json['paymentReference'];
    currencyCode = json['currencyCode'];
    checkNoGCode = json['CheckNo_gCode'];
    cehckDateGDate = json['CehckDate_gDate'];
    totalTDSIncludingSHECESS = json['totalTDSIncludingSHECESS'];
    amount = json['amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['@odata.etag'] = this.odataEtag;
    data['entryNo'] = this.entryNo;
    data['vendorNo'] = this.vendorNo;
    data['postingDate'] = this.postingDate;
    data['documentNo'] = this.documentNo;
    data['externalDocumentNo'] = this.externalDocumentNo;
    data['paymentReference'] = this.paymentReference;
    data['currencyCode'] = this.currencyCode;
    data['CheckNo_gCode'] = this.checkNoGCode;
    data['CehckDate_gDate'] = this.cehckDateGDate;
    data['totalTDSIncludingSHECESS'] = this.totalTDSIncludingSHECESS;
    data['amount'] = this.amount;
    return data;
  }
}
