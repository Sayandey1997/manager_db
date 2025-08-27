import 'dart:convert';

class ProjectPrfLangDataModel {
  String? status;
  String? msg;
  List<LangData>? data;

  ProjectPrfLangDataModel({
    this.status,
    this.msg,
    this.data,
  });

  factory ProjectPrfLangDataModel.fromJson(String str) => ProjectPrfLangDataModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ProjectPrfLangDataModel.fromMap(Map<String, dynamic> json) => ProjectPrfLangDataModel(
    status: json["status"],
    msg: json["msg"],
    data: json["data"] == null ? [] : List<LangData>.from(json["data"]!.map((x) => LangData.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "status": status,
    "msg": msg,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toMap())),
  };
}

class LangData {
  String? id;
  String? lang;

  LangData({
    this.id,
    this.lang,
  });

  factory LangData.fromJson(String str) => LangData.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory LangData.fromMap(Map<String, dynamic> json) => LangData(
    id:json["id"],
    lang: json["lang"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "lang": lang,
  };
}
