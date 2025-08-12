import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:website_builder/core/extensions/extensions.dart';
import 'package:website_builder/features/auth/ui/auth_common.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/add_project_repo.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/bloc/projectEvent.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/bloc/projectState.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/create_project/create_project_widgets/create_Project_step.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_bloc.dart';
import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_event.dart';
import 'package:website_builder/features/select_template/models/add_domain_data_model.dart';
import 'package:website_builder/features/select_template/models/create_prj_data_model.dart';
import 'package:website_builder/features/select_template/models/get_project_response.dart';
import 'package:website_builder/hive_db_provider.dart';

import '../../../../../../core/common/common_functions.dart';
import '../../../../models/prfLangType_datamodel.dart';
import '../../project_head_info/project_head_info_bloc/setup_project_repo.dart';

class GetProjectBloc extends Bloc<ProjectEvent, ProjectState> {
  final ProjectRepo? _projectRepo;
  final SetupProjectRepo? _projectSetupRepo;

  GetProjectBloc(this._projectRepo, this._projectSetupRepo) : super(ProjectState()) {
    on<GeneralSettings>((event, emit) async {
      emit(state.copyWith(isLoading: true));

      try {
        EasyLoading.show();
        final data = await _projectRepo?.updateProjectDetails(
          projectId: event.projectId ?? '',
          projectName: event.projectName ?? "",
          projectDesc: event.projectDesc ?? "",
          platform: event.projectSettingPlatform ?? "",
          preferredLang: event.projectSettingsPrefLang ?? "",
          type: event.projectSettingsType ?? "",
          logo: event.projectLogo,
          favicon: event.projectFavIcon,
        );

        if ((data?['status'] ?? '').toLowerCase() == 'success') {
          EasyLoading.dismiss();
          showToastMessage(ctx!, true, data?['msg'] ?? "Updated successfully");
          add(FetchGeneralSetupData(projectId: event.projectId?.toInt ));
          emit(state.copyWith(isLoading: false));
        } else {
          EasyLoading.dismiss();
          emit(state.copyWith(errorMsg: data?['msg'], isLoading: false));
        }
      } catch (e) {
        EasyLoading.dismiss();
        emit(state.copyWith(errorMsg: "error: $e", isLoading: false));
      }
    });
    on<AddProject>((event, emit) async {
      EasyLoading.show();
      emit(state.copyWith(isLoading: true));
      try {
         Map<String,dynamic>? data = await _projectRepo?.addProjects(event.projectName,event.workspaceId,event.projectDec,event.projectId);
         CreatePrjDataModel? finalData=CreatePrjDataModel.fromMap(data??{});
         if (finalData.status.toString().toLowerCase() == "success") {
           EasyLoading.dismiss();
           emit(state.copyWith(isLoading: false,currentProjectId:finalData.data?.cmsProjectId,currentWorkSpace: event.workspaceId.toString(),errorMsg: null));
           GetProjectBloc projectBloc = BlocProvider.of<GetProjectBloc>(globalContext);
            projectBloc.add(FetchWorkspaceProjectDataEvent(event.workspaceId));
           ProjectDataStore().setProjectData(CreateProjectData(projectId: finalData.data?.cmsProjectId, projectUrl: finalData.data?.link,));
           await Future.delayed(Duration.zero, () {
             ProjectDataStore().closePopUp(needClearData: false);
             ProjectDataStore().navigateProjectStep(createProjectStep: 2,isWelcomePopup: event.isWelcomePopup, workspaceId: event.workspaceId, projectId: finalData.data?.cmsProjectId?.toInt, projectName: event.projectName, projectDec: event.projectDec);
           });
        } else {
           EasyLoading.dismiss();
          emit(state.copyWith(errorMsg: finalData.msg,isLoading: false));
        }
      } catch (e) {
        EasyLoading.dismiss();
        emit(state.copyWith(errorMsg: "error: $e",isLoading: false));
      }
    });
    on<FetchWorkspaceProjectDataEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true,items: [],trashItems: []));
       emit(GeneralSetupLoading());
      try {
        // EasyLoading.show();
        var data = await _projectRepo?.getWorkspaceProjects(event.workspaceId);
        if (data!.status == "success") {
          // EasyLoading.dismiss();
         String? userId = await HiveDBService().hiveGetString("userId");
          getOnBoarding(userId, globalContext,isLoginUser: true);
          final items = data.data?.project;
          final trashItems = data.data?.trsproject;
          BlocProvider.of<WorkspaceBloc>(globalContext).add(FetchWorkspaceEvent(needFetchProject: false));
          emit(state.copyWith(items: items, trashItems: trashItems, isLoading: false,errorMsg: null));
          emit(FetchProjectsListData(items, trashItems));
          // List<Project>? ,, List<Project>?
        } else {
          // EasyLoading.dismiss();
          emit(state.copyWith(errorMsg: data.msg,isLoading: false));
        }
      } catch (e) {
        // EasyLoading.dismiss();
        emit(state.copyWith(errorMsg: "error: $e",isLoading: false));
      }
    });
    on<EditItemEvent>((event, emit) async {
      EasyLoading.show();
      emit(state.copyWith(isLoading: true));
      try {
        var data = await _projectRepo?.editProjects(event.itemId, event.updatedItem);
        if (data!.status == "Success") {
          EasyLoading.dismiss();
          var projectsItem = Project(cmsProjectId: event.itemId, cmsProjectName: event.updatedItem);
          final updatedItems = List<Project>.from(state.items);
          updatedItems[event.index] = projectsItem;
          emit(state.copyWith(items: updatedItems, isLoading: false,errorMsg: null));
        } else {
          EasyLoading.dismiss();
          emit(state.copyWith(errorMsg: data.msg,isLoading: false));
        }
      } catch (e) {
        EasyLoading.dismiss();
        emit(state.copyWith(errorMsg: "error: $e",isLoading: false));
      }
    });
    on<DeleteItemEvent>((event, emit) async {
      EasyLoading.show();
      try {
        var data = await _projectRepo?.deleteProjects(event.itemId, event.type);
        if (data!.status == "Success") {
          EasyLoading.dismiss();
          final updatedItems = List<Project>.from(state.items);
          updatedItems.removeAt(event.index);
          final updatedTrashItems = List<Project>.from(state.trashItems);
          updatedTrashItems.insert(0, state.items[event.index]);
          emit(state.copyWith(
              items: updatedItems,
              trashItems: updatedTrashItems,
              isLoading: false,errorMsg: null));
        } else {
          EasyLoading.dismiss();
          emit(state.copyWith(errorMsg: data.msg,isLoading: false));
        }
      } catch (e) {
        EasyLoading.dismiss();
        emit(state.copyWith(errorMsg: "error: $e",isLoading: false));
      }
    });
    on<DeleteTrashItemEvent>((event, emit) async {
      // EasyLoading.show();
      emit(GeneralSetupLoading());
      try {
        var data = await _projectRepo?.deleteTrashProjects(event.itemId, event.type);
        if (data!.status == "Success") {
          // EasyLoading.dismiss();
          final updatedTrashItems = List<Project>.from(state.trashItems);
          updatedTrashItems.removeWhere((element) => element.cmsProjectId == event.itemId);
          BlocProvider.of<WorkspaceBloc>(globalContext).add(FetchWorkspaceEvent(needFetchProject: false));
          emit(FetchProjectsListData(updatedTrashItems, updatedTrashItems));
          // emit(state.copyWith(trashItems: updatedTrashItems, isLoading: false,errorMsg: null));
        } else {
          // EasyLoading.dismiss();
          emit(state.copyWith(errorMsg: data.msg,isLoading: false));
        }
      } catch (e) {
        EasyLoading.dismiss();
        emit(state.copyWith(errorMsg: "error: $e",isLoading: false));
      }
    });
    on<RestoreTrashItemEvent>((event, emit) async {
      EasyLoading.show();
      try {
        var data = await _projectRepo?.restoreTrashProjects(event.itemId);
        if (data!.status == "Success") {
          EasyLoading.dismiss();
          final updatedTrashItems = List<Project>.from(state.trashItems);
          final updatedItems = List<Project>.from(state.items);
          final removedItem = updatedTrashItems[event.index];
          updatedItems.insert(0,removedItem);
          updatedTrashItems.removeAt(event.index);
          emit(state.copyWith(items: updatedItems, trashItems: updatedTrashItems, isLoading: false,errorMsg: null));
        } else {
          EasyLoading.dismiss();
          emit(state.copyWith(errorMsg: data.msg,isLoading: false,));
        }
      } catch (e) {
        EasyLoading.dismiss();
        emit(state.copyWith(errorMsg: "error: $e",isLoading: false));
      }
    });
    on<SearchEvent>((event, emit) async {
      emit(state.copyWith(searchQuery: event.searchQuery));
    });
    on<AddDomain>((event, emit) async {
      emit(state.copyWith(isLoading: true));
      try {
        EasyLoading.show();
        Map<String,dynamic>? data = await _projectRepo?.addDomain(event.domainName??"",event.workspaceId,event.projectId);
        AddDomainDataModel? finalData=AddDomainDataModel.fromMap(data??{});
        if (finalData.status.toString().toLowerCase() == "success") {
          EasyLoading.dismiss();
          await Future.delayed(Duration.zero, () {
            ProjectDataStore().closePopUp(needClearData: true);
          });
          emit(state.copyWith(isLoading: false));
        } else {
          EasyLoading.dismiss();
          emit(state.copyWith(errorMsg:finalData.msg,isLoading: false));
        }
      } catch (e) {
        EasyLoading.dismiss();
        emit(state.copyWith(errorMsg: "error: $e",isLoading: false));
      }
    });


    on<FetchGeneralSetupData>((event,emit)async {
      emit(state.copyWith(isLoading: true));
      EasyLoading.show();
      try{
      final langDataMap = await _projectSetupRepo?.fetchPrefLang();
      final langDataModel = ProjectPrfLangDataModel.fromMap(langDataMap ?? {});

      List<String> projectPrfLangList = [];

      if (langDataModel.status?.toLowerCase() == "success" &&
          !checkEmpty(langDataModel.data)) {
        projectPrfLangList =
            langDataModel.data?.map((lang) => lang.lang ?? "").toList() ?? [];
      }
      final data=await _projectRepo?.fetchGeneralSetupData(event.projectId!);
      EasyLoading.dismiss();
      
      emit(state.copyWith(isLoading: false));
      emit(state.copyWith(generalSetupData: data,langList: projectPrfLangList));
      }
      catch(e) {
      EasyLoading.dismiss();
      emit(GeneralSetupError(e.toString()));
      }
    });  
    
    on<GetSpecificProject>((event, emit)async{
      emit(GeneralSetupLoading());
      GetProjectResponse? data = await _projectRepo?.getWorkspaceProjects(event.workSpaceId);
      if (data?.status == "success") {
         String? userId = await HiveDBService().hiveGetString("userId");
          getOnBoarding(userId, globalContext,isLoginUser: true);
          final items = data?.data?.project;
          final trashItems = data?.data?.trsproject;
          // BlocProvider.of<WorkspaceBloc>(globalContext).add(FetchWorkspaceEvent(needFetchProject: false));
          emit(FetchProjectsListData(items, trashItems));
        }
        else{
          emit(GeneralSetupError('Unknown error occured'));
        }

    });
  
  }
}