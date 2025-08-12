import 'dart:convert';

class ForgetPasswordModel {
  String? status;
  String? redirect;
  String? redirectId;
  int? otpLen;
  Data? data;
  String? msg;

  ForgetPasswordModel({
    this.status,
    this.redirect,
    this.redirectId,
    this.otpLen,
    this.data,
    this.msg,
  });

  factory ForgetPasswordModel.fromJson(String str) => ForgetPasswordModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ForgetPasswordModel.fromMap(Map<String, dynamic> json) => ForgetPasswordModel(
    status: json["status"],
    redirect: json["redirect"],
    redirectId: json["redirect_id"],
    otpLen:  json.containsKey('otpLen')?int.parse(json["otpLen"].toString()):null,
    data: json.containsKey('data')? Data.fromMap(json["data"]):null,
    msg: json["msg"],
  );

  Map<String, dynamic> toMap() => {
    "status": status,
    "redirect": redirect,
    "redirect_id": redirectId,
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
    userDetails: json.containsKey('userDetails')?UserDetails.fromMap(json["userDetails"]):null,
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
    userId: json.containsKey('userId')?int.parse(json["userId"].toString()):null,
    userEmail: json["userEmail"],
  );

  Map<String, dynamic> toMap() => {
    "userId": userId,
    "userEmail": userEmail,
  };
}
