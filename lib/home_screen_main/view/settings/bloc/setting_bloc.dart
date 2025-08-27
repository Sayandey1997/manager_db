import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/file_upload/file_upload/model/upload_file_info_response.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/bloc/setting_event.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/bloc/setting_state.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/models/get_account_response.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/models/upload_result.dart';
import 'package:kuick_diagram/home_screen_main/view/settings/repository/settings_repo.dart';


class GetSettingBloc extends Bloc<SettingEvent, SettingState> {
  List<Setting>? items = [];
  List<Setting>? trashItems = [];
  Map<int, int> originalIndexes = {};
  bool isSendCode = true;
  bool isOtpField = false;
  bool isOtpVerified = false;
  bool passLoading = false;
  bool nameLoading = false;
  var headers, token, userId, prj, email, password, userName;

  GetSettingBloc() : super(InitialState()) {
    SettingsRepo? _settingsRepo = SettingsRepo();

    on<EditNameEvent>((event, emit) async {
      try {
        nameLoading = true;
        var data = await _settingsRepo.changeAccountName(event.updatedName);

        if (data != null && data.status == "success") {
          nameLoading = false;
          emit(NameChangeSuccessState(data.msg ?? "Name changed successfully"));
        } else {
          nameLoading = false;
          emit(NameChangeErrorState(data?.msg ?? "Unknown error"));
        }
      } catch (e) {
        nameLoading = false;
        emit(NameChangeErrorState("Error changing Name: $e"));
      }
    });
    on<EditPasswordEvent>((event, emit) async {
      try {
        passLoading = true;
        var data = await _settingsRepo.changeAccountPassword(event.password, event.confirmPassword);

        if (data != null && data.status == "success") {
          passLoading = false;
          emit(PasswordChangeSuccessState(data.msg!));
        } else {
          passLoading = false;
          emit(PasswordChangeErrorState(data.msg!));
        }
      } catch (e) {
        passLoading = false;
        emit(PasswordChangeErrorState("Error changing password: $e"));
      }
    });
    on<EditProfileImageEvent>((event, emit) async {
      try {
        emit(ProfileImageLoadingState());
        var response = await _settingsRepo.uploadSelectedFilesInfo(event.paths!);
        print('response>>>>>>>>>>>>>>> ${response!.uploadIdList} ');

        String message = "";
        String errorMsg = "";
        bool hasError = false;
        List<UploadFileInfo> uploadFileInfoArr = [];

        for (var item in response.uploadIdList) {
          if (item.status == 'error') {
            hasError = true;
            message = message + '${item.name} ,';
            errorMsg = '${item.msg}';
            // errorMsg = "An error occurred while uploading the file. Please try again later.";
          } else if (item.status == 'success') {
            for (var file in event.paths!) {
              if (item.name == file.name && item.uploadId.length > 0) {
                uploadFileInfoArr.add(UploadFileInfo(name: item.name, status: item.status, msg: item.msg, uploadId: item.uploadId, platformFile: file));
              }
            }
          }
        }
        if (hasError == true) {
          //showCustomToast(fToast, false, errorMsg);
        }

        if (uploadFileInfoArr.length > 0) {
          List<UploadResult>? response = await _settingsRepo.uploadFilesSelect(uploadFileInfoArr);

          print("DriveFileUploadResponse>>>>>>>>>${response}");

          if (response!.length > 0) {
            emit(ProfileImageSuccessState("files_uploaded_successfully", "${response.length}", response[0].finalResult.data!.key.toString()));
            //showCustomToast(fToast, true, "${response.length} ${Locales.string(context, 'files_uploaded_successfully')}");
          } else {
            emit(ProfileImageErrorState("fails_to_upload_file"));
            //showCustomToast(fToast, false, "${Locales.string(context, 'fails_to_upload_file')}");
          }
        }
      } catch (e) {
        emit(ErrorState("error: $e"));
      }
    });
    on<EditProfileImageEventForIOS>((event, emit) async {
      try {
        emit(ProfileImageLoadingState());
        var response = await _settingsRepo.uploadSelectedIOSFilesInfo(event.paths);
        print('response ${response!.uploadIdList} ');

        String message = "";
        String errorMsg = "";
        bool hasError = false;
        List<UploadIOSFileInfo> uploadFileInfoArr = [];

        for (var item in response.uploadIdList) {
          if (item.status == 'error') {
            hasError = true;
            message = message + '${item.name} ,';
            errorMsg = '${item.msg}';
            //errorMsg = "An error occurred while uploading the file. Please try again later.";
          } else if (item.status == 'success') {
            for (var file in event.paths) {
              if (item.name == file.name && item.uploadId.length > 0) {
                uploadFileInfoArr.add(UploadIOSFileInfo(name: item.name, status: item.status, msg: item.msg, uploadId: item.uploadId, mediaFile: file));
              }
            }
          }
        }
        if (hasError == true) {}

        if (uploadFileInfoArr.length > 0) {
          List<UploadResult>? response = await _settingsRepo.uploadIOSFilesSelect(uploadFileInfoArr);

          print("DriveFileUploadResponse>>>>>>>>>${response}");

          if (response!.length > 0) {
            emit(ProfileImageSuccessState("files_uploaded_successfully", "${response.length}", response[0].finalResult.data!.key.toString()));
            //showCustomToast(fToast, true, "${response.length} ${Locales.string(context, 'files_uploaded_successfully')}");
          } else {
            emit(ProfileImageErrorState("fails_to_upload_file"));
            //showCustomToast(fToast, false, "${Locales.string(context, 'fails_to_upload_file')}");
          }
        }
      } catch (e) {
        emit(ErrorState("error: $e"));
      }
    });
    on<EditProfileImageEventForDrop>((event, emit) async {
      try {
        emit(ProfileImageLoadingState());
        var response = await _settingsRepo.uploadFiles(event.paths);
        print('response ${response!.uploadIdList} ');

        String message = "";
        String errorMsg = "";
        bool hasError = false;
        List<UploadIOSFileInfo> uploadFileInfoArr = [];

        for (var item in response.uploadIdList) {
          if (item.status == 'error') {
            hasError = true;
            message = message + '${item.name} ,';
            errorMsg = '${item.msg}';
            //errorMsg = "An error occurred while uploading the file. Please try again later.";
          } else if (item.status == 'success') {
            for (var file in event.paths) {
              if (item.name == file.name && item.uploadId.length > 0) {
                uploadFileInfoArr.add(UploadIOSFileInfo(name: item.name, status: item.status, msg: item.msg, uploadId: item.uploadId, mediaFile: file));
              }
            }
          }
        }
        if (hasError == true) {}

        if (uploadFileInfoArr.length > 0) {
          List<UploadResult>? response = await _settingsRepo.uploadIOSFilesSelect(uploadFileInfoArr);

          print("DriveFileUploadResponse>>>>>>>>>${response}");

          if (response!.length > 0) {
            emit(ProfileImageSuccessState("files_uploaded_successfully", "${response.length}", response[0].finalResult.data!.key.toString()));
            //showCustomToast(fToast, true, "${response.length} ${Locales.string(context, 'files_uploaded_successfully')}");
          } else {
            emit(ProfileImageErrorState("fails_to_upload_file"));
            //showCustomToast(fToast, false, "${Locales.string(context, 'fails_to_upload_file')}");
          }
        }
      } catch (e) {
        emit(ErrorState("error: $e"));
      }
    });
  }
}
