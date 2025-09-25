class ReceivableByMonthWeek {
  String? odataContext;
  List<Value>? value;

  ReceivableByMonthWeek({this.odataContext, this.value});

  ReceivableByMonthWeek.fromJson(Map<String, dynamic> json) {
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
  String? source;
  String? vendorNo;
  String? ageBy;
  int? sequence;
  String? caption;
  String? startDate;
  String? endDate;
  int? amount;
  String? gLSLocalCurrencySymbolGTxt;
  String? gLSLcyCode;

  Value(
      {this.odataEtag,
        this.source,
        this.vendorNo,
        this.ageBy,
        this.sequence,
        this.caption,
        this.startDate,
        this.endDate,
        this.amount,
        this.gLSLocalCurrencySymbolGTxt,
        this.gLSLcyCode});

  Value.fromJson(Map<String, dynamic> json) {
    odataEtag = json['@odata.etag'];
    source = json['source'];
    vendorNo = json['vendorNo'];
    ageBy = json['ageBy'];
    sequence = json['sequence'];
    caption = json['caption'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    amount = json['amount'];
    gLSLocalCurrencySymbolGTxt = json['GLSLocalCurrencySymbol_gTxt'];
    gLSLcyCode = json['GLSLcyCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['@odata.etag'] = this.odataEtag;
    data['source'] = this.source;
    data['vendorNo'] = this.vendorNo;
    data['ageBy'] = this.ageBy;
    data['sequence'] = this.sequence;
    data['caption'] = this.caption;
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    data['amount'] = this.amount;
    data['GLSLocalCurrencySymbol_gTxt'] = this.gLSLocalCurrencySymbolGTxt;
    data['GLSLcyCode'] = this.gLSLcyCode;
    return data;
  }
}
