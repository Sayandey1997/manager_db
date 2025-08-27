import 'dart:convert';

GeneralSetupModel generalSetupModelFromJson(String str) =>
    GeneralSetupModel.fromJson(json.decode(str));

String generalSetupModelToJson(GeneralSetupModel data) =>
    json.encode(data.toJson());

class GeneralSetupModel {
  String? status;
  String? msg;
  GeneralSetupData? data;

  GeneralSetupModel({
    this.status,
    this.msg,
    this.data,
  });

  factory GeneralSetupModel.fromJson(Map<String, dynamic> json) =>
      GeneralSetupModel(
        status: json["status"],
        msg: json["msg"],
        data: json["data"] == null ? null : GeneralSetupData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "msg": msg,
        "data": data?.toJson(),
      };
}

class GeneralSetupData {
  String? cmsProjectSettingId;
  String? cmsProjectId;
  String? cmsProjectName;
  String? cmsProjectDescription;
  List<String>? cmsProjectSettingPlatform;
  List<String>? cmsProjectSettingPreferredLanguage;
  String? cmsProjectSettingType;
  String? cmsProjectLogo;
  String? cmsProjectFavicon;

  GeneralSetupData({
    this.cmsProjectSettingId,
    this.cmsProjectId,
    this.cmsProjectName,
    this.cmsProjectDescription,
    this.cmsProjectSettingPlatform,
    this.cmsProjectSettingPreferredLanguage,
    this.cmsProjectSettingType,
    this.cmsProjectLogo,
    this.cmsProjectFavicon,
  });

 /*  factory GeneralSetupData.fromJson(Map<String, dynamic> json) {
    // Helper to parse comma-separated strings to list
    List<String> parseCommaSeparated(String? value) {
      if (value == null || value.trim().isEmpty) return [];
      return value.split(',').map((e) => e.trim()).toList();
    }

    return GeneralSetupData(
      cmsProjectSettingId: json["cms_project_setting_Id"]?.toString(),
      cmsProjectId: json["cms_project_Id"]?.toString(),
      cmsProjectName: json["cms_project_Name"],
      cmsProjectDescription: json["cms_project_description"],
      cmsProjectSettingPlatform:
          parseCommaSeparated(json["cms_project_setting_Platform"]),
      cmsProjectSettingPreferredLanguage:
          parseCommaSeparated(json["cms_project_setting_Perferred_Language"]),
      cmsProjectSettingType: json["cms_project_setting_Type"]?.toString(),
      cmsProjectLogo: json["site_image_logo_Url"],
      cmsProjectFavicon: json["site_image_favicon_Url"],
    );
  } */
 factory GeneralSetupData.fromJson(Map<String, dynamic> json) {
  List<String> parseCommaSeparated(dynamic value) {
    if (value == null) return [];
    if (value is String) {
      return value.split(',').map((e) => e.trim()).toList();
    } else if (value is List) {
      return value.expand((e) => e.toString().split(',')).map((e) => e.trim()).toList();
    }
    return [];
  }

  return GeneralSetupData(
    cmsProjectSettingId: json["cms_project_setting_Id"]?.toString(),
    cmsProjectId: json["cms_project_Id"]?.toString(),
    cmsProjectName: json["cms_project_Name"],
    cmsProjectDescription: json["cms_project_description"],
    cmsProjectSettingPlatform: parseCommaSeparated(json["cms_project_setting_Platform"]),
    cmsProjectSettingPreferredLanguage: parseCommaSeparated(json["cms_project_setting_Perferred_Language"]),
    cmsProjectSettingType: json["cms_project_setting_Type"]?.toString(),
    cmsProjectLogo: json["site_image_logo_Url"],
    cmsProjectFavicon: json["site_image_favicon_Url"],
  );
}


  Map<String, dynamic> toJson() => {
        "cms_project_setting_Id": cmsProjectSettingId,
        "cms_project_Id": cmsProjectId,
        "cms_project_Name": cmsProjectName,
        "cms_project_description": cmsProjectDescription,
        "cms_project_setting_Platform": cmsProjectSettingPlatform,
        "cms_project_setting_Perferred_Language": cmsProjectSettingPreferredLanguage,
        "cms_project_setting_Type": cmsProjectSettingType,
        "site_image_logo_Url": cmsProjectLogo,
        "site_image_favicon_Url": cmsProjectFavicon,
      };
}
