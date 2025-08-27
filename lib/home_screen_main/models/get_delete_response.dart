class GetDeleteResponse {
  GetDeleteResponse({
    this.status,
    this.msg,
  });

  final String? status;
  final String? msg;

  GetDeleteResponse copyWith({
    String? status,
    String? msg,
  }) {
    return GetDeleteResponse(
      status: status ?? this.status,
      msg: msg ?? this.msg,
    );
  }

  factory GetDeleteResponse.fromJson(Map<String, dynamic> json){
    return GetDeleteResponse(
      status: json["status"],
      msg: json["msg"],
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
  };

  @override
  String toString(){
    return "$status, $msg, ";
  }
}
