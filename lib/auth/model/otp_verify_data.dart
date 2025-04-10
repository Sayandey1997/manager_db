import 'dart:convert';

class OtpVerifyModel {
  String? status;
  String? msg;
  String? redirect;

  OtpVerifyModel({
    this.status,
    this.msg,
    this.redirect,
  });

  factory OtpVerifyModel.fromJson(String str) => OtpVerifyModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory OtpVerifyModel.fromMap(Map<String, dynamic> json) => OtpVerifyModel(
    status: json["status"],
    msg: json["msg"],
    redirect: json["redirect"],
  );

  Map<String, dynamic> toMap() => {
    "status": status,
    "msg": msg,
    "redirect": redirect,
  };
}
