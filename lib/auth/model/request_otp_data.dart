class RequestOTPModel {
  final String? status;
  final String? msg;
  final String? token;

  RequestOTPModel({
    this.status,
    this.msg,
    this.token,
  });

  RequestOTPModel copyWith({
    String? status,
    String? msg,
    String? token,
  }) {
    return RequestOTPModel(
      status: status ?? this.status,
      msg: msg ?? this.msg,
      token: token ?? this.token,
    );
  }

  factory RequestOTPModel.fromJson(Map<String, dynamic> json) =>
      RequestOTPModel(
        status: json["status"],
        msg: json["msg"],
        token: json["token"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "msg": msg,
        "token": token,
      };
}
