class AddInviteUserDataModel {
  AddInviteUserDataModel({
    required this.status,
    required this.msg,
  });

  final String? status;
  final String? msg;

  AddInviteUserDataModel copyWith({
    String? status,
    String? msg,
  }) {
    return AddInviteUserDataModel(
      status: status ?? this.status,
      msg: msg ?? this.msg,
    );
  }

  factory AddInviteUserDataModel.fromJson(Map<String, dynamic> json){
    return AddInviteUserDataModel(
      status: json["status"],
      msg: json["msg"],
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
  };

}
