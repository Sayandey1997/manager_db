import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/bloc/page_settings_event.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/bloc/page_settings_state.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/model/page_cache_data.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/model/page_settings_data.dart';
import 'package:kuick_diagram/home_screen_main/view/pages/repository/page_repo.dart';

class PageSettingsBloc extends Bloc<PageSettingsEvent, PageSettingsState> {
  final PageRepo? _pageRepo;
  PageSettingsData? pageDataModel;
  List<Setting> pageSettings = [];
  List<String> settingsMaster = [];
  List<SettingsInputData> pageSettingsInputData = [];
  var projectId="0";

  PageSettingsBloc(this._pageRepo) : super(PageSettingsInitialState()) {
    on<FetchPageSettingsDataEvent>((event, emit) async {
      try {
        projectId = event.projectId;
        pageDataModel = await _pageRepo?.getPageSettings(int.parse(event.pageId),int.parse(event.projectId));
        if (pageDataModel!.status == "Success") {
          pageSettings = pageDataModel!.setting!;
          settingsMaster = pageDataModel!.settingMaster!;
          print("pageDataModel $pageDataModel");
          print("settingsMasterBloc $settingsMaster");
          pageSettingsInputData.clear();
          for (var settings in pageSettings) {
            var projectsItem = SettingsInputData(
              cmsSettingId: settings.cmsSettingId,
              cmsPageId: settings.cmsPageId,
              cmsSettingKey: settings.cmsSettingKey,
              cmsSettingValue: settings.cmsSettingValue,
            );
            pageSettingsInputData.add(projectsItem);
          }
          emit(PageSettingsLoadedState(pageSettingsInputData, settingsMaster));
        } else {
          emit(PageSettingsErrorState("error: ${pageDataModel!.msg}"));
        }
      } catch (e) {
        emit(PageSettingsErrorState("error: $e"));
      }
    });

    on<AddPageSettingsDataEvent>((event, emit) async {
      try {
        var data = await _pageRepo?.addPageSettings(int.parse(event.cmsPageId), int.parse(event.cmsSettingId),
            event.cmsSettingKey, event.cmsSettingValue, int.parse(event.projectId));
        if (data!["status"] == 'Success') {
          print(event.cmsSettingValue);
          print(event.cmsSettingId);
          add(FetchPageSettingsDataEvent(event.cmsPageId,event.projectId));
        } else {
          emit(PageSettingsErrorState("error: ${pageDataModel!.msg}"));
        }
      } catch (e) {
        emit(PageSettingsErrorState("error: $e"));
      }
    });

    on<CreatePageSettingsCacheEvent>((event, emit) async {
      try {
        PageSettingsCacheData? pageDataModel = await _pageRepo?.createPageSettingsCache(int.parse(event.projectId));
        // if (pageDataModel!.status == "Success") {
        //   emit(CreatePageSettingsCacheLoadedState());
        // } else {
        //   emit(PageSettingsErrorState("error: ${pageDataModel.msg}"));
        // }
      } catch (e) {
        emit(PageSettingsErrorState("error: $e"));
      }
    });
  }
}
