class GetUserDetailsModel {
  final String status;
  final String msg;
  final UserData data;

  GetUserDetailsModel({
    required this.status,
    required this.msg,
    required this.data,
  });

  factory GetUserDetailsModel.fromJson(Map<String, dynamic> json) {
    return GetUserDetailsModel(
      status: json['status'] ?? '',
      msg: json['msg'] ?? '',
      data: UserData.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'msg': msg,
      'data': data.toJson(),
    };
  }
}

class UserData {
  final int loginUserId;
  final int productId;
  final String loginUserName;
  final String loginUserUsername;
  final String loginUserProfileImage;
  final String loginUserEmail;
  final String loginUserJoinDate;

  UserData({
    required this.loginUserId,
    required this.productId,
    required this.loginUserName,
    required this.loginUserUsername,
    required this.loginUserProfileImage,
    required this.loginUserEmail,
    required this.loginUserJoinDate,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      loginUserId: json['login_user_Id'] ?? 0,
      productId: json['product_Id'] ?? 0,
      loginUserName: json['login_user_Name'] ?? '',
      loginUserUsername: json['login_user_Username'] ?? '',
      loginUserProfileImage: json['login_user_Profile_Image'] ?? '',
      loginUserEmail: json['login_user_Email'] ?? '',
      loginUserJoinDate: json['login_user_JoinDate'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'login_user_Id': loginUserId,
      'product_Id': productId,
      'login_user_Name': loginUserName,
      'login_user_Username': loginUserUsername,
      'login_user_Profile_Image': loginUserProfileImage,
      'login_user_Email': loginUserEmail,
      'login_user_JoinDate': loginUserJoinDate,
    };
  }
}
