class PasswordChangeResponse {
  final String? status;
  final String? msg;

  PasswordChangeResponse({this.status, this.msg});

  factory PasswordChangeResponse.fromJson(Map<String, dynamic> json) {
    return PasswordChangeResponse(
      status: json['status'],
      msg: json['msg'] ?? '',
    );
  }
}
