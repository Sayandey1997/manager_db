abstract class PageSettingsEvent {}

class FetchPageSettingsDataEvent extends PageSettingsEvent {
  final String pageId;
  final String projectId;

  FetchPageSettingsDataEvent(this.pageId,this.projectId);
}

class AddPageSettingsDataEvent extends PageSettingsEvent {
  final String cmsPageId;
  final String cmsSettingId;
  final String cmsSettingKey;
  final String cmsSettingValue;
  final String projectId;


  AddPageSettingsDataEvent(this.cmsPageId, this.cmsSettingId, this.cmsSettingKey, this.cmsSettingValue,this.projectId);
}

class CreatePageSettingsCacheEvent extends PageSettingsEvent {
  final String projectId;

  CreatePageSettingsCacheEvent(this.projectId);
}