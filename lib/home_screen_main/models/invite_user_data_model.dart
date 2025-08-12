class InviteUserDataModel {
  InviteUserDataModel({
    required this.status,
    required this.msg,
    required this.access,
    required this.user,
    required this.roles,
  });

  final String? status;
  final String? msg;
  final List<Access> access;
  final List<User> user;
  final List<Role> roles;

  InviteUserDataModel copyWith({
    String? status,
    String? msg,
    List<Access>? access,
    List<User>? user,
    List<Role>? roles,
  }) {
    return InviteUserDataModel(
      status: status ?? this.status,
      msg: msg ?? this.msg,
      access: access ?? this.access,
      user: user ?? this.user,
      roles: roles ?? this.roles,
    );
  }

  factory InviteUserDataModel.fromJson(Map<String, dynamic> json){
    return InviteUserDataModel(
      status: json["status"],
      msg: json["msg"],
      access: json["access"] == null ? [] : List<Access>.from(json["access"]!.map((x) => Access.fromJson(x))),
      user: json["user"] == null ? [] : List<User>.from(json["user"]!.map((x) => User.fromJson(x))),
      roles: json["roles"] == null ? [] : List<Role>.from(json["roles"]!.map((x) => Role.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "access": access.map((x) => x?.toJson()).toList(),
    "user": user.map((x) => x?.toJson()).toList(),
    "roles": roles.map((x) => x?.toJson()).toList(),
  };

}

class Access {
  Access({
    required this.loginUserId,
    required this.loginUserUsername,
    required this.role,
    required this.status,
    required this.accId,
  });

  String? loginUserId;
  String? loginUserUsername;
  String? role;
  String? status;
  String? accId;

  Access copyWith({
    String? loginUserId,
    String? loginUserUsername,
    String? role,
    String? status,
    String? accId,
  }) {
    return Access(
      loginUserId: loginUserId ?? this.loginUserId,
      loginUserUsername: loginUserUsername ?? this.loginUserUsername,
      role: role ?? this.role,
      status: status ?? this.status,
      accId: accId ?? this.accId,
    );
  }

  factory Access.fromJson(Map<String, dynamic> json){
    return Access(
      loginUserId: json["login_user_Id"],
      loginUserUsername: json["login_user_Username"],
      role: json["role"],
      status: json["status"],
      accId: json["accId"],
    );
  }

  Map<String, dynamic> toJson() => {
    "login_user_Id": loginUserId,
    "login_user_Username": loginUserUsername,
    "role": role,
    "status": status,
    "accId": accId,
  };

}

class Role {
  Role({
    required this.cmsRoleId,
    required this.cmsRoleName,
    this.cmsRoleViewName,
  });

  final String? cmsRoleId;
  final String? cmsRoleName;
  final String? cmsRoleViewName;

  Role copyWith({
    String? cmsRoleId,
    String? cmsRoleName,
    String? cmsRoleViewName,
  }) {
    return Role(
      cmsRoleId: cmsRoleId ?? this.cmsRoleId,
      cmsRoleName: cmsRoleName ?? this.cmsRoleName,
      cmsRoleViewName: this.cmsRoleViewName,
    );
  }

  factory Role.fromJson(Map<String, dynamic> json){
    return Role(
      cmsRoleId: json["cms_role_Id"],
      cmsRoleName: json["cms_role_name"],
    );
  }

  Map<String, dynamic> toJson() => {
    "cms_role_Id": cmsRoleId,
    "cms_role_name": cmsRoleName,
  };

}

class User {
  User({
    required this.loginUserId,
    required this.loginUserUsername,
    this.status = false,
  });

  final String? loginUserId;
  final String? loginUserUsername;
  final bool? status;

  User copyWith({
    String? loginUserId,
    String? loginUserUsername,
    bool? status,
  }) {
    return User(
      loginUserId: loginUserId ?? this.loginUserId,
      loginUserUsername: loginUserUsername ?? this.loginUserUsername,
      status: this.status
    );
  }

  factory User.fromJson(Map<String, dynamic> json){
    return User(
      loginUserId: json["login_user_Id"],
      loginUserUsername: json["login_user_Username"],
      // status: json["login_user_Username"],
    );
  }

  Map<String, dynamic> toJson() => {
    "login_user_Id": loginUserId,
    "login_user_Username": loginUserUsername,
  };

}
