class PurchaseReceipt {
  String? odataContext;
  List<PurchaseReceiptList>? value;

  PurchaseReceipt({this.odataContext, this.value});

  PurchaseReceipt.fromJson(Map<String, dynamic> json) {
    odataContext = json['@odata.context'];
    if (json['value'] != null) {
      value = <PurchaseReceiptList>[];
      json['value'].forEach((v) {
        value!.add(new PurchaseReceiptList.fromJson(v));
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

class PurchaseReceiptList {
  String? odataEtag;
  String? documentNo;
  int? lineNo;
  String? buyFromVendorNo;
  String? postingDate;
  String? shipmentNoGCode;
  String? vendorOrdernoGCode;
  String? orderNo;
  String? description;
  String? description2;
  int? quantity;
  String? uom;

  PurchaseReceiptList(
      {this.odataEtag,
        this.documentNo,
        this.lineNo,
        this.buyFromVendorNo,
        this.postingDate,
        this.shipmentNoGCode,
        this.vendorOrdernoGCode,
        this.orderNo,
        this.description,
        this.description2,
        this.quantity,
        this.uom});

  PurchaseReceiptList.fromJson(Map<String, dynamic> json) {
    odataEtag = json['@odata.etag'];
    documentNo = json['documentNo'];
    lineNo = json['lineNo'];
    buyFromVendorNo = json['buyFromVendorNo'];
    postingDate = json['postingDate'];
    shipmentNoGCode = json['ShipmentNo_gCode'];
    vendorOrdernoGCode = json['VendorOrderno_gCode'];
    orderNo = json['orderNo'];
    description = json['description'];
    description2 = json['description2'];
    quantity = json['quantity'];
    uom = json['uom'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['@odata.etag'] = this.odataEtag;
    data['documentNo'] = this.documentNo;
    data['lineNo'] = this.lineNo;
    data['buyFromVendorNo'] = this.buyFromVendorNo;
    data['postingDate'] = this.postingDate;
    data['ShipmentNo_gCode'] = this.shipmentNoGCode;
    data['VendorOrderno_gCode'] = this.vendorOrdernoGCode;
    data['orderNo'] = this.orderNo;
    data['description'] = this.description;
    data['description2'] = this.description2;
    data['quantity'] = this.quantity;
    data['uom'] = this.uom;
    return data;
  }
}
