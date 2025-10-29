import 'package:equatable/equatable.dart';
import 'package:kuick_diagram/data/model/general_setup_model.dart';
import 'package:kuick_diagram/home_screen_main/models/get_project_response.dart';
import 'package:kuick_diagram/home_screen_main/models/platform_type_data_model.dart';


class ProjectState extends Equatable {
  final bool isLoading;
  final List<Project> items;
  final List<Project> trashItems;
  final String? searchQuery;
  final String? currentProjectId;
  final String? currentWorkSpace;
  final String? errorMsg;

  final GeneralSetupData? generalSetupData;
  final List<String>? langList;

  const ProjectState({this.items = const [],
      this.trashItems = const [],
      this.isLoading = true,
      this.searchQuery,this.currentProjectId, this.currentWorkSpace, this.errorMsg, this.generalSetupData, this.langList = const []});

  /// get search list
  List<Project> get searchList {
    if (searchQuery == null || searchQuery!.isEmpty) {
      return items;
    } else {
      final searchQueryLower = searchQuery!.toLowerCase();
      return items.where((item) => item.cmsProjectName!.toLowerCase().contains(searchQueryLower) || item.cmsProjectId.toString().toLowerCase().contains(searchQueryLower)).toList();
    }
  }

  @override
  List<Object?> get props => [items, trashItems, isLoading, searchQuery,currentProjectId,currentWorkSpace,errorMsg,generalSetupData,langList];
  ProjectState copyWith({
    List<Project>? items,
    List<Project>? trashItems,
    bool? isLoading,
    String? searchQuery,
    int? lastCreatedPorjectId,
     String? currentProjectId,
    String? currentWorkSpace,
    String? errorMsg,
    GeneralSetupData? generalSetupData,
    List<String>? langList

  }) {
    return ProjectState(
      items: items ?? this.items,
      trashItems: trashItems ?? this.trashItems,
      isLoading: isLoading ?? this.isLoading,
      searchQuery: searchQuery ?? this.searchQuery,
      currentProjectId: currentProjectId ?? this.currentProjectId,
      currentWorkSpace: currentWorkSpace ?? this.currentWorkSpace,
      errorMsg: errorMsg ?? this.errorMsg,
      generalSetupData: generalSetupData ?? this.generalSetupData,
      langList: langList ?? this.langList
    );
  }
}
class GeneralSetupLoading extends ProjectState{}
class GeneralSetupError extends ProjectState{
  final String message;
  const GeneralSetupError(this.message);
  @override
  List<Object?> get props => [message];
}
class GeneralSetupLoaded extends ProjectState{
  final GeneralSetupData? generalSetupData;
  final List<String> langList;
  final List<String> projectType;
  final List<PlatformTypeData>? platformData;
  const GeneralSetupLoaded(this.generalSetupData, this.langList, this.projectType, this.platformData);
  @override
  List<Object?> get props => [generalSetupData, langList, projectType, platformData];
}


class FetchProjectsListData extends ProjectState{
  final List<Project>? projects; 
  final List<Project>? trashProjects;

 const FetchProjectsListData(this.projects, this.trashProjects);
 @override
 List<Object?> get props =>[projects, trashProjects];
}
