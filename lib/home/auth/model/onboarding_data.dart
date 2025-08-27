import 'dart:convert';

class OnboardingDataModel {
  String? status;
  String? msg;
  String? redirect;
  int? redirectId;

  OnboardingDataModel({
    this.status,
    this.msg,
    this.redirect,
    this.redirectId,
  });

  factory OnboardingDataModel.fromJson(String str) => OnboardingDataModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory OnboardingDataModel.fromMap(Map<String, dynamic> json) => OnboardingDataModel(
    status: json["status"],
    msg: json["msg"],
    redirect: json["redirect"],
    redirectId: int.tryParse(json["redirect_id"]),
  );

  Map<String, dynamic> toMap() => {
    "status": status,
    "msg": msg,
    "redirect": redirect,
    "redirect_id": redirectId,
  };
}
