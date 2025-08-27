class GetSetupProjectResponse {
  GetSetupProjectResponse({
    this.status,
    this.msg,
    this.setupProject,
    this.trssetupProject,
  });

  final String? status;
  final String? msg;
  final List<SetupProject>? setupProject;
  final List<SetupProject>? trssetupProject;

  GetSetupProjectResponse copyWith({
    String? status,
    String? msg,
    List<SetupProject>? setupProject,
    List<SetupProject>? trssetupProject,
  }) {
    return GetSetupProjectResponse(
      status: status ?? this.status,
      msg: msg ?? this.msg,
      setupProject: setupProject ?? this.setupProject,
      trssetupProject: trssetupProject ?? this.trssetupProject,
    );
  }

  factory GetSetupProjectResponse.fromJson(Map<String, dynamic> json){
    return GetSetupProjectResponse(
      status: json["status"],
      msg: json["msg"],
      setupProject: json["data"] == null ? [] : List<SetupProject>.from(json["data"]!.map((x) => SetupProject.fromJson(x))),
      trssetupProject: json["trssetupProject"] == null ? [] : List<SetupProject>.from(json["trssetupProject"]!.map((x) => SetupProject.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "setupProject": setupProject!.map((x) => x.toJson()).toList(),
    "trssetupProject": trssetupProject!.map((x) => x.toJson()).toList(),
  };

  @override
  String toString(){
    return "$status, $msg, $setupProject, $trssetupProject ";
  }
}

class SetupProject {
  String? setupProjectName;
  String? setupProjectType;
  String? setupProjectPlatform;
  String? setupProjectLang;

  SetupProject({
    this.setupProjectName,
    this.setupProjectType,
    this.setupProjectPlatform,
    this.setupProjectLang,
  });

  factory SetupProject.fromJson(Map<String, dynamic> json) => SetupProject(
    setupProjectName: json["cms_setupProject_Name"],
    setupProjectType: json["cms_setupProject_type"],
    setupProjectPlatform: json["cms_setupProject_platform"],
    setupProjectLang: json["lang"],
  );

  Map<String, dynamic> toJson() => {
    "cms_setupProject_name": setupProjectName,
    "cms_setupProject_type": setupProjectType,
    "cms_setupProject_platform": setupProjectPlatform,
    "lang": setupProjectLang,
  };
}

class SetupProjectListPair {
  final List<SetupProject> activeSetupProjects;
  final List<SetupProject> trashSetupProjects;

  SetupProjectListPair({required this.activeSetupProjects, required this.trashSetupProjects});
}