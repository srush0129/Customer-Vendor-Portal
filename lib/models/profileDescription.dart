class Profile_Description {
  String? odataContext;
  List<Value>? value;

  Profile_Description({this.odataContext, this.value});

  Profile_Description.fromJson(Map<String, dynamic> json) {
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
  String? no;
  String? name;
  String? name2;
  String? mobilePhoneNo;
  String? address;
  String? address2;
  int? balance;
  int? balanceLCY;
  String? city;
  String? postCode;
  int? payments;
  int? amtRcdNotInvoiced;
  int? outstandingOrders;
  int? balanceDue;
  String? gstVendorType;
  String? gstRegistrationNo;
  String? pANNo;
  String? image;
  String? purchaserNameGTxt;
  String? countryGTxt;
  String? assesseeGTxt;
  String? responsibilityCenterGTxt;
  String? paymenttermsGTxt;
  String? eMail;
  String? homePage;
  String? gLSLcyCode;
  String? gLSLocalCurrencySymbolGTxt;

  Value(
      {this.odataEtag,
        this.no,
        this.name,
        this.name2,
        this.mobilePhoneNo,
        this.address,
        this.address2,
        this.balance,
        this.balanceLCY,
        this.city,
        this.postCode,
        this.payments,
        this.amtRcdNotInvoiced,
        this.outstandingOrders,
        this.balanceDue,
        this.gstVendorType,
        this.gstRegistrationNo,
        this.pANNo,
        this.image,
        this.purchaserNameGTxt,
        this.countryGTxt,
        this.assesseeGTxt,
        this.responsibilityCenterGTxt,
        this.paymenttermsGTxt,
        this.eMail,
        this.homePage,
        this.gLSLcyCode,
        this.gLSLocalCurrencySymbolGTxt});

  Value.fromJson(Map<String, dynamic> json) {
    odataEtag = json['@odata.etag'];
    no = json['no'];
    name = json['name'];
    name2 = json['name2'];
    mobilePhoneNo = json['mobilePhoneNo'];
    address = json['address'];
    address2 = json['address2'];
    balance = json['balance'];
    balanceLCY = json['balanceLCY'];
    city = json['city'];
    postCode = json['postCode'];
    payments = json['payments'];
    amtRcdNotInvoiced = json['amtRcdNotInvoiced'];
    outstandingOrders = json['outstandingOrders'];
    balanceDue = json['balanceDue'];
    gstVendorType = json['gstVendorType'];
    gstRegistrationNo = json['gstRegistrationNo'];
    pANNo = json['pANNo'];
    image = json['image'];
    purchaserNameGTxt = json['PurchaserName_gTxt'];
    countryGTxt = json['Country_gTxt'];
    assesseeGTxt = json['Assessee_gTxt'];
    responsibilityCenterGTxt = json['ResponsibilityCenter_gTxt'];
    paymenttermsGTxt = json['Paymentterms_gTxt'];
    eMail = json['eMail'];
    homePage = json['homePage'];
    gLSLcyCode = json['GLSLcyCode'];
    gLSLocalCurrencySymbolGTxt = json['GLSLocalCurrencySymbol_gTxt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['@odata.etag'] = this.odataEtag;
    data['no'] = this.no;
    data['name'] = this.name;
    data['name2'] = this.name2;
    data['mobilePhoneNo'] = this.mobilePhoneNo;
    data['address'] = this.address;
    data['address2'] = this.address2;
    data['balance'] = this.balance;
    data['balanceLCY'] = this.balanceLCY;
    data['city'] = this.city;
    data['postCode'] = this.postCode;
    data['payments'] = this.payments;
    data['amtRcdNotInvoiced'] = this.amtRcdNotInvoiced;
    data['outstandingOrders'] = this.outstandingOrders;
    data['balanceDue'] = this.balanceDue;
    data['gstVendorType'] = this.gstVendorType;
    data['gstRegistrationNo'] = this.gstRegistrationNo;
    data['pANNo'] = this.pANNo;
    data['image'] = this.image;
    data['PurchaserName_gTxt'] = this.purchaserNameGTxt;
    data['Country_gTxt'] = this.countryGTxt;
    data['Assessee_gTxt'] = this.assesseeGTxt;
    data['ResponsibilityCenter_gTxt'] = this.responsibilityCenterGTxt;
    data['Paymentterms_gTxt'] = this.paymenttermsGTxt;
    data['eMail'] = this.eMail;
    data['homePage'] = this.homePage;
    data['GLSLcyCode'] = this.gLSLcyCode;
    data['GLSLocalCurrencySymbol_gTxt'] = this.gLSLocalCurrencySymbolGTxt;
    return data;
  }
}
