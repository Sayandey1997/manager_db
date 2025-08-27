abstract class SettingState {}

class InitialState extends SettingState {}
class ErrorState extends SettingState {
  final String error;
  ErrorState(this.error);
}

class PasswordChangeLoadingState extends SettingState {}
class PasswordChangeSuccessState extends SettingState {
  final String message;
  PasswordChangeSuccessState(this.message);
}
class PasswordChangeErrorState extends SettingState {
  final String message;
  PasswordChangeErrorState(this.message);
}

class NameChangeLoadingState extends SettingState {}
class NameChangeSuccessState extends SettingState {
  final String message;
  NameChangeSuccessState(this.message);
}
class NameChangeErrorState extends SettingState {
  final String message;
  NameChangeErrorState(this.message);
}


class ProfileImageLoadingState extends SettingState {}
class ProfileImageSuccessState extends SettingState {
  final String message;
  final String length;
  final String imageUrl;
  ProfileImageSuccessState(this.message, this.length, this.imageUrl);
}
class ProfileImageErrorState extends SettingState {
  final String message;
  ProfileImageErrorState(this.message);
}