import 'dart:convert';
import 'dart:io';
import 'package:dineordercc_flutter_2/modules/common_all/common_widgets/driveFileUpload/model/uploadFileInfoResponse.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:mime/mime.dart';
import 'package:website_builder/api_offline/file_upload/model/etag_data.dart';
import 'package:website_builder/core/common/constants/api_constants.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/file_upload/file_upload/model/upload_compleate_response.dart';

class FileUploadRepo {
  static int MAX_CHUNK_SIZE = 10000000;

  static Future<UploadFileInfoResponse?> uploadFileInfo({String? fileName, String? filetype, String? size,String?uploadType,String?projectId,String?workspaceId}) async {
    Map<String, dynamic> requestDataModel = {
      "inputData": {
        "type":uploadType,// "branding",
        "project_id":projectId,// "397",
        "workspace_id":workspaceId,// "2",
        "files": [
          {"name": fileName, "type": filetype, "size": size},
        ]
      }
    };

    String url = Urls.baseUrl_ + ApiKeys.startUpload;
    var thisUrl = url;
    try {
      //debugPrint('########${jsonEncode(requestDataModel)}########');
      final response = await http.post(
        Uri.parse(thisUrl),
        headers: ApiHeaders.headers,
        body: jsonEncode(requestDataModel),
      );

      //debugPrint(thisUrl);
      final responseString = jsonDecode(response.body);
      // debugPrint('########uploadFileInfo-Response:$responseString########');
      //debugPrint('${response.statusCode}');
      if (response.statusCode == 200) {
        return UploadFileInfoResponse.fromJson(responseString);
      } else {
        throw Exception('Http code ${response.statusCode} due to which error occurred');
      }
    } catch (e) {
      debugPrint('$e###');
    }
    return null;
  }

  static Future<UploadCompleateResponse?> chunkUploader({String? fileName, String? uploadId, required Uint8List bytes, String? status, String? uploadType, String? projectId, String? workspaceId}) async {
    try {
      // print('bytes:$bytes');
      bool isUploaded = false;
      String mimeType = lookupMimeType(fileName??"image/jpeg") ?? "image/jpeg";
      // print('mimeType:$mimeType');
      int maxChunkSize = MAX_CHUNK_SIZE; //1000;
      List chunkArr = _chunk(bytes, maxChunkSize);
      List<EtagData> etagList = [];
      String getUploadUrl = Urls.baseUrl_ + ApiKeys.getUploadUrl;

      for (int index = 0; index < chunkArr.length; index++) {
        int partNumber = index + 1;
        Map<String, dynamic> requestDataModel = {
          "inputData": {
            "type":uploadType,
            "project_id":projectId,
            "workspace_id":workspaceId,
            "fileName": fileName,
            "partNumber": partNumber.toString(),
            "uploadId": uploadId}
        };

        final tempResponse = await http.post(
          Uri.parse(getUploadUrl),
          headers: ApiHeaders.headers,
          body: jsonEncode(requestDataModel),
        );

        if (tempResponse.statusCode == 200) {
          Map<String, dynamic> responseString = jsonDecode(tempResponse.body);
          String presignedUrl = responseString['presignedUrl'];
          final chunkBytes = chunkArr[index];

          final chunkUpResp = await http.put(
            Uri.parse(presignedUrl),
            headers: {'Content-Type': mimeType},
            body: chunkBytes,
          );

          if (chunkUpResp.statusCode == 200) {
            Map<String, String> header = chunkUpResp.headers;
            String eTagValue = header['etag'] as String;
            etagList.add(EtagData(ETag: eTagValue, PartNumber: partNumber));
          }
        }
      }

      etagList.forEach((element) {});

      Map<String, dynamic> requestData = {
        "inputData": {
          "type":uploadType,
          "project_id":projectId,
          "workspace_id":workspaceId,
          'fileName': fileName,
          'parts': etagList,
          'uploadId': uploadId,
        }
      };
      String completeUploadUrl = Urls.baseUrl_ + ApiKeys.completeUpload;

      final finalResponse = await http.post(
        Uri.parse(completeUploadUrl),
        headers: ApiHeaders.headers,
        body: jsonEncode(requestData),
      );
      Map<String, dynamic> finalRespResult = jsonDecode(finalResponse.body);

      if (finalResponse.statusCode == 200 && finalRespResult['status'] == 'success') {
        chunkArr.clear();
        var res = UploadCompleateResponse.fromJson(finalRespResult);
        return UploadCompleateResponse.fromJson(finalRespResult);
      } else {
        chunkArr.clear();

        bool result = await abortUpload(fileName:fileName,uploadId:uploadId ,uploadType:uploadType ,projectId:projectId ,workspaceId:workspaceId);
        if (result != null) {
          return null;
        }
        return null;
      }
      //return isUploaded;
    } catch (e) {
      //print('=====${e}');
      throw ('$e ###');
    }
  }

  static Future<bool> abortUpload({
     String? fileName,
     String? uploadId,
    String? uploadType,
    String? projectId,
    String? workspaceId,
  }) async {
    String thisUrl = Urls.baseUrl_ + ApiKeys.getUploadUrl;
    // debugPrint(thisUrl);
    bool isAbortUploadDone = false;
    try {
      Map<String, dynamic> bodyParam = {
        "inputData": {
          "type":uploadType,
          "project_id":projectId,
          "workspace_id":workspaceId,
          "fileName": fileName,
          "uploadId": uploadId,
        }
      };
      debugPrint('########${jsonEncode(bodyParam)}########');
      final response = await http.post(
        Uri.parse(thisUrl),
        headers: ApiHeaders.headers,
        body: jsonEncode(bodyParam),
      );

      final responseString = jsonDecode(response.body);
      debugPrint('########$responseString########');
      if (response.statusCode == 200) {
        isAbortUploadDone = true;
        //return DeleteFileResponse.fromJson(responseString);
      } else {
        isAbortUploadDone = false;
        throw Exception('Http code ${response.statusCode} due to which error occurred');
      }

      return isAbortUploadDone;
    } catch (e) {
      throw ('$e###');
    }
  }

  static List _chunk(List list, int chunkSize) {
    List chunks = [];
    int len = list.length;
    for (var i = 0; i < len; i += chunkSize) {
      int size = i + chunkSize;
      chunks.add(list.sublist(i, size > len ? len : size));
    }
    return chunks;
    //List nums = [1,2,3,4,5];
    //print(chunk(nums, 2));
    // [[1,2], [3,4], [5]]
  }
}
