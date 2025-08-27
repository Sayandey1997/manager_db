import 'package:equatable/equatable.dart';

abstract class ProjectSetupEvent extends Equatable {
  @override
  List<Object?> get props => [];
}
class FetchProjectSetupType extends ProjectSetupEvent {}
class FetchPlatformType extends ProjectSetupEvent {}
class FetchPrfLang extends ProjectSetupEvent {}

class AddSetupProjects extends ProjectSetupEvent {
 final bool? isWelcomePopup;
 final String? projectId;
 final String? projectSetupType;
 final String? projectSettingId;
 final String? projectType;
 final List<String>? projectPlatform;
 final List<String>? projectLang;
 final String? projectFavicon;
 final String? projectLogo;
   AddSetupProjects({this.projectId, this.projectSetupType, this.projectSettingId, this.projectType, this.projectPlatform, this.projectLang,this.isWelcomePopup,this.projectFavicon,this.projectLogo});
}