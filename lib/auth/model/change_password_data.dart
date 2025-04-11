import 'dart:convert';

class ChangePasswordModel {
  String? status;
  String? redirect;
  String? msg;
  Data? data;

  ChangePasswordModel({
    this.status,
    this.redirect,
    this.msg,
    this.data,
  });

  factory ChangePasswordModel.fromJson(String str) => ChangePasswordModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ChangePasswordModel.fromMap(Map<String, dynamic> json) => ChangePasswordModel(
    status: json["status"],
    redirect: json["redirect"],
    msg: json["msg"],
    data: json["data"] == null ? null : Data.fromMap(json["data"]),
  );

  Map<String, dynamic> toMap() => {
    "status": status,
    "redirect": redirect,
    "msg": msg,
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
  String? userName;

  UserDetails({
    this.userId,
    this.userEmail,
    this.userName
  });

  factory UserDetails.fromJson(String str) => UserDetails.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UserDetails.fromMap(Map<String, dynamic> json) => UserDetails(
    userId: json["userId"],
    userEmail: json["userEmail"],
    userName: json["userName"],
  );

  Map<String, dynamic> toMap() => {
    "userId": userId,
    "userEmail": userEmail,
    "userName": userName,
  };
}
