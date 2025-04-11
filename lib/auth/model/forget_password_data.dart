import 'dart:convert';

class ForgetPasswordModel {
  String? status;
  String? redirect;
  int? otpLen;
  Data? data;
  String? msg;

  ForgetPasswordModel({
    this.status,
    this.redirect,
    this.otpLen,
    this.data,
    this.msg,
  });

  factory ForgetPasswordModel.fromJson(String str) => ForgetPasswordModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ForgetPasswordModel.fromMap(Map<String, dynamic> json) => ForgetPasswordModel(
    status: json["status"],
    redirect: json["redirect"],
    otpLen: json["otpLen"],
    data: json["data"] == null ? null : Data.fromMap(json["data"]),
    msg: json["msg"],
  );

  Map<String, dynamic> toMap() => {
    "status": status,
    "redirect": redirect,
    "otpLen": otpLen,
    "data": data?.toMap(),
    "msg": msg,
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
    userId: json["userId"],
    userEmail: json["userEmail"],
  );

  Map<String, dynamic> toMap() => {
    "userId": userId,
    "userEmail": userEmail,
  };
}
