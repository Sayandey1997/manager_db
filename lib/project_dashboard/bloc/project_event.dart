import 'package:equatable/equatable.dart';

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