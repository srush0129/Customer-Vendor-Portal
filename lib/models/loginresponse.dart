import 'dart:convert';

class Loginresponse {
  String? odataContext;
  String? odataEtag;
  int? entryNo;
  String? userIdICod;
  String? passwordICod;
  String? loginTypevTxt;
  String? accountNovCod;
  String? accountNamevTxt;
  String? resultGTxt;

  Loginresponse({
     this.odataContext,
     this.odataEtag,
     this.entryNo,
     this.userIdICod,
     this.passwordICod,
     this.loginTypevTxt,
     this.accountNovCod,
     this.accountNamevTxt,
     this.resultGTxt,
  });

  factory Loginresponse.fromRawJson(String str) => Loginresponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Loginresponse.fromJson(Map<String, dynamic> json) => Loginresponse(
    odataContext: json["@odata.context"],
    odataEtag: json["@odata.etag"],
    entryNo: json["entryNo"],
    userIdICod: json["userID_iCod"],
    passwordICod: json["Password_iCod"],
    loginTypevTxt: json["loginTypevTxt"],
    accountNovCod: json["accountNovCod"],
    accountNamevTxt: json["accountNamevTxt"],
    resultGTxt: json["Result_gTxt"],
  );

  Map<String, dynamic> toJson() => {
    "@odata.context": odataContext,
    "@odata.etag": odataEtag,
    "entryNo": entryNo,
    "userID_iCod": userIdICod,
    "Password_iCod": passwordICod,
    "loginTypevTxt": loginTypevTxt,
    "accountNovCod": accountNovCod,
    "accountNamevTxt": accountNamevTxt,
    "Result_gTxt": resultGTxt,
  };
}
