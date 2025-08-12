class UploadCompleateResponse {
  String? status;
  String? msg;
  Data? data;

  UploadCompleateResponse({this.status, this.msg, this.data});

  UploadCompleateResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    msg = json['msg'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = this.status;
    data['msg'] = this.msg;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? filePath;
  String? Bucket;
  String? Key;

  Data({this.filePath,this.Bucket,this.Key});

  Data.fromJson(Map<String, dynamic> json) {
    filePath = json['filePath'];
    Bucket = json['Bucket'];
    Key = json['Key'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['filePath'] = this.filePath;
    data['Bucket'] = this.filePath;
    data['Key'] = this.filePath;

    return data;
  }
}