part of 'updated_work_space_bloc.dart';

sealed class UpdatedWorkSpaceState extends Equatable {
  const UpdatedWorkSpaceState();

  @override
  List<Object> get props => [];
}

final class UpdatedWorkSpaceInitial extends UpdatedWorkSpaceState {}

class UpdatedWorkSpaceLoadingState extends UpdatedWorkSpaceState {}

class UpdatedWorkSpaceLoadedState extends UpdatedWorkSpaceState {
  final NewWorkSpaceModel newWorkSpaceData;

  const UpdatedWorkSpaceLoadedState(this.newWorkSpaceData);
  @override
  List<Object> get props => [newWorkSpaceData];
}

class UpdatedWorkSpaceErrorState extends UpdatedWorkSpaceState {
  final String errorMessage;

  const UpdatedWorkSpaceErrorState({required this.errorMessage});
  @override
  List<Object> get props => [errorMessage];
}


class UpdatedWorkSpaceSuccessState extends UpdatedWorkSpaceState{}
