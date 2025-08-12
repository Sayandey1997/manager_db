part of 'dashboard_operations_bloc.dart';

sealed class DashboardOperationsEvent extends Equatable {
  const DashboardOperationsEvent();

  @override
  List<Object> get props => [];
}

class GetForAllProjectEvent extends DashboardOperationsEvent {
  final int workspaceId;

 const GetForAllProjectEvent(this.workspaceId);
 @override
  List<Object> get props => [workspaceId];
}

class SearchForAllProjectEvent extends DashboardOperationsEvent {
  final String searchVariable;

 const SearchForAllProjectEvent(this.searchVariable);
 @override
  List<Object> get props => [searchVariable];
}

class GetForTrashProjectEvent extends DashboardOperationsEvent {
  final int workspaceId;

 const GetForTrashProjectEvent(this.workspaceId);
 @override
  List<Object> get props => [workspaceId];
}

class RestoreProjectEvent extends DashboardOperationsEvent {
  final int itemId;
  final int index;
  final int workSpaceId;

 const RestoreProjectEvent(this.itemId, this.index, this.workSpaceId);
 @override
  List<Object> get props => [itemId,index, workSpaceId];
}

class DeleteFromAllProjectEvent extends DashboardOperationsEvent {
   final int itemId;
  final int index;
  final String type;
  final int workSpaceId;

 const DeleteFromAllProjectEvent(this.itemId, this.index, this.type, this.workSpaceId);
 @override
  List<Object> get props => [itemId, index, type, workSpaceId];
}

class DeleteFromTrashProjectEvent extends DashboardOperationsEvent {
  final int itemId;
  final int index;
  final String type;
  final String workSpaceId;

  const DeleteFromTrashProjectEvent(this.itemId, this.index, this.type, this.workSpaceId);
  @override
  List<Object> get props => [itemId, index, type, workSpaceId];
}
