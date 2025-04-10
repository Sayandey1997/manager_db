import 'package:equatable/equatable.dart';

abstract class WorkSpaceEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class OnWorkSpaceEvent extends WorkSpaceEvent {
  final Map<String, dynamic> params;
  final Map<String, dynamic>? userDetails;
  OnWorkSpaceEvent({
    required this.params,
    this.userDetails,
  });
  @override
  List<Object?> get props => [params,userDetails];
}
class WorkspaceUpdatesEvent extends WorkSpaceEvent {
  final int index;

  WorkspaceUpdatesEvent({required this.index});
  @override
  List<Object> get props => [index];
}