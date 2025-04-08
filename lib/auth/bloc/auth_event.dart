import 'package:equatable/equatable.dart';

abstract class LoginEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class OnLoginEvent extends LoginEvent {
  final Map<String, dynamic> params;
  final Map<String, dynamic>? userDetails;
  OnLoginEvent({
    required this.params,
    this.userDetails,
  });
  @override
  List<Object?> get props => [params,userDetails];
}
class WorkspaceUpdatesEvent extends LoginEvent {
  final int index;

  WorkspaceUpdatesEvent({required this.index});
  @override
  List<Object> get props => [index];
}