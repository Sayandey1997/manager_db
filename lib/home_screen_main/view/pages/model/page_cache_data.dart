class PageSettingsCacheData {
  PageSettingsCacheData({
    this.status,
    this.msg,
  });

  final String? status;
  final String? msg;

  PageSettingsCacheData copyWith({
    String? status,
    String? msg,
  }) {
    return PageSettingsCacheData(
      status: status ?? this.status,
      msg: msg ?? this.msg,
    );
  }

  factory PageSettingsCacheData.fromJson(Map<String, dynamic> json) {
    return PageSettingsCacheData(
      status: json["status"],
      msg: json["msg"],
    );
  }

  Map<String, dynamic> toJson() => {
        "status": status,
        "msg": msg,
      };

  @override
  String toString() {
    return "$status, $msg,";
  }
}
