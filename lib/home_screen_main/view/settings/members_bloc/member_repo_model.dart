/* class MembersResponse {
  final bool success;
  final List<Members> members;
  final String? message;

  MembersResponse({
    required this.success,
    required this.members,
    this.message,
  });

  factory MembersResponse.fromJson(Map<String, dynamic> json) {
    return MembersResponse(
      success: json['success'] ?? false,
      members: (json['members'] as List<dynamic>?)
          ?.map((e) => Members.fromJson(e))
          .toList() ??
          [],
      message: json['message'],
    );
  }
}

class Members {
  final int id;
  final String name;
  final String email;
  final String imgUrl;

  Members({
    required this.id,
    required this.name,
    required this.email,
    required this.imgUrl,
  });

  factory Members.fromJson(Map<String, dynamic> json) {
    return Members(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      imgUrl: json['imgUrl'],);
  }
} */


class MembersResponse {
  final bool success;
  final List<Member> members;
  final String? message;

  MembersResponse({
    required this.success,
    required this.members,
    this.message,
  });

  factory MembersResponse.fromJson(Map<String, dynamic> json) {
    return MembersResponse(
      success: json['status'] == 'success',
      members: (json['data'] as List<dynamic>?)
              ?.map((e) => Member.fromJson(e))
              .toList() ??
          [],
      message: json['msg'],
    );
  }
}

class Member {
  final String id;
  final String name;
  final String email;
  final String imgUrl;
  final String access;
  final String accessStatus;
  final String? lastLogin;

  Member({
    required this.id,
    required this.name,
    required this.email,
    required this.imgUrl,
    required this.access,
    required this.accessStatus,
    this.lastLogin,
  });

  factory Member.fromJson(Map<String, dynamic> json) {
    return Member(
      id: json['login_user_Id'] ?? '',
      name: json['login_user_Name'] ?? '',
      email: json['login_user_Email'] ?? '',
      imgUrl: json['login_user_Profile_Image'] ?? '',
      access: json['project_Access'] ?? '',
      accessStatus: json['access_Status'] ?? '',
      lastLogin: json['last_Login'], // nullable
    );
  }
}
