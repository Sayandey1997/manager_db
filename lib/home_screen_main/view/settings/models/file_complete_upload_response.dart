// To parse this JSON data, do
//
//     final fileCompleteUploadResponse = fileCompleteUploadResponseFromJson(jsonString);

import 'dart:convert';

FileCompleteUploadResponse fileCompleteUploadResponseFromJson(String str) => FileCompleteUploadResponse.fromJson(json.decode(str));

String fileCompleteUploadResponseToJson(FileCompleteUploadResponse data) => json.encode(data.toJson());

class FileCompleteUploadResponse {
  String? status;
  String? msg;
  Data? data;

  FileCompleteUploadResponse({
    this.status,
    this.msg,
    this.data,
  });

  factory FileCompleteUploadResponse.fromJson(Map<String, dynamic> json) => FileCompleteUploadResponse(
    status: json["status"],
    msg: json["msg"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "data": data?.toJson(),
  };
}

class Data {
  Metadata? metadata;
  String? serverSideEncryption;
  String? bucket;
  String? eTag;
  String? key;
  String? location;

  Data({
    this.metadata,
    this.serverSideEncryption,
    this.bucket,
    this.eTag,
    this.key,
    this.location,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    metadata: json["\u0024metadata"] == null ? null : Metadata.fromJson(json["\u0024metadata"]),
    serverSideEncryption: json["ServerSideEncryption"],
    bucket: json["Bucket"],
    eTag: json["ETag"],
    key: json["Key"],
    location: json["Location"],
  );

  Map<String, dynamic> toJson() => {
    "\u0024metadata": metadata?.toJson(),
    "ServerSideEncryption": serverSideEncryption,
    "Bucket": bucket,
    "ETag": eTag,
    "Key": key,
    "Location": location,
  };
}

class Metadata {
  String? httpStatusCode;
  String? requestId;
  String? extendedRequestId;
  String? cfId;
  String? attempts;
  String? totalRetryDelay;

  Metadata({
    this.httpStatusCode,
    this.requestId,
    this.extendedRequestId,
    this.cfId,
    this.attempts,
    this.totalRetryDelay,
  });

  factory Metadata.fromJson(Map<String, dynamic> json) => Metadata(
    httpStatusCode: json["httpStatusCode"],
    requestId: json["requestId"],
    extendedRequestId: json["extendedRequestId"],
    cfId: json["cfId"],
    attempts: json["attempts"],
    totalRetryDelay: json["totalRetryDelay"],
  );

  Map<String, dynamic> toJson() => {
    "httpStatusCode": httpStatusCode,
    "requestId": requestId,
    "extendedRequestId": extendedRequestId,
    "cfId": cfId,
    "attempts": attempts,
    "totalRetryDelay": totalRetryDelay,
  };
}
