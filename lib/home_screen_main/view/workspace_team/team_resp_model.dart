class TeamModel {
  List<TeamData>? data;
  String? status;
  String? msg;

  TeamModel({this.data, this.status, this.msg});

  TeamModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <TeamData>[];
      json['data'].forEach((v) {
        data!.add(new TeamData.fromJson(v));
      });
    }
    status = json['status'];
    msg = json['msg'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['status'] = this.status;
    data['msg'] = this.msg;
    return data;
  }
}

class TeamData {
  List<ProjectAccess>? projectAccess;
  String? loginUserId;
  String? loginUserName;
  String? loginUserEmail;

  TeamData(
      {this.projectAccess,
        this.loginUserId,
        this.loginUserName,
        this.loginUserEmail});

  TeamData.fromJson(Map<String, dynamic> json) {
    if (json['projectAccess'] != null) {
      projectAccess = <ProjectAccess>[];
      json['projectAccess'].forEach((v) {
        projectAccess!.add(new ProjectAccess.fromJson(v));
      });
    }
    loginUserId = json['login_user_Id'];
    loginUserName = json['login_user_Name'];
    loginUserEmail = json['login_user_Email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (this.projectAccess != null) {
      data['projectAccess'] =
          this.projectAccess!.map((v) => v.toJson()).toList();
    }
    data['login_user_Id'] = this.loginUserId;
    data['login_user_Name'] = this.loginUserName;
    data['login_user_Email'] = this.loginUserEmail;
    return data;
  }
}

class ProjectAccess {
  String? cmsProjectId;
  String? cmsProjectName;
  String? role;

  ProjectAccess({this.cmsProjectId, this.cmsProjectName, this.role});

  ProjectAccess.fromJson(Map<String, dynamic> json) {
    cmsProjectId = json['cms_project_Id'];
    cmsProjectName = json['cms_project_Name'];
    role = json['role'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['cms_project_Id'] = this.cmsProjectId;
    data['cms_project_Name'] = this.cmsProjectName;
    data['role'] = this.role;
    return data;
  }
}
