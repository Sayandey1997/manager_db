import 'dart:convert';

class LoginModel {
  String? status;
  String? redirect;
  int? redirectId;
  String? msg;
  Data? data;

  LoginModel({
    this.status,
    this.redirect,
    this.redirectId,
    this.msg,
    this.data,
  });

  factory LoginModel.fromJson(String str) => LoginModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory LoginModel.fromMap(Map<String, dynamic> json) => LoginModel(
    status: json["status"],
    redirect: json["redirect"],
    redirectId: json.containsKey('redirect_id') ? int.tryParse(json["redirect_id"].toString()) : null,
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
  String? token;
  String? newToken;
  UserDetails? userDetails;

  Data({
    this.token,
    this.newToken,
    this.userDetails,
  });

  factory Data.fromJson(String str) => Data.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Data.fromMap(Map<String, dynamic> json) => Data(
    token: json["token"],
    newToken: json["new_token"],
    userDetails: json["userDetails"] == null ? null : UserDetails.fromMap(json["userDetails"]),
  );

  Map<String, dynamic> toMap() => {
    "token": token,
    "new_token": newToken,
    "userDetails": userDetails?.toMap(),
  };
}

class UserDetails {
  int? userId;
  String? userEmail;
  String? userName;

  UserDetails({
    this.userId,
    this.userEmail,
    this.userName,
  });

  factory UserDetails.fromJson(String str) => UserDetails.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UserDetails.fromMap(Map<String, dynamic> json) => UserDetails(
    userId:json.containsKey('userId')? int.tryParse(json["userId"].toString()):null,
    userEmail: json["userEmail"],
    userName: json["userName"],
  );

  Map<String, dynamic> toMap() => {
    "userId": userId,
    "userEmail": userEmail,
    "userName": userName,
  };
}
