import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/home/api_constants.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home_screen_main/view/file_upload/file_upload/model/file_info.dart';
import 'package:kuick_diagram/home_screen_main/view/file_upload/file_upload/model/upload_file_info_response.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/models/file_complete_upload_response.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/models/name_change_response.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/models/password_change_response.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/models/upload_result.dart';
import 'package:mime/mime.dart';


class SettingsRepo {
  List<UploadResult> driveFileUploadResponse = [];
  String myFile = '';
  String statusUploading = 'in-upload';
  String startFile = '';
  bool isDataLoading = false;
  dynamic uploadFileInfoData;
  static int MAX_CHUNK_SIZE = 10000000;

  Future<NameChangeResponse?> changeAccountName(String name) async {
    var headers = await HiveDBService().hiveGetObject("headers");
    var token = await HiveDBService().hiveGetString("token");
    var userId = await HiveDBService().hiveGetString("userId");
    var prj = await HiveDBService().hiveGetString("prj");
    var email = await HiveDBService().hiveGetString("email");

    dynamic param = {
      "inputData": {
        "formdata": {
          "name": name,
          "password": "",
        }
      }
    };

    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(headers))}';
    // print("headers:: ${ApiHeaders.headers}");
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.changeName), body: jsonEncode(param), headers: ApiHeaders.headers);
      final Map<String, dynamic> getData = jsonDecode(response.body);
      print("Change Name:: $getData");
      NameChangeResponse nameChangeResponse = NameChangeResponse.fromJson(getData);
      if (checkStatus('${response.statusCode}', nameChangeResponse.status!.toLowerCase(), nameChangeResponse.msg!) == "success") {
        return nameChangeResponse;
      } else {
        showToastMessage(ctx!, false, "Something went wrong!");
        return NameChangeResponse.fromJson({});
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return NameChangeResponse.fromJson({});
    }
  }

  Future<PasswordChangeResponse> changeAccountPassword(String password, String confirmPassword) async {
    var headers = await HiveDBService().hiveGetObject("headers");
    var token = await HiveDBService().hiveGetString("token");
    var userId = await HiveDBService().hiveGetString("userId");
    var prj = await HiveDBService().hiveGetString("prj");
    var email = await HiveDBService().hiveGetString("email");

    dynamic param = {
      "inputData": {
        "formdata": {
          "name": "",
          "password": confirmPassword,
        }
      }
    };
    print("headers:: $headers");
    print("param:: ${jsonEncode(param)}");
    ApiHeaders.headers['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode(headers))}';
    try {
      Response response = await http.post(Uri.parse(Urls.baseUrl_ + ApiKeys.changePassword), body: jsonEncode(param), headers: ApiHeaders.headers);
      final Map<String, dynamic> getData = jsonDecode(response.body);
      print("Change Password:: $getData");

      PasswordChangeResponse passwordChangeResponse = PasswordChangeResponse.fromJson(getData);

      if (checkStatus('${response.statusCode}', passwordChangeResponse.status!.toLowerCase(), passwordChangeResponse.msg!) == "success") {
        return passwordChangeResponse;
      } else {
        showToastMessage(ctx!, false, "Something went wrong!");
        return PasswordChangeResponse.fromJson({});
      }
    } catch (e) {
      showToastMessage(ctx!, false, "Something went wrong!");
      return PasswordChangeResponse.fromJson({});
    }
  }

  Future<UploadFileInfoResponse> uploadFiles(List<XFile> _paths) async {
    List<FileInfo> fileInfoList = [];
    UploadFileInfoResponse uploadFileInfoData = UploadFileInfoResponse(msg: "", status: "", uploadIdList: []);
    List<XFile> failsToUpload = [];
    isDataLoading = true;
    for (var file in _paths) {
      int size = await file.length();
      //print ('mediaFile size:$size');
      String? strSize = size.toString();
      String name = file.name;
      String? mimeType = lookupMimeType(file.name);
      //print('mimeType_path:$mimeType');
      if (mimeType == null) {
        //final bytes = (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) ? await File(file.path!).readAsBytes() : file.bytes!;
        final bytes = await file.readAsBytes();
        mimeType = lookupMimeType('image_without_extension', headerBytes: bytes);
        //print('mimeType_header:$mimeType');
      }
      fileInfoList.add(FileInfo(name: name, size: strSize, type: mimeType));
    }
    var fileInfoListJson = fileInfoList;
    // print(fileInfoListJson);

    Map<String, dynamic> requestDataModel = {"inventory_file_Parent_path": "6183526", "files": fileInfoList};

    print("uploadFiles.................${json.encode(requestDataModel)}");

    try {
      UploadFileInfoResponse? response = await uploadFileInfo(requestDataModel);
      // if (checkStatus('${response.statusCode}', passwordChangeResponse.status!.toLowerCase(), passwordChangeResponse.msg!) == "success") {
      if (response != null && response.status == "success") {
        if (response.uploadIdList != null && response.uploadIdList.isNotEmpty) {
          uploadFileInfoData = response;
        }
      } else {
        debugPrint("======$response======");
        //failsToUpload.add(file);
      }
      //}
    } catch (e) {
      debugPrint("********uploadFiles $e********");
    }
    isDataLoading = false;
    return uploadFileInfoData;
  }

  Future<UploadFileInfoResponse> uploadSelectedIOSFilesInfo(List<dynamic> _paths) async {
    List<FileInfo> fileInfoList = [];
    UploadFileInfoResponse uploadFileInfoData = UploadFileInfoResponse(msg: "", status: "", uploadIdList: []);
    List<XFile> failsToUpload = [];
    isDataLoading = true;
    for (var file in _paths) {
      int size = await file.length();
      String? strSize = size.toString();
      String name = file.name;
      String? mimeType = lookupMimeType(file.name);
      if (mimeType == null) {
        final bytes = await file.readAsBytes();
        mimeType = lookupMimeType('image_without_extension', headerBytes: bytes);
        //print('mimeType_header:$mimeType');
      }
      fileInfoList.add(FileInfo(name: name, size: strSize, type: mimeType));
    }
    var fileInfoListJson = fileInfoList;
    print(fileInfoListJson);

    Map<String, dynamic> requestDataModel = {"inventory_file_Parent_path": "5183526", "files": fileInfoList};
    try {
      UploadFileInfoResponse? response = await uploadFileInfo(requestDataModel);
      if (response != null && response.status == "success") {
        if (response.uploadIdList != null && response.uploadIdList.isNotEmpty) {
          uploadFileInfoData = response;
        }
      } else {
        debugPrint("======$response======");
        //failsToUpload.add(file);
      }
      //}
    } catch (e) {
      debugPrint("********uploadSelectedFilesInfo $e********");
    }
    isDataLoading = false;
    return uploadFileInfoData;
  }

  Future<UploadFileInfoResponse> uploadSelectedFilesInfo(List<PlatformFile> _paths) async {
    List<FileInfo> fileInfoList = [];
    uploadFileInfoData = UploadFileInfoResponse(msg: "", status: "", uploadIdList: []);
    List<PlatformFile> failsToUpload = [];
    isDataLoading = true;
    //notifyListeners();

    for (var file in _paths) {
      String? size = file.size.toString();
      String name = file.name;
      String? mimeType = lookupMimeType(file.name);
      //print('mimeType_path:$mimeType');
      if (mimeType == null) {
        final bytes = Platform.isLinux
            ? await File(file.path!).readAsBytes()
            : (!kIsWeb && (Platform.isAndroid || Platform.isIOS))
                ? await File(file.path!).readAsBytes()
                : file.bytes!;
        mimeType = lookupMimeType('image_without_extension', headerBytes: bytes);
        //print('mimeType_header:$mimeType');
      }
      fileInfoList.add(FileInfo(name: name, size: size, type: mimeType));
    }
    var fileInfoListJson = fileInfoList;
    print(fileInfoListJson);

    Map<String, dynamic> requestDataModel = {"inventory_file_Parent_path": "6183526", "files": fileInfoList};

    try {
      UploadFileInfoResponse? response = await uploadFileInfo(requestDataModel);
      if (response != null && response.status == "success") {
        //if(response.fileUrls != null && response.fileUrls.isNotEmpty)
        if (response.uploadIdList != null && response.uploadIdList.isNotEmpty) {
          uploadFileInfoData = response;
        }
      } else {
        debugPrint("======$response======");
        //failsToUpload.add(file);
      }
      //}
    } catch (e) {
      debugPrint("********uploadSelectedFilesInfo ${e}********");
    }

    print("uploadFileInfoData.msg: ${uploadFileInfoData.msg}");
    print("uploadFileInfoData.msg: ${uploadFileInfoData.status}");
    print("uploadFileInfoData.uploadIdList: ${uploadFileInfoData.uploadIdList}");

    isDataLoading = false;
    //notifyListeners();
    return uploadFileInfoData;
  }

  Future<UploadFileInfoResponse?> uploadFileInfo(Map<String, dynamic> requestDataModel) async {
    //var headers = await HiveDBService().hiveGetObject("headers");
    // ApiHeaders.posHeader['x-token'] = '${ApiHeaders.getEncodedRequest(jsonEncode({}))}';
    final thisUrl = "${Urls.FILE_UPLOAD_DRIVE}managedrive/drive/v2/start-upload";

    try {
      final response = await http.post(
        Uri.parse(thisUrl),
        headers: ApiHeaders.posHeader,
        body: jsonEncode(requestDataModel),
      );

      //debugPrint(thisUrl);
      final responseString = jsonDecode(response.body);
      debugPrint('########uploadFileInfo-Response:$responseString########');
      //debugPrint('${response.statusCode}');
      if (response.statusCode == 200) {
        return UploadFileInfoResponse.fromJson(responseString);
      } else {
        throw Exception('Http code ${response.statusCode} due to which error occurred');
      }
    } catch (e) {
      throw ('$e###');
    }
  }

  Future<List<UploadResult>> uploadFilesSelect(List<UploadFileInfo> _uploadFilesInfo) async {
    List<UploadResult> uploadedData = [];
    List<PlatformFile> failsToUpload = [];
    isDataLoading = true;
    // notifyListeners();
    dynamic requestDataModel = {
      "inventory_file_Parent_path": "6183526",
    };
    print("uploadFilesSelect.................${json.encode(requestDataModel)}");

    try {
      print('_uploadFilesInfo, ${_uploadFilesInfo.length}');
      for (var i = 0; i < _uploadFilesInfo.length; i++) {
        UploadFileInfo fileInfo = _uploadFilesInfo[i];
        statusUploading = 'in-upload';
        startFile = fileInfo.name;
        print('-------#filename#------------${startFile}');
        //notifyListeners();
        bool isLastRequest = false;
        if (i == _uploadFilesInfo.length - 1) {
          isLastRequest = true;
        }
        // print('_uploadFilesInfo, ${_uploadFilesInfo.length}' );
        UploadResult? response = await uploadFilesSelectToDrive(fileInfo, requestDataModel, isLastRequest);
        //print('DriveFileUploadResponse:response?.status, ${response?.status}' );
        if (response != null && response.isSuccess) {
          myFile = fileInfo.name;
          //notifyListeners();
          statusUploading = 'in-upload';
          uploadedData.add(response);
          driveFileUploadResponse = uploadedData;
          print('-------#filename#------------${fileInfo.name}');
        } else {
          failsToUpload.add(fileInfo.platformFile);
        }
      }

      if (uploadedData.length == _uploadFilesInfo.length) {
        for (var item in driveFileUploadResponse) {
          if (item.isSuccess) {
            statusUploading = 'upload-complete';
          }
        }
      }
    } catch (e) {
      debugPrint("********uploadFilesSelect $e********");
    }
    isDataLoading = false;
    return uploadedData;
  }

  Future<List<UploadResult>> uploadIOSFilesSelect(List<UploadIOSFileInfo> _uploadFilesInfo) async {
    List<UploadResult> uploadedData = [];
    List<XFile> failsToUpload = [];
    isDataLoading = true;
    //notifyListeners();
    dynamic requestDataModel = {
      "inventory_file_Parent_path": "6183526",
    };
    print("uploadIOSFilesSelect.................${json.encode(requestDataModel)}");

    try {
      print('_uploadFilesInfo, ${_uploadFilesInfo.length}');
      for (var i = 0; i < _uploadFilesInfo.length; i++) {
        UploadIOSFileInfo fileInfo = _uploadFilesInfo[i];
        bool isLastRequest = false;
        if (i == _uploadFilesInfo.length - 1) {
          isLastRequest = true;
        }
        print('_uploadFilesInfo, ${_uploadFilesInfo.length}');
        UploadResult? response = await uploadIOSFilesSelectToDrive(fileInfo, requestDataModel, isLastRequest);
        if (response != null && response.isSuccess) {
          uploadedData.add(response);
        } else {
          failsToUpload.add(fileInfo.mediaFile);
        }
      }
    } catch (e) {
      debugPrint("********uploadIOSFilesSelect $e********");
    }
    isDataLoading = false;
    //notifyListeners();
    return uploadedData;
  }

  Future<UploadResult?> uploadFilesSelectToDrive(UploadFileInfo fileInfo, Map<String, dynamic> requestDataModel, bool isLastRequest) async {
    try {
      Uint8List bytes = (!kIsWeb && (Platform.isAndroid || Platform.isIOS || Platform.isLinux)) ? await File(fileInfo.platformFile.path!).readAsBytes() : fileInfo.platformFile.bytes!;
      UploadResult uploadResult = await chunkUploader(fileInfo.name, fileInfo.uploadId, bytes, requestDataModel);
      if (uploadResult.isSuccess == true) {
        return uploadResult;
      } else {
        throw Exception('Http code ${e} due to which error occurred');
        //'Http code ${finalResponse?.statusCode} due to which error occurred');
      }
    } catch (e) {
      //print('=====${e}');
      throw ('$e ###');
    }
  }

  Future<UploadResult?> uploadIOSFilesSelectToDrive(UploadIOSFileInfo fileInfo, Map<String, dynamic> requestDataModel, bool isLastRequest) async {
    try {
      final bytes = await fileInfo.mediaFile.readAsBytes();
      UploadResult uploadResult = await chunkUploader(fileInfo.name, fileInfo.uploadId, bytes, requestDataModel);

      if (uploadResult.isSuccess == true) {
        if (isLastRequest) {
          //ref.read(driveFileProvider).refreshCurrentFolder();
          print('===============Refresh pages==========');
        }
        return uploadResult;
      } else {
        throw Exception('Http code $e due to which error occurred');
      }
    } catch (e) {
      throw ('$e ###');
    }
  }

  Future<UploadResult> chunkUploader(String fileName, String uploadId, Uint8List bytes, Map<String, dynamic> requestDataModel) async {
    try {
      bool isUploaded = false;
      String? mimeType = lookupMimeType(fileName);
      int maxChunkSize = MAX_CHUNK_SIZE;
      List chunkArr = chunk(bytes, maxChunkSize);
      List<EtagData> etagList = [];

      String getUploadUrl = '${Urls.FILE_UPLOAD_DRIVE}managedrive/drive/v2/get-upload-url';

      for (int index = 0; index < chunkArr.length; index++) {
        int partNumber = index + 1;
        requestDataModel["fileName"] = fileName;
        requestDataModel["partNumber"] = partNumber.toString();
        requestDataModel["uploadId"] = uploadId;

        final tempResponse = await http.post(
          Uri.parse(getUploadUrl),
          headers: ApiHeaders.posHeader,
          body: jsonEncode(requestDataModel),
        );

        if (tempResponse.statusCode == 200) {
          Map<String, dynamic> responseString = jsonDecode(tempResponse.body);
          String presignedUrl = responseString['presignedUrl'];
          final chunkBytes = chunkArr[index];
          final chunkUpResp = await http.put(
            Uri.parse(presignedUrl),
            headers: {'Content-Type': mimeType!},
            body: chunkBytes,
          );

          if (chunkUpResp.statusCode == 200) {
            Map<String, String> header = chunkUpResp.headers;
            String eTagValue = header['etag'] as String;
            etagList.add(EtagData(ETag: eTagValue, PartNumber: partNumber));
          }
        }
      }

      Map<String, dynamic> requestData = {
        'fileName': fileName,
        'parts': etagList,
        'uploadId': uploadId,
        'inventory_file_Parent_path': requestDataModel['inventory_file_Parent_path'],
      };

      String completeUploadUrl = '${Urls.FILE_UPLOAD_DRIVE}managedrive/drive/v2/complete-upload';

      final finalResponse = await http.post(
        Uri.parse(completeUploadUrl),
        headers: ApiHeaders.posHeader,
        body: jsonEncode(requestData),
      );

      print("finalResponse:: $finalResponse");
      Map<String, dynamic> finalRespResult = jsonDecode(finalResponse.body);
      FileCompleteUploadResponse finalResult = FileCompleteUploadResponse.fromJson(finalRespResult);

      if (finalResponse.statusCode == 200 && finalRespResult['status'] == 'success') {
        chunkArr.clear();
        isUploaded = true;
        return UploadResult(finalResult: finalResult, isSuccess: isUploaded);
      } else {
        chunkArr.clear();
        isUploaded = false;
        var result = await abortUpload(fileName, uploadId, requestDataModel["inventory_file_Parent_path"], ApiHeaders.headers);
        return result;
      }
    } catch (e) {
      throw ('$e ###');
    }
  }

  Future<UploadResult> abortUpload(String fileName, String uploadId, String inventoryFileParentPath, Map<String, String> headers) async {
    final thisUrl = "${Urls.FILE_UPLOAD_DRIVE}managedrive/drive/v2/abort-upload";

    debugPrint(thisUrl);
    bool isAbortUploadDone = false;
    try {
      Map<String, dynamic> bodyParam = {
        "fileName": fileName,
        "inventory_file_Parent_path": inventoryFileParentPath,
        "uploadId": uploadId,
      };
      debugPrint('########${jsonEncode(bodyParam)}########');

      final response = await http.post(
        Uri.parse(thisUrl),
        headers: headers,
        body: jsonEncode(bodyParam),
      );

      FileCompleteUploadResponse responseString = jsonDecode(response.body);
      debugPrint('########$responseString########');
      //debugPrint('${response.statusCode}');
      if (response.statusCode == 200) {
        isAbortUploadDone = true;
        return UploadResult(finalResult: responseString, isSuccess: isAbortUploadDone);
      } else {
        isAbortUploadDone = false;
        throw Exception('Http code ${response.statusCode} due to which error occurred');
      }

      //return UploadResult(finalResult: responseString, isSuccess: isAbortUploadDone);
    } catch (e) {
      throw ('$e###');
    }
  }

  List chunk(List list, int chunkSize) {
    List chunks = [];
    int len = list.length;
    for (var i = 0; i < len; i += chunkSize) {
      int size = i + chunkSize;
      chunks.add(list.sublist(i, size > len ? len : size));
    }
    return chunks;
  }
}

class EtagData {
  late final int PartNumber;
  late final String ETag;

  EtagData({required this.ETag, required this.PartNumber});

  Map toJson() => {
        'ETag': ETag,
        'PartNumber': PartNumber,
      };
}
