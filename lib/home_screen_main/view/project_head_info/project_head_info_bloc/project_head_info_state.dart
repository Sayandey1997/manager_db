import 'package:equatable/equatable.dart';
import 'package:website_builder/features/select_template/models/platform_type_data_model.dart';

class ProjectSetupState extends Equatable {
  final String currentProjectSetupName;
  final bool isLoading;
  final List<String>? projectSetupType;
  final List<PlatformTypeData>? projectPlatformType;
  final List<String>? projectPrefLang;
  const ProjectSetupState({
    this.projectSetupType,
    this.projectPlatformType,
    this.projectPrefLang,
    this.currentProjectSetupName = 'D D',
    this.isLoading = false,
  });
  ProjectSetupState copyWith({
    String? currentProjectSetupName,
    bool? isLoading,
    List<String>? projectSetupType,
    List<PlatformTypeData>? projectPlatformType,
    List<String>? projectPrefLang,
  }) {
    return ProjectSetupState(
        currentProjectSetupName:
            currentProjectSetupName ?? this.currentProjectSetupName,
        isLoading: isLoading ?? this.isLoading,
        projectSetupType: projectSetupType ?? this.projectSetupType,
        projectPlatformType: projectPlatformType ?? this.projectPlatformType,
        projectPrefLang: projectPrefLang ?? this.projectPrefLang);
  }

  @override
  List<Object?> get props => [
        currentProjectSetupName,
        isLoading,
        projectSetupType,
        projectPlatformType,
        projectPrefLang
      ];
}

class ProjectSetupErrorState extends ProjectSetupState {
  final String error;

  ProjectSetupErrorState(this.error);
}
