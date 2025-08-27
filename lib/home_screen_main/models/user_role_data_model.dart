import 'dart:convert';

class UserRoleDataModel {
  String? status;
  String? msg;
  List<UserRoleData>? data;

  UserRoleDataModel({
    this.status,
    this.msg,
    this.data,
  });

  factory UserRoleDataModel.fromJson(String str) => UserRoleDataModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UserRoleDataModel.fromMap(Map<String, dynamic> json) => UserRoleDataModel(
    status: json["status"],
    msg: json["msg"],
    data: json["data"] == null ? [] : List<UserRoleData>.from(json["data"]!.map((x) => UserRoleData.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "status": status,
    "msg": msg,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toMap())),
  };
}

class UserRoleData {
  String? roleId;
  String? roleName;

  UserRoleData({
    this.roleId,
    this.roleName,
  });

  factory UserRoleData.fromJson(String str) => UserRoleData.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UserRoleData.fromMap(Map<String, dynamic> json) => UserRoleData(
    roleId: json["role_id"],
    roleName: json["role_name"],
  );

  Map<String, dynamic> toMap() => {
    "role_id": roleId,
    "role_name": roleName,
  };
}
