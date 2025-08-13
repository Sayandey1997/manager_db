import 'package:flutter/cupertino.dart';

class PageSettingsData {
  PageSettingsData({
    this.status,
    this.msg,
    this.setting,
    this.settingMaster,
  });

  final String? status;
  final String? msg;
  final List<Setting>? setting;
  final List<String>? settingMaster;

  PageSettingsData copyWith({
    String? status,
    String? msg,
    List<Setting>? setting,
    List<String>? settingMaster,
  }) {
    return PageSettingsData(
      status: status ?? this.status,
      msg: msg ?? this.msg,
      setting: setting ?? this.setting,
      settingMaster: settingMaster ?? this.settingMaster,
    );
  }

  factory PageSettingsData.fromJson(Map<String, dynamic> json) {
    return PageSettingsData(
      status: json["status"],
      msg: json["msg"],
      setting: json["setting"] == null ? [] : List<Setting>.from(json["setting"]!.map((x) => Setting.fromJson(x))),
      settingMaster: json["settingmaster"] == null ? [] : List<String>.from(json["settingmaster"]!.map((x) => x)),
    );
  }

  Map<String, dynamic> toJson() => {
        "status": status,
        "msg": msg,
        "setting": setting!.map((x) => x.toJson()).toList(),
        "settingmaster": settingMaster!.map((x) => x).toList(),
      };

  @override
  String toString() {
    return "$status, $msg, $setting, $settingMaster, ";
  }
}

class Setting {
  Setting({
    this.cmsSettingId,
    this.cmsPageId,
    this.cmsSettingKey,
    this.cmsSettingValue,
    this.cms_project_Id
  });

  final String? cmsSettingId;
  final String? cmsPageId;
  final String? cmsSettingKey;
  final String? cmsSettingValue;
  final String? cms_project_Id;

  Setting copyWith({
    String? cmsSettingId,
    String? cmsPageId,
    String? cmsSettingKey,
    String? cmsSettingValue,
    String? cms_project_Id,
  }) {
    return Setting(
      cmsSettingId: cmsSettingId ?? this.cmsSettingId,
      cmsPageId: cmsPageId ?? this.cmsPageId,
      cmsSettingKey: cmsSettingKey ?? this.cmsSettingKey,
      cmsSettingValue: cmsSettingValue ?? this.cmsSettingValue,
        cms_project_Id: cms_project_Id ?? this.cms_project_Id
    );
  }

  factory Setting.fromJson(Map<String, dynamic> json) {
    return Setting(
      cmsSettingId: json["cms_setting_Id"],
      cmsPageId: json["cms_page_Id"],
      cmsSettingKey: json["cms_setting_Key"],
      cmsSettingValue: json["cms_setting_Value"],
      cms_project_Id: json["cms_project_Id"],

    );
  }

  Map<String, dynamic> toJson() => {
        "cms_setting_Id": cmsSettingId,
        "cms_page_Id": cmsPageId,
        "cms_setting_Key": cmsSettingKey,
        "cms_setting_Value": cmsSettingValue,
         "cms_project_Id": cms_project_Id,

  };

  @override
  String toString() {
    return "$cmsSettingId, $cmsPageId, $cmsSettingKey, $cmsSettingValue,$cms_project_Id ";
  }
}

class SettingsInputData {
  String? cmsSettingId;
  String? cmsPageId;
  String? cmsSettingKey;
  String? cmsSettingValue;
  String? cms_project_Id;

  SettingsInputData({
    this.cmsSettingId,
    this.cmsPageId,
    this.cmsSettingKey,
    this.cmsSettingValue,
    this.cms_project_Id,
  });

  factory SettingsInputData.fromJson(Map<String, dynamic> json) => SettingsInputData(
        cmsSettingId: json["cms_setting_Id"],
        cmsPageId: json["cms_page_Id"],
        cmsSettingKey: json["cms_setting_Key"],
        cmsSettingValue: json["cms_setting_Value"],
        cms_project_Id : json["cms_project_Id"],

  );

  Map<String, dynamic> toJson() => {
        "cms_setting_Id": cmsSettingId,
        "cms_page_Id": cmsPageId,
        "cms_setting_Key": cmsSettingKey,
        "cms_setting_Value": cmsSettingValue,
        "cms_project_Id": cms_project_Id,

  };

  @override
  String toString() {
    return "$cmsSettingId, $cmsPageId, $cmsSettingKey, $cmsSettingValue,$cms_project_Id";
  }
}
