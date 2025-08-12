import 'dart:convert';
class SignupModel {
  String? status;
  String? redirect;
  int? redirectId;
  int? otpLen;
  Data? data;
  String? msg;

  SignupModel({
    this.status,
    this.redirect,
    this.redirectId,
    this.otpLen,
    this.data,
    this.msg,
  });

  factory SignupModel.fromJson(String str) => SignupModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory SignupModel.fromMap(Map<String, dynamic> json) => SignupModel(
    status: json["status"],
    redirect: json["redirect"],
    redirectId:json.containsKey('redirect_id') ? int.parse(json["redirect_id"].toString()) :null,
     otpLen:json.containsKey('otpLen')?int.parse(json["otpLen"].toString()):null,
     data: json["data"] == null ? null : Data.fromMap(json["data"]),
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
    userDetails: json["userDetails"] == null ? null : UserDetails.fromMap(json["userDetails"]),
    token:json.containsKey('token') ? json["token"]:null,
    newToken: json.containsKey('new_token')?json["new_token"]:null,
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
    userId:json.containsKey('userId') ? int.parse(json["userId"].toString()):null,
    userEmail: json["userEmail"],
  );

  Map<String, dynamic> toMap() => {
    "userId": userId,
    "userEmail": userEmail,
  };
}





