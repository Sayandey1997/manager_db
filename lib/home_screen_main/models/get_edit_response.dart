class GetEditResponse {
  GetEditResponse({
    this.status,
    this.msg,
  });

  final String? status;
  final String? msg;

  GetEditResponse copyWith({
    String? status,
    String? msg,
  }) {
    return GetEditResponse(
      status: status ?? this.status,
      msg: msg ?? this.msg,
    );
  }

  factory GetEditResponse.fromJson(Map<String, dynamic> json){
    return GetEditResponse(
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
