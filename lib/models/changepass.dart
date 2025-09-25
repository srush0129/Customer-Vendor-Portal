import 'dart:convert';

class ChangePassword {
  String? odataContext;
  String? odataEtag;
  int? entryNo;
  String? uerIDiCod;
  String? passwordiCod;
  String? newPasswordiCod;

  ChangePassword({
    this.odataContext,
    this.odataEtag,
    this.entryNo,
    this.uerIDiCod,
    this.passwordiCod,
    this.newPasswordiCod,
  });

  factory ChangePassword.fromRawJson(String str) => ChangePassword.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ChangePassword.fromJson(Map<String, dynamic> json) => ChangePassword(
    odataContext: json["@odata.context"],
    odataEtag: json["@odata.etag"],
    entryNo: json["entryNo"],
    uerIDiCod: json["uerIDiCod"],
    passwordiCod: json["passwordiCod"],
    newPasswordiCod: json["newPasswordiCod"],
  );

  Map<String, dynamic> toJson() => {
    "@odata.context": odataContext,
    "@odata.etag": odataEtag,
    "entryNo": entryNo,
    "uerIDiCod": uerIDiCod,
    "passwordiCod": passwordiCod,
    "newPasswordiCod": newPasswordiCod,
  };
}
