// import 'dart:convert';
// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:mime/mime.dart';
// import 'model/etag_data.dart';
// import 'model/upload_compleate_response.dart';
// import 'model/upload_file_info_response.dart';
// import 'package:http/http.dart' as http;
//
// class FileUploadNetworkManager{
//   static int MAX_CHUNK_SIZE = 10000000;
//
//   static Future<UploadFileInfoResponse?> uploadFileInfo (Map<String, dynamic> requestDataModel) async {
//
//     //https://sankar.posservice.dinetestapi.com/api/redoqcms/drive/start-upload
//    // const String url = "${AppConfig.shared.baseUrl}paire/drive/start-upload";
//     //const String url = "http://sankar.posservice.dinetestapi.com/api/managedrive/drive/v2/start-upload";
//     String url =AppConfig.shared.baseUrl + ApiKeys.startupload;
//
//     var thisUrl = url;
//     try {
//       //debugPrint('########${jsonEncode(requestDataModel)}########');
//       // Globals.apiHeaders['x-token'] = '${Globals.getEncodedRequest(jsonEncode(requestDataModel))}';
//       //ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(requestDataModel))}';
//       final response = await http.post(
//         Uri.parse(thisUrl),
//         headers: ApiHeaders.apiheaders,
//         body: jsonEncode(requestDataModel),
//       );
//
//       //debugPrint(thisUrl);
//       final responseString = jsonDecode(response.body);
//       debugPrint('########uploadFileInfo-Response:$responseString########');
//       //debugPrint('${response.statusCode}');
//       if (response.statusCode == 200) {
//         return UploadFileInfoResponse.fromJson(responseString);
//       } else {
//         throw Exception(
//             'Http code ${response.statusCode} due to which error occurred');
//       }
//     } catch (e) {
//       debugPrint ('$e###');
//     }
//     return null;
//   }
//
//
//   static Future<UploadCompleateResponse?>chunkUploader(String fileName,String uploadId,Uint8List bytes, String status,String type) async{
//     try {
//       // print('bytes:$bytes');
//
//       bool isUploaded = false;
//       String mimeType = lookupMimeType(fileName)??"image/jpeg";
//       // print('mimeType:$mimeType');
//       int maxChunkSize = MAX_CHUNK_SIZE; //1000;
//       List chunkArr = _chunk(bytes, maxChunkSize);
//       List<EtagData> etagList = [];
//    String getUploadUrl =AppConfig.shared.baseUrl + ApiKeys.getuploadurl;
//
//       for (int index = 0; index < chunkArr.length; index++) {
//         int partNumber = index + 1;
//         Map<String, dynamic> requestDataModel = {
//          // "inputData":{
//           "inventory_file_Parent_path": type,
//           "fileName":fileName,
//             "partNumber":partNumber.toString(),
//             "uploadId":uploadId
//         //  }
//         };
//         // requestDataModel["fileName"] = fileName;
//         // requestDataModel["partNumber"] = partNumber.toString();
//         // requestDataModel["uploadId"] = uploadId;
//
//         final tempResponse = await http.post(
//           Uri.parse(getUploadUrl),
//           headers: ApiHeaders.apiheaders,
//           body: jsonEncode(requestDataModel),
//         );
//         //  print("apiHeaders :${Globals.apiHeaders}");
//         //  print("tempRequestBody :${jsonEncode(requestDataModel)}");
//
//         // print("tempResponse :${tempResponse.statusCode}");
//
//         if (tempResponse.statusCode == 200) {
//           //print('tempResponse:${tempRespomimeTypense.body}');
//           Map<String, dynamic> responseString = jsonDecode(tempResponse.body);
//           String presignedUrl = responseString['presignedUrl'];
//
//           // print('presignedUrl:${presignedUrl}');
//           //print('chunk$partNumber:${chunkArr[index]}');
//           final chunkBytes = chunkArr[index];
//           //String bs4str = base64.encode(chunkBytes);
//
//           final chunkUpResp = await http.put(
//             Uri.parse(presignedUrl),
//             headers: { 'Content-Type': mimeType},
//             body: chunkBytes,
//           );
//
//           //print("chunkUpResp :${chunkUpResp.statusCode}");
//
//           if (chunkUpResp.statusCode == 200) {
//             Map<String, String> header = chunkUpResp.headers;
//             String eTagValue = header['etag'] as String;
//             etagList.add(EtagData(ETag: eTagValue, PartNumber: partNumber));
//           }
//         }
//       }
//
//       etagList.forEach((element) {
//         // print('PartNumber:${element.PartNumber} ' + 'ETag:${element.ETag}');
//       });
//
//       Map<String, dynamic> requestData = {
//         //"inputData": {
//          "inventory_file_Parent_path": type,
//           'fileName': fileName,
//           'parts': etagList,
//           'uploadId': uploadId,
//           //'inventory_file_Parent_path': requestDataModel['inventory_file_Parent_path'],
//        // }
//       };
//
//       //print('requestData line 10589.... ${jsonEncode(requestData)}');
//
//       // String completeUploadUrl = '${FILE_UPLOAD_DRIVE}managedrive/drive/complete-upload';
//      // String completeUploadUrl = '${AppConfig.shared.baseUrl}paire/drive/complete-upload';
//      // const String completeUploadUrl = "http://sankar.posservice.dinetestapi.com/api/managedrive/drive/v2/complete-upload";
//       // String completeUploadUrl =AppConfig.shared.baseUrl + ApiKeys.completeupload;
//        String completeUploadUrl =AppConfig.shared.baseUrl+ ApiKeys.completeupload;
//
//       final finalResponse = await http.post(
//         Uri.parse(completeUploadUrl),
//         headers: ApiHeaders.apiheaders,
//         body: jsonEncode(requestData),
//       );
//       //print(Globals.apiHeaders);
//
//       // print("finalResponse :${finalResponse.statusCode}");
//       //  print("finalResponseBody :${jsonDecode(finalResponse.body)}");
//       Map<String,dynamic> finalRespResult = jsonDecode(finalResponse.body);
//
//       if (finalResponse.statusCode == 200 && finalRespResult['status'] == 'success' ) {
//         chunkArr.clear();
//         var res = UploadCompleateResponse.fromJson(finalRespResult);
//         if(status.isNotEmpty) {
//           if (status == "0") {
//             imageList.add("https://${res.data!.Bucket!}/${res.data!.Key!}");
//           } else {
//             updateImageList.add("https://${res.data!.Bucket!}/${res.data!.Key!}");
//           }
//         }
//         return UploadCompleateResponse.fromJson(finalRespResult);
//
//       } else {
//         chunkArr.clear();
//         bool result = await abortUpload(fileName,uploadId,/*requestDataModel["inventory_file_Parent_path"]*/);
//         if(result!=null){
//           return null;
//         }
//         return null;
//       }
//       //return isUploaded;
//     }catch(e){
//       //print('=====${e}');
//       throw ('$e ###');
//
//     }
//
//   }
//
//
//   static  Future<bool> abortUpload(String fileName,String uploadId,/*String inventoryFileParentPath*/) async {
//
//     // final thisUrl = "${FILE_UPLOAD_DRIVE}managedrive/drive/abort-upload";
//     //const thisUrl = "${AppConfig.shared.baseUrl}paire/drive/abort-upload";
//
//     const thisUrl = "http://sankar.posservice.dinetestapi.com/api/managedrive/v2/abort-upload";
//
//     debugPrint(thisUrl);
//     bool isAbortUploadDone = false;
//     try {
//       Map<String, dynamic> bodyParam = {
//         "fileName" : fileName,
//         //"inventory_file_Parent_path": inventoryFileParentPath,
//         "uploadId" : uploadId,
//       };
//       debugPrint('########${jsonEncode(bodyParam)}########');
//
//       final response = await http.post(
//         Uri.parse(thisUrl),
//         headers: ApiHeaders.apiheaders,
//         body: jsonEncode(bodyParam),
//       );
//
//       final responseString = jsonDecode(response.body);
//       debugPrint('########$responseString########');
//       //debugPrint('${response.statusCode}');
//       if (response.statusCode == 200) {
//         isAbortUploadDone = true;
//         //return DeleteFileResponse.fromJson(responseString);
//       }
//       else {
//         isAbortUploadDone = false;
//         throw Exception('Http code ${response.statusCode} due to which error occurred');
//       }
//
//       return isAbortUploadDone;
//
//     } catch (e) {
//       throw ('$e###');
//     }
//   }
//
//
//   static List _chunk(List list, int chunkSize) {
//     List chunks = [];
//     int len = list.length;
//     for (var i = 0; i < len; i += chunkSize) {
//       int size = i+chunkSize;
//       chunks.add(list.sublist(i, size > len ? len : size));
//     }
//     return chunks;
//     //List nums = [1,2,3,4,5];
//     //print(chunk(nums, 2));
//     // [[1,2], [3,4], [5]]
//   }
//
// }
//
//
//
//
