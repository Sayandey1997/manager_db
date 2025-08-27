part of 'gen_setup_page_bloc.dart';

sealed class GenSetupPageState extends Equatable {
  const GenSetupPageState();

  @override
  List<Object?> get props => [];
}

final class GenSetupPageInitial extends GenSetupPageState {}

final class GeneSetupLoading extends GenSetupPageState {}

final class GenSetupPageLoaded extends GenSetupPageState {
  final GeneralSetupData? generalSetupData;
  final List<String> prefLang;
  final List<String> projectType;
  final List<PlatformTypeData>? platformData;

  const GenSetupPageLoaded(this.generalSetupData, this.prefLang, this.projectType, this.platformData);
  @override
  List<Object?> get props => [generalSetupData, prefLang, projectType, platformData];
}


final class GeneralSetupError extends GenSetupPageState {
  final String errorMessage;

  const GeneralSetupError(this.errorMessage);
  @override
  List<Object?> get props => [errorMessage];
}
