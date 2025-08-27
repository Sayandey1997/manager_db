import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

class UploadFileInfoResponse {
  late final String status;
  late final String msg;
  //late final List<dynamic> fileUrls;
  late final List<UploadFileInfo> uploadIdList ;
  UploadFileInfoResponse({
    required this.status,
    required this.msg,
    required this.uploadIdList,
  });

  UploadFileInfoResponse.fromJson(Map<String, dynamic> json) {
    var list = json['uploadIdList'] as List; //json['fileUrls'] as List //for old logic
    //var list = json['fileUrls'] as List;
    status = json['status'];
    msg = json['msg'];
    //fileUrls = json['fileUrls'];
    uploadIdList = list.map((i) =>UploadFileInfo.fromJson(i)).toList(); //json['uploadIdList'];

  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['status'] = status;
    _data['msg'] = msg;
    _data['uploadIdList'] = uploadIdList.map((e) => e.toJson()).toList();
    return _data;
  }
}

class UploadFileInfo {
  late final String status;
  late final String msg;
  late final String name;
  //late final String uploadUrl;
  late final String uploadId;
  late final PlatformFile platformFile;

  UploadFileInfo({
    required this.status,
    required this.msg,
    required this.name,
    required this.uploadId,
    //required this.uploadUrl,
    required this.platformFile,

  });


  UploadFileInfo.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    msg = json['msg'];
    name = json['name'];
    uploadId = json['uploadId'] ?? ""; //json['upload_url']; //for old logic
    //uploadId = json['upload_url'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['status'] = status;
    _data['msg'] = msg;
    _data['name'] = name;
    _data['uploadId'] = uploadId;
    //_data['upload_url'] = uploadId;
    return _data;
  }
}


class UploadIOSFileInfo {
  late final String status;
  late final String msg;
  late final String name;
  //late final String uploadUrl;
  late final String uploadId;
  late final XFile mediaFile;

  UploadIOSFileInfo({
    required this.status,
    required this.msg,
    required this.name,
    //required this.uploadUrl,
    required this.uploadId,
    required this.mediaFile,

  });

  UploadIOSFileInfo.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    msg = json['msg'];
    name = json['name'];
    //uploadUrl = json['upload_url'];
    uploadId = json['uploadId'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['status'] = status;
    _data['msg'] = msg;
    _data['name'] = name;
    //_data['upload_url'] = uploadUrl;
    _data['uploadId'] = uploadId;
    return _data;
  }
}
