import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:website_builder/core/common/common_functions.dart';
import 'package:website_builder/features/auth/ui/auth_common.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/project_head_info/project_head_info_bloc/project_head_info_event.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/project_head_info/project_head_info_bloc/project_head_info_state.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/project_head_info/project_head_info_bloc/setup_project_repo.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/project_head_info/project_head_info_widgets/project_head_info_step.dart';
import 'package:website_builder/features/select_template/models/get_create_setup_project_response.dart';
import 'package:website_builder/features/select_template/models/platform_type_data_model.dart';
import 'package:website_builder/features/select_template/models/prfLangType_datamodel.dart';
import 'package:website_builder/features/select_template/models/project_setup_type.dart';


class ProjectSetupBloc extends Bloc<ProjectSetupEvent, ProjectSetupState> {
  final SetupProjectRepo? _projectSetupRepo;
  ProjectSetupBloc(this._projectSetupRepo) : super(ProjectSetupState()) {
    on<FetchProjectSetupType>((event, emit) async {
      emit(state.copyWith(isLoading: true));
      try {
      Map<String, dynamic>?  data = await _projectSetupRepo?.fetchPrefGoal();
      ProjectSetupTypeDataModel? finalData = ProjectSetupTypeDataModel.fromMap(data??{});
        if (finalData.status.toString().toLowerCase() == "success") {
          List<String> projectSetupTypeList=[];
          if(!checkEmpty(finalData.data)){
            for(Datum item in finalData.data??[]){
              projectSetupTypeList.add(item.type??"");
            }
          }
          print(projectSetupTypeList);
          emit(state.copyWith(projectSetupType: projectSetupTypeList));
        } else {
          emit(ProjectSetupErrorState(finalData.msg??""));
        }
    }catch(e){
      emit(ProjectSetupErrorState("error: $e"));
    }
    });
    on<FetchPlatformType>((event, emit) async {
      emit(state.copyWith(isLoading: true));
      try {
        Map<String, dynamic>?  data = await _projectSetupRepo?.fetchPlatformType();
        ProjectPlatformTypeDataModel? finalData = ProjectPlatformTypeDataModel.fromMap(data??{});
        if (finalData.status.toString().toLowerCase() == "success") {
          emit(state.copyWith(projectPlatformType: finalData.data));
        } else {
          emit(ProjectSetupErrorState(finalData.msg??""));
        }
      }catch(e){
        emit(ProjectSetupErrorState("error: $e"));
      }
    });
    on<FetchPrfLang>((event, emit) async {
      emit(state.copyWith(isLoading: true));
      try {
        Map<String, dynamic>?  data = await _projectSetupRepo?.fetchPrefLang();
        ProjectPrfLangDataModel? finalData = ProjectPrfLangDataModel.fromMap(data??{});
        if (finalData.status.toString().toLowerCase() == "success") {
          List<String> projectPrfLangList=[];
          if(!checkEmpty(finalData.data)){
            for(LangData item in finalData.data??[]){
              projectPrfLangList.add(item.lang??"");
            }
          }
          emit(state.copyWith(projectPrefLang: projectPrfLangList));
        } else {
          emit(ProjectSetupErrorState(finalData.msg??""));
        }
      }catch(e){
        emit(ProjectSetupErrorState("error: $e"));
      }
    });
    on<AddSetupProjects>((event, emit) async {
      emit(state.copyWith(isLoading: true));
      try {
        Map<String, dynamic>?  data = await _projectSetupRepo?.addSetupProjects(projectSettingId: event.projectSettingId, projectId: event.projectId, projectSetupType: event.projectSetupType, projectType: event.projectType, projectPlatform: event.projectPlatform, projectLang: event.projectLang,projectFavicon: event.projectFavicon,projectLogo: event.projectLogo);
        AddSetupProjectsDataModel? finalData = AddSetupProjectsDataModel.fromMap(data??{});
        if (finalData.status.toString().toLowerCase() == "success") {
          if(!checkEmpty(finalData.data)&&!checkEmpty(finalData.data?.first.projectSettingId)){
            ProjectInfoDataStore().setProjectInfoData(
                ProjectInfoData(
                  projectSettingId: finalData.data?.first.projectSettingId,
                )
            );
          }
           ProjectInfoDataStore().closePopUp(needClearData: false);
          if(event.projectSetupType == "branding"){
            await ProjectInfoDataStore().navigateProjectHeadInfoStep(projectHeadInfoStep: 3,isWelcomePopup:event.isWelcomePopup);
          }else{
            await ProjectInfoDataStore().navigateProjectHeadInfoStep(projectHeadInfoStep: 2,isWelcomePopup:event.isWelcomePopup);
          }
        } else {
          showToastMessage(globalContext, false, finalData.msg);
          // emit(ProjectSetupErrorState(finalData.msg??""));
        }
      }catch(e){
        emit(ProjectSetupErrorState("error: $e"));
      }
    });
  }
}
