class PurchaseOrders {
  String? odataContext;
  List<PurchaseOrderList>? value;

  PurchaseOrders({this.odataContext, this.value});

  PurchaseOrders.fromJson(Map<String, dynamic> json) {
    odataContext = json['@odata.context'];
    if (json['value'] != null) {
      value = <PurchaseOrderList>[];
      json['value'].forEach((v) {
        value!.add(new PurchaseOrderList.fromJson(v));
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

class PurchaseOrderList {
  String? odataEtag;
  String? documentType;
  String? orderNo;
  dynamic? lineNo;
  String? buyFromVendorNo;
  dynamic? completelyReceived;
  String? orderDate;
  String? promisedReceiptDate;
  String? quoteNoGCode;
  String? vendororderNoGDec;
  String? purchasername;
  String? paymentterms;
  String? description;
  String? description2;
  int? quantity;
  dynamic? outstandingQuantity;
  String? uom;
  dynamic? unitcost;
  dynamic? lineDiscount;
  dynamic? lineAmount;
  dynamic? invDiscountAmount;
  dynamic? amount;
  dynamic? gstAmount;
  dynamic? tDSAmountGDec;
  dynamic? totalExcl;
  dynamic? nettotal;
  String? currencyCode;
  String? status;

  PurchaseOrderList(
      {this.odataEtag,
        this.documentType,
        this.orderNo,
        this.lineNo,
        this.buyFromVendorNo,
        this.completelyReceived,
        this.orderDate,
        this.promisedReceiptDate,
        this.quoteNoGCode,
        this.vendororderNoGDec,
        this.purchasername,
        this.paymentterms,
        this.description,
        this.description2,
        this.quantity,
        this.outstandingQuantity,
        this.uom,
        this.unitcost,
        this.lineDiscount,
        this.lineAmount,
        this.invDiscountAmount,
        this.amount,
        this.gstAmount,
        this.tDSAmountGDec,
        this.totalExcl,
        this.nettotal,
        this.currencyCode,
        this.status});

  PurchaseOrderList.fromJson(Map<String, dynamic> json) {
    odataEtag = json['@odata.etag'];
    documentType = json['documentType'];
    orderNo = json['orderNo'];
    lineNo = json['lineNo'];
    buyFromVendorNo = json['buyFromVendorNo'];
    completelyReceived = json['completelyReceived'];
    orderDate = json['orderDate'];
    promisedReceiptDate = json['promisedReceiptDate'];
    quoteNoGCode = json['QuoteNo_gCode'];
    vendororderNoGDec = json['vendororderNo_gDec'];
    purchasername = json['purchasername'];
    paymentterms = json['paymentterms'];
    description = json['description'];
    description2 = json['description2'];
    quantity = json['quantity'];
    outstandingQuantity = json['outstandingQuantity'];
    uom = json['uom'];
    unitcost = json['unitcost'];
    lineDiscount = json['lineDiscount'];
    lineAmount = json['lineAmount'];
    invDiscountAmount = json['invDiscountAmount'];
    amount = json['amount'];
    gstAmount = json['gstAmount'];
    tDSAmountGDec = json['TDSAmount_gDec'];
    totalExcl = json['totalExcl'];
    nettotal = json['nettotal'];
    currencyCode = json['currencyCode'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['@odata.etag'] = this.odataEtag;
    data['documentType'] = this.documentType;
    data['orderNo'] = this.orderNo;
    data['lineNo'] = this.lineNo;
    data['buyFromVendorNo'] = this.buyFromVendorNo;
    data['completelyReceived'] = this.completelyReceived;
    data['orderDate'] = this.orderDate;
    data['promisedReceiptDate'] = this.promisedReceiptDate;
    data['QuoteNo_gCode'] = this.quoteNoGCode;
    data['vendororderNo_gDec'] = this.vendororderNoGDec;
    data['purchasername'] = this.purchasername;
    data['paymentterms'] = this.paymentterms;
    data['description'] = this.description;
    data['description2'] = this.description2;
    data['quantity'] = this.quantity;
    data['outstandingQuantity'] = this.outstandingQuantity;
    data['uom'] = this.uom;
    data['unitcost'] = this.unitcost;
    data['lineDiscount'] = this.lineDiscount;
    data['lineAmount'] = this.lineAmount;
    data['invDiscountAmount'] = this.invDiscountAmount;
    data['amount'] = this.amount;
    data['gstAmount'] = this.gstAmount;
    data['TDSAmount_gDec'] = this.tDSAmountGDec;
    data['totalExcl'] = this.totalExcl;
    data['nettotal'] = this.nettotal;
    data['currencyCode'] = this.currencyCode;
    data['status'] = this.status;
    return data;
  }
}
