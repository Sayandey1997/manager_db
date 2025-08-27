

import 'package:kuick_diagram/home_screen_main/view/pages/model/page_settings_data.dart';

abstract class PageSettingsState {}

class PageSettingsInitialState extends PageSettingsState {}

class LoadingState extends PageSettingsState {}

class PageSettingsLoadedState extends PageSettingsState {
  final List<SettingsInputData> items; // Replace with your data model
  final List<String> settingMaster;
  PageSettingsLoadedState(this.items, this.settingMaster);
}

class CreatePageSettingsCacheLoadedState extends PageSettingsState {
  CreatePageSettingsCacheLoadedState();
}

class PageSettingsErrorState extends PageSettingsState {
  final String error;

  PageSettingsErrorState(this.error);
}
