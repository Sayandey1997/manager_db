// To parse this JSON data, do
//
//     final createTableDropDownMenu = createTableDropDownMenuFromJson(jsonString);

import 'dart:convert';

CreateTableDropDownMenu createTableDropDownMenuFromJson(String str) => CreateTableDropDownMenu.fromJson(json.decode(str));

String createTableDropDownMenuToJson(CreateTableDropDownMenu data) => json.encode(data.toJson());

class CreateTableDropDownMenu {
  String? status;
  String? msg;
  List<CreateTableDropdownList>? data;

  CreateTableDropDownMenu({
    this.status,
    this.msg,
    this.data,
  });

  factory CreateTableDropDownMenu.fromJson(Map<String, dynamic> json) => CreateTableDropDownMenu(
    status: json["status"],
    msg: json["msg"],
    data: json["data"] == null ? [] : List<CreateTableDropdownList>.from(json["data"]!.map((x) => CreateTableDropdownList.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class CreateTableDropdownList {
  String? option;
  Value? value;

  CreateTableDropdownList({
    this.option,
    this.value,
  });

  factory CreateTableDropdownList.fromJson(Map<String, dynamic> json) => CreateTableDropdownList(
    option: json["option"],
    value: json["value"] == null ? null : Value.fromJson(json["value"]),
  );

  Map<String, dynamic> toJson() => {
    "option": option,
    "value": value?.toJson(),
  };
}

class Value {
  List<String>? common;
  List<Group>? groups;

  Value({
    this.common,
    this.groups,
  });

  factory Value.fromJson(Map<String, dynamic> json) => Value(
    common: json["common"] == null ? [] : List<String>.from(json["common"]!.map((x) => x)),
    groups: json["groups"] == null ? [] : List<Group>.from(json["groups"]!.map((x) => Group.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "common": common == null ? [] : List<dynamic>.from(common!.map((x) => x)),
    "groups": groups == null ? [] : List<dynamic>.from(groups!.map((x) => x.toJson())),
  };
}

class Group {
  String? label;
  List<String>? value;

  Group({
    this.label,
    this.value,
  });

  factory Group.fromJson(Map<String, dynamic> json) => Group(
    label: json["label"],
    value: json["value"] == null ? [] : List<String>.from(json["value"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "label": label,
    "value": value == null ? [] : List<dynamic>.from(value!.map((x) => x)),
  };
}
