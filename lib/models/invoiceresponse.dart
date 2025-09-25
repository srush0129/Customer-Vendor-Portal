class InvoiceResponse {
  String? odataContext;
  List<InvoiceResponseList>? value;

  InvoiceResponse({this.odataContext, this.value});

  InvoiceResponse.fromJson(Map<String, dynamic> json) {
    odataContext = json['@odata.context'];
    if (json['value'] != null) {
      value = <InvoiceResponseList>[];
      json['value'].forEach((v) {
        value!.add(new InvoiceResponseList.fromJson(v));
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

class InvoiceResponseList {
  String? odataEtag;
  String? documentNo;
  dynamic? lineNo;
  String? buyFromVendorNo;
  String? postingDate;
  String? dueDateGDate;
  String? vendorInvoiceNoGDec;
  String? orderNo;
  String? purchaserDescGTxt;
  String? paymentTermsDescGTxt;
  String? description;
  String? description2;
  dynamic? quantity;
  String? uom;
  dynamic? unitcost;
  dynamic? lineDiscount;
  dynamic? lineAmount;
  dynamic? invDiscountAmount;
  dynamic? amount;
  dynamic? gSTAmountGDec;
  dynamic? tDSAmountGDec;
  dynamic? netAmountGDec;
  String? currencyCodeGCode;

  InvoiceResponseList(
      {this.odataEtag,
        this.documentNo,
        this.lineNo,
        this.buyFromVendorNo,
        this.postingDate,
        this.dueDateGDate,
        this.vendorInvoiceNoGDec,
        this.orderNo,
        this.purchaserDescGTxt,
        this.paymentTermsDescGTxt,
        this.description,
        this.description2,
        this.quantity,
        this.uom,
        this.unitcost,
        this.lineDiscount,
        this.lineAmount,
        this.invDiscountAmount,
        this.amount,
        this.gSTAmountGDec,
        this.tDSAmountGDec,
        this.netAmountGDec,
        this.currencyCodeGCode});

  InvoiceResponseList.fromJson(Map<String, dynamic> json) {
    odataEtag = json['@odata.etag'];
    documentNo = json['documentNo'];
    lineNo = json['lineNo'];
    buyFromVendorNo = json['buyFromVendorNo'];
    postingDate = json['postingDate'];
    dueDateGDate = json['DueDate_gDate'];
    vendorInvoiceNoGDec = json['VendorInvoiceNo_gDec'];
    orderNo = json['orderNo'];
    purchaserDescGTxt = json['PurchaserDesc_gTxt'];
    paymentTermsDescGTxt = json['PaymentTermsDesc_gTxt'];
    description = json['description'];
    description2 = json['description2'];
    quantity = json['quantity'];
    uom = json['uom'];
    unitcost = json['unitcost'];
    lineDiscount = json['lineDiscount'];
    lineAmount = json['lineAmount'];
    invDiscountAmount = json['invDiscountAmount'];
    amount = json['amount'];
    gSTAmountGDec = json['GSTAmount_gDec'];
    tDSAmountGDec = json['TDSAmount_gDec'];
    netAmountGDec = json['NetAmount_gDec'];
    currencyCodeGCode = json['CurrencyCode_gCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['@odata.etag'] = this.odataEtag;
    data['documentNo'] = this.documentNo;
    data['lineNo'] = this.lineNo;
    data['buyFromVendorNo'] = this.buyFromVendorNo;
    data['postingDate'] = this.postingDate;
    data['DueDate_gDate'] = this.dueDateGDate;
    data['VendorInvoiceNo_gDec'] = this.vendorInvoiceNoGDec;
    data['orderNo'] = this.orderNo;
    data['PurchaserDesc_gTxt'] = this.purchaserDescGTxt;
    data['PaymentTermsDesc_gTxt'] = this.paymentTermsDescGTxt;
    data['description'] = this.description;
    data['description2'] = this.description2;
    data['quantity'] = this.quantity;
    data['uom'] = this.uom;
    data['unitcost'] = this.unitcost;
    data['lineDiscount'] = this.lineDiscount;
    data['lineAmount'] = this.lineAmount;
    data['invDiscountAmount'] = this.invDiscountAmount;
    data['amount'] = this.amount;
    data['GSTAmount_gDec'] = this.gSTAmountGDec;
    data['TDSAmount_gDec'] = this.tDSAmountGDec;
    data['NetAmount_gDec'] = this.netAmountGDec;
    data['CurrencyCode_gCode'] = this.currencyCodeGCode;
    return data;
  }
}
