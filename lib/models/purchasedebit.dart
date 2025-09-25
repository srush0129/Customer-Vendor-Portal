class PurchaseDebitNotes {
  String? odataContext;
  List<PurchaseDebitList>? value;

  PurchaseDebitNotes({this.odataContext, this.value});

  PurchaseDebitNotes.fromJson(Map<String, dynamic> json) {
    odataContext = json['@odata.context'];
    if (json['value'] != null) {
      value = <PurchaseDebitList>[];
      json['value'].forEach((v) {
        value!.add(new PurchaseDebitList.fromJson(v));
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

class PurchaseDebitList {
  String? odataEtag;
  String? documentNo;
  int? lineNo;
  String? buyFromVendorNo;
  String? postingDate;
  String? vendorCreditMemoNoGCode;
  String? reasonDescGTxt;
  String? description;
  String? description2;
  int? quantity;
  String? uom;
  int? unitcost;
  int? amount;
  int? gstAmountGDec;
  int? tDSAmountGDec;
  int? netamountGDec;
  String? currencyCodeGCode;

  PurchaseDebitList(
      {this.odataEtag,
        this.documentNo,
        this.lineNo,
        this.buyFromVendorNo,
        this.postingDate,
        this.vendorCreditMemoNoGCode,
        this.reasonDescGTxt,
        this.description,
        this.description2,
        this.quantity,
        this.uom,
        this.unitcost,
        this.amount,
        this.gstAmountGDec,
        this.tDSAmountGDec,
        this.netamountGDec,
        this.currencyCodeGCode});

  PurchaseDebitList.fromJson(Map<String, dynamic> json) {
    odataEtag = json['@odata.etag'];
    documentNo = json['documentNo'];
    lineNo = json['lineNo'];
    buyFromVendorNo = json['buyFromVendorNo'];
    postingDate = json['postingDate'];
    vendorCreditMemoNoGCode = json['VendorCreditMemoNo_gCode'];
    reasonDescGTxt = json['ReasonDesc_gTxt'];
    description = json['description'];
    description2 = json['description2'];
    quantity = json['quantity'];
    uom = json['uom'];
    unitcost = json['unitcost'];
    amount = json['amount'];
    gstAmountGDec = json['gstAmount_gDec'];
    tDSAmountGDec = json['tDSAmount_gDec'];
    netamountGDec = json['netamount_gDec'];
    currencyCodeGCode = json['currencyCode_gCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['@odata.etag'] = this.odataEtag;
    data['documentNo'] = this.documentNo;
    data['lineNo'] = this.lineNo;
    data['buyFromVendorNo'] = this.buyFromVendorNo;
    data['postingDate'] = this.postingDate;
    data['VendorCreditMemoNo_gCode'] = this.vendorCreditMemoNoGCode;
    data['ReasonDesc_gTxt'] = this.reasonDescGTxt;
    data['description'] = this.description;
    data['description2'] = this.description2;
    data['quantity'] = this.quantity;
    data['uom'] = this.uom;
    data['unitcost'] = this.unitcost;
    data['amount'] = this.amount;
    data['gstAmount_gDec'] = this.gstAmountGDec;
    data['tDSAmount_gDec'] = this.tDSAmountGDec;
    data['netamount_gDec'] = this.netamountGDec;
    data['currencyCode_gCode'] = this.currencyCodeGCode;
    return data;
  }
}
