
class DriveFileUploadResponse {
  DriveFileUploadResponse({
    required this.status,
    required this.msg,
    required this.responseObject,
  });
  late final String status;
  late final String msg;
  late final List<DriveFileCreateResponse> responseObject;

  DriveFileUploadResponse.fromJson(Map<String, dynamic> json){
    status = json['status'];
    msg = json['msg'];
    responseObject = List.from(json['responseObject']).map((e)=>DriveFileCreateResponse.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['status'] = status;
    _data['msg'] = msg;
    _data['responseObject'] = responseObject.map((e)=>e.toJson()).toList();
    return _data;
  }
}

class DriveFileCreateResponse {
  DriveFileCreateResponse({
    required this.inventoryFileId,
    required this.inventoryFileParentId,
    required this.inventoryFileName,
    required this.inventoryFileType,
    this.inventoryFileSize,
    this.inventoryFileLocation,
    required this.updatedAt,
  });
  late final String inventoryFileId;
  late final String inventoryFileParentId;
  late final String inventoryFileName;
  late final String inventoryFileType;
  late final String? inventoryFileSize;
  late final String? inventoryFileLocation;
  late final String updatedAt;

  DriveFileCreateResponse.fromJson(Map<String, dynamic> json){
    inventoryFileId = json['inventory_file_Id'];
    inventoryFileParentId = json['inventory_file_Parent_Id'];
    inventoryFileName = json['inventory_file_Name'];
    inventoryFileType = json['inventory_file_Type'];
    inventoryFileSize = json['inventory_file_Size'];
    inventoryFileLocation = json['inventory_file_Location'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['inventory_file_id'] = inventoryFileId;
    _data['inventory_file_Parent_Id'] = inventoryFileParentId;
    _data['inventory_file_Name'] = inventoryFileName;
    _data['inventory_file_Type'] = inventoryFileType;
    _data['inventory_file_Size'] = inventoryFileSize;
    _data['inventory_file_Location'] = inventoryFileLocation;
    _data['updated_at'] = updatedAt;
    return _data;
  }
}