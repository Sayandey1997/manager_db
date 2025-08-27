import 'package:equatable/equatable.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/model/connection_model.dart';

class ProjectEvent extends Equatable {

  @override
  List<Object?> get props => [];
}
class ConnectionEvent extends ProjectEvent {
  final Map<String, dynamic> params;
  ConnectionEvent({required this.params});

  @override
  List<Object?> get props => [params];
}
class GetConnectionEvent extends ProjectEvent {
  final Map<String, dynamic> params;
  GetConnectionEvent({required this.params});

  @override
  List<Object?> get props => [params];
}
class SaveConnectionEvent extends ProjectEvent {
  final List<ConnectionData> connectionList;
  SaveConnectionEvent({required this.connectionList});

  @override
  List<Object?> get props => [connectionList];
}
class DeleteConnectionEvent extends ProjectEvent {
  final String connectionId;

  DeleteConnectionEvent({required this.connectionId});

  @override
  List<Object?> get props => [connectionId];
}
class EditConnectionEvent extends ProjectEvent {
  final String connectionId;
  final ConnectionData updatedParams;

  EditConnectionEvent({
    required this.connectionId,
    required this.updatedParams,
  });

  @override
  List<Object?> get props => [connectionId, updatedParams];
}
class TestingConnectionEvent extends ProjectEvent {
  final Map<String, dynamic> connectionParams;
  TestingConnectionEvent({required this.connectionParams});

  @override
  List<Object?> get props => [connectionParams];
}
