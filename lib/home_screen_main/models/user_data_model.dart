class UserDataModel {
  String status;
  String msg;
  List<UsersDatum> usersData;

  UserDataModel({
    required this.status,
    required this.msg,
    required this.usersData,
  });

  factory UserDataModel.fromJson(Map<String, dynamic> json) => UserDataModel(
        status: json["status"],
        msg: json["msg"],
        usersData: List<UsersDatum>.from(json["users_data"].map((x) => UsersDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "msg": msg,
        "users_data": List<dynamic>.from(usersData.map((x) => x.toJson())),
      };
}

class UsersDatum {
  String userName;
  String userEmail;
  String userImage;
  int userId;

  UsersDatum({
    required this.userName,
    required this.userEmail,
    required this.userImage,
    required this.userId,
  });

  factory UsersDatum.fromJson(Map<String, dynamic> json) => UsersDatum(
        userName: json["user_name"],
        userEmail: json["user_email"],
        userImage: json["user_image"],
        userId: json["user_id"],
      );

  Map<String, dynamic> toJson() => {
        "user_name": userName,
        "user_email": userEmail,
        "user_image": userImage,
        "user_id": userId,
      };

  @override
  bool operator ==(Object other) {
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is UsersDatum && /*other.userName == userName && */other.userEmail == userEmail;
  }

  @override
  int get hashCode => Object.hash(userEmail, userName);
}


