abstract class LoginEvent {
  LoginEvent();
}

class OnLoginInitialEvent extends LoginEvent {}

class OnLoginEvent extends LoginEvent {
  final Map<String, dynamic> params;
  final Map<String, dynamic>? userDetails;

  OnLoginEvent({
    required this.params,
    this.userDetails,
  });
}