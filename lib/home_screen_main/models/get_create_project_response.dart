// class GetCreateProjectResponse {
//   GetCreateProjectResponse({
//     this.status,
//     this.msg,
//     this.data,
//   });
//
//   final String? status;
//   final String? msg;
//   final Data? data;
//
//   GetCreateProjectResponse copyWith({
//     String? status,
//     String? msg,
//     Data? data,
//   }) {
//     return GetCreateProjectResponse(
//       status: status ?? this.status,
//       msg: msg ?? this.msg,
//       data: data ?? this.data,
//     );
//   }
//
//   factory GetCreateProjectResponse.fromJson(Map<String, dynamic> json){
//     return GetCreateProjectResponse(
//       status: json["status"],
//       msg: json["msg"],
//       data: json["data"] == null ? null : Data.fromJson(json["data"]),
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//     "status": status,
//     "msg": msg,
//     "data": data?.toJson(),
//   };
//
//   @override
//   String toString(){
//     return "$status, $msg, $data, ";
//   }
// }
//
// class Data {
//   Data({
//     this.cmsProjectId,
//     this.cmsProjectName,
//     this.defaultPage
//   });
//
//   final String? cmsProjectId;
//   final String? cmsProjectName;
//   final String? defaultPage;
//
//   Data copyWith({
//     String? cmsProjectId,
//     String? cmsProjectName,
//     String? defaultPage,
//   }) {
//     return Data(
//       cmsProjectId: cmsProjectId ?? this.cmsProjectId,
//       cmsProjectName: cmsProjectName ?? this.cmsProjectName,
//       defaultPage: defaultPage ?? this.defaultPage
//     );
//   }
//
//   factory Data.fromJson(Map<String, dynamic> json){
//     return Data(
//       cmsProjectId: json["cms_project_Id"],
//       cmsProjectName: json["cms_project_Name"],
//       defaultPage: json["default_page"],
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//     "cms_project_Id": cmsProjectId,
//     "cms_project_Name": cmsProjectName,
//     "default_page": defaultPage,
//
//   };
//
//   @override
//   String toString(){
//     return "$cmsProjectId, $cmsProjectName, $defaultPage";
//   }
// }
