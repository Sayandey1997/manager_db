class NameChangeResponse {
  final String? status;
  final String? msg;

  NameChangeResponse({this.status, this.msg});

  factory NameChangeResponse.fromJson(Map<String, dynamic> json) {
    return NameChangeResponse(
      status: json['status'],
      msg: json['msg'] ?? '',
    );
  }
}
