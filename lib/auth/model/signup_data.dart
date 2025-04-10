///new

import 'dart:convert';

class SignupModel {
  String? status;
  String? redirect;
  int? otpLen;
  Data? data;
  String? msg;

  SignupModel({
    this.status,
    this.redirect,
    this.otpLen,
    this.data,
    this.msg,
  });

  factory SignupModel.fromJson(String str) => SignupModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory SignupModel.fromMap(Map<String, dynamic> json) => SignupModel(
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

  Data({
    this.userDetails,
    this.token,
  });

  factory Data.fromJson(String str) => Data.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Data.fromMap(Map<String, dynamic> json) => Data(
    userDetails: json["userDetails"] == null ? null : UserDetails.fromMap(json["userDetails"]),
    token: json["token"],
  );

  Map<String, dynamic> toMap() => {
    "userDetails": userDetails?.toMap(),
    "token": token,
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
    userName:json["userName"]
  );

  Map<String, dynamic> toMap() => {
    "userId": userId,
    "userEmail": userEmail,
    "userName":userName
  };
}




///old

class RegistrationModel {
  RegistrationModel({
    this.status,
    this.msg,
    this.token,
    this.userId,
    this.prj,
    this.userConfig,
    this.config,
    this.user,
  });

  final String? status;
  final String? msg;
  final String? token;
  final int? userId;
  final String? prj;
  final String? config;
  final UserConfig? userConfig;
  final User? user;


  RegistrationModel copyWith({
    String? status,
    String? msg,
    String? token,
    int? userId,
    String? prj,
    UserConfig? userConfig,
    String? config,
    User? user,
  }) {
    return RegistrationModel(
      status: status ?? this.status,
      msg: msg ?? this.msg,
      token: token ?? this.token,
      userId: userId ?? this.userId,
      prj: prj ?? this.prj,
      userConfig: userConfig ?? this.userConfig,
      config: config ?? this.config,
      user: user ?? this.user,
    );
  }

  factory RegistrationModel.fromJson(Map<String, dynamic> json) {
    return RegistrationModel(
      status: json["status"],
      msg: json["msg"],
      token: json["token"],
      userId: json["userId"],
      prj: json["prj"],
      config: json["config"],
      userConfig: json["user_config"] == null ? null : UserConfig.fromJson(json["user_config"]),
      user: json["user"] == null ? null : User.fromJson(json["user"]),
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "token": token,
    "userId": userId,
    "prj": prj,
    "config":config,
    "user_config": userConfig?.toJson(),
    "user": user?.toJson(),
  };

  @override
  String toString() {
    return "$status, $msg, $token, $userId, $prj, $config,$userConfig, $user";
  }
}

class UserConfig {
  UserConfig({
    this.userId,
    this.prj,
  });

  final int? userId;
  final List<dynamic>? prj;

  UserConfig copyWith({
    int? userId,
    List<dynamic>? prj,
  }) {
    return UserConfig(
      userId: userId ?? this.userId,
      prj: prj ?? this.prj,
    );
  }

  factory UserConfig.fromJson(Map<String, dynamic> json) {
    return UserConfig(
      userId: json["userId"],
      prj: json["prj"] == null ? [] : List<dynamic>.from(json["prj"]!.map((x) => x)),
    );
  }

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "prj": prj!.map((x) => x).toList(),
  };

  @override
  String toString() {
    return "$userId, $prj, ";
  }
}
class User {
  User({
    this.id,
    this.name,
  });

  final int? id;
  final String? name;

  User copyWith({
    int? id,
    String? name,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["id"],
      name: json["name"],
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
  };

  @override
  String toString() {
    return "$id, $name";
  }
}





