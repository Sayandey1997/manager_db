import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kuick_diagram/home_screen_main/view/file_upload/file_upload/model/upload_file_info_response.dart';


abstract class SettingEvent {}

class EditNameEvent extends SettingEvent {
  final String updatedName;

  EditNameEvent(this.updatedName);
}
class EditProfileImageEvent extends SettingEvent {
  final List<PlatformFile> paths;

  EditProfileImageEvent(this.paths);
}
class EditProfileImageEventForIOS extends SettingEvent {
  List<XFile> paths;

  EditProfileImageEventForIOS(this.paths);
}
class EditProfileImageEventForDrop extends SettingEvent {
  List<XFile> paths;

  EditProfileImageEventForDrop(this.paths);
}
class UploadSelectFileEvent extends SettingEvent {
  List<UploadFileInfo> uploadFileInfoArr = [];

  UploadSelectFileEvent(this.uploadFileInfoArr);
}

class EditPasswordEvent extends SettingEvent {
  final String password;
  final String confirmPassword;

  EditPasswordEvent(this.password, this.confirmPassword);
}


