import 'dart:convert';

class OtpVerifyModel {
  String? status;
  String? msg;
  String? redirect;
  Data? data;

  OtpVerifyModel({
    this.status,
    this.msg,
    this.redirect,
    this.data,
  });

  factory OtpVerifyModel.fromJson(String str) => OtpVerifyModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory OtpVerifyModel.fromMap(Map<String, dynamic> json) => OtpVerifyModel(
    status: json["status"],
    msg: json["msg"],
    redirect: json["redirect"],
    data: json["data"] == null ? null : Data.fromMap(json["data"]),
  );

  Map<String, dynamic> toMap() => {
    "status": status,
    "msg": msg,
    "redirect": redirect,
    "data": data?.toMap(),
  };
}

class Data {
  UserDetails? userDetails;
  String? token;
  String? newToken;

  Data({
    this.userDetails,
    this.token,
    this.newToken,
  });

  factory Data.fromJson(String str) => Data.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Data.fromMap(Map<String, dynamic> json) => Data(
    userDetails: json["userDetails"] == null ? null : UserDetails.fromMap(json["userDetails"]),
    token: json["token"],
    newToken: json["new_token"],
  );

  Map<String, dynamic> toMap() => {
    "userDetails": userDetails?.toMap(),
    "token": token,
    "new_token": newToken,
  };
}

class UserDetails {
  int? userId;
  String? userEmail;

  UserDetails({
    this.userId,
    this.userEmail,
  });

  factory UserDetails.fromJson(String str) => UserDetails.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UserDetails.fromMap(Map<String, dynamic> json) => UserDetails(
    userId: int.tryParse(json["userId"]),
    userEmail: json["userEmail"],
  );

  Map<String, dynamic> toMap() => {
    "userId": userId,
    "userEmail": userEmail,
  };
}
