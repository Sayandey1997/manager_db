import 'dart:convert';

class SearchInviteMemberDataModel {
  String? status;
  String? msg;
  List<SearchUser>? data;

  SearchInviteMemberDataModel({
    this.status,
    this.msg,
    this.data,
  });

  factory SearchInviteMemberDataModel.fromJson(String str) => SearchInviteMemberDataModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory SearchInviteMemberDataModel.fromMap(Map<String, dynamic> json) => SearchInviteMemberDataModel(
    status: json["status"],
    msg: json["msg"],
    data: json["data"] == null ? [] : List<SearchUser>.from(json["data"]!.map((x) => SearchUser.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "status": status,
    "msg": msg,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toMap())),
  };
}

class SearchUser {
  String? loginUserId;
  String? loginUserName;
  String? loginUserEmail;
  String? loginUserProfileImage;
  String? access;
  String? userRole;
  String? userRoleId;

  SearchUser({
    this.loginUserId,
    this.loginUserName,
    this.loginUserEmail,
    this.loginUserProfileImage,
    this.access,
    this.userRole,
    this.userRoleId,
  });
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is SearchUser &&
              runtimeType == other.runtimeType &&
              loginUserEmail == other.loginUserEmail;

  @override
  int get hashCode => loginUserEmail.hashCode;

  factory SearchUser.fromJson(String str) => SearchUser.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory SearchUser.fromMap(Map<String, dynamic> json) => SearchUser(
    loginUserId: json["login_user_Id"],
    loginUserName: json["login_user_Name"],
    loginUserEmail: json["login_user_Email"],
    loginUserProfileImage: json["login_user_Profile_Image"],
    access: json["access"],
  );

  Map<String, dynamic> toMap() => {
    "login_user_Id": loginUserId,
    "login_user_Name": loginUserName,
    "login_user_Email": loginUserEmail,
    "login_user_Profile_Image": loginUserProfileImage,
    "access": access,
  };
}
