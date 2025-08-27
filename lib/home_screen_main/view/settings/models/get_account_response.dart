class GetAccountResponse {
  GetAccountResponse({
    this.status,
    this.msg,
    this.project,
    this.trsproject,
  });

  final String? status;
  final String? msg;
  final List<Setting>? project;
  final List<Setting>? trsproject;

  GetAccountResponse copyWith({
    String? status,
    String? msg,
    List<Setting>? project,
    List<Setting>? trsproject,
  }) {
    return GetAccountResponse(
      status: status ?? this.status,
      msg: msg ?? this.msg,
      project: project ?? this.project,
      trsproject: trsproject ?? this.trsproject,
    );
  }

  factory GetAccountResponse.fromJson(Map<String, dynamic> json){
    return GetAccountResponse(
      status: json["status"],
      msg: json["msg"],
      project: json["project"] == null ? [] : List<Setting>.from(json["project"]!.map((x) => Setting.fromJson(x))),
      trsproject: json["trsproject"] == null ? [] : List<Setting>.from(json["trsproject"]!.map((x) => Setting.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "project": project!.map((x) => x.toJson()).toList(),
    "trsproject": trsproject!.map((x) => x.toJson()).toList(),
  };

  @override
  String toString(){
    return "$status, $msg, $project, $trsproject ";
  }
}

class Setting {
  Setting({
    this.cmsProjectId,
    this.cmsProjectName,
  });

  final int? cmsProjectId;
  final String? cmsProjectName;

  Setting copyWith({
    int? cmsProjectId,
    String? cmsProjectName,
  }) {
    return Setting(
      cmsProjectId: cmsProjectId ?? this.cmsProjectId,
      cmsProjectName: cmsProjectName ?? this.cmsProjectName,
    );
  }

  factory Setting.fromJson(Map<String, dynamic> json){
    return Setting(
      cmsProjectId: json["cms_project_Id"],
      cmsProjectName: json["cms_project_Name"],
    );
  }

  Map<String, dynamic> toJson() => {
    "cms_project_Id": cmsProjectId,
    "cms_project_Name": cmsProjectName,
  };

  @override
  String toString(){
    return "$cmsProjectId, $cmsProjectName, ";
  }
}

class ProjectListPair {
  final List<Setting> activeProjects;
  final List<Setting> trashProjects;

  ProjectListPair({required this.activeProjects, required this.trashProjects});
}