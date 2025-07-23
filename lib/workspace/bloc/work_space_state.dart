import 'package:equatable/equatable.dart';
import 'package:kuick_diagram/workspace/model/work_space_model.dart';




class WorkSpaceState extends Equatable {
  const WorkSpaceState({
    this.workSpaceModel,
    this.workSpaceItems
  });

  final WorkSpaceModel? workSpaceModel;
  final List<Workspace>? workSpaceItems;

  WorkSpaceState copyWith(
      {
        WorkSpaceModel? workSpaceModel,
        List<Workspace>? workSpaceItems

      }
      ) =>
      WorkSpaceState(
          workSpaceModel: workSpaceModel ?? this.workSpaceModel,
          workSpaceItems: workSpaceItems ?? this.workSpaceItems
      );

  @override
  List<Object?> get props => [
    workSpaceModel,
    workSpaceItems
  ];
}
