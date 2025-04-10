/// SignUP event
abstract class SignupEvent {
  SignupEvent();
}
class OnSignupEvent extends SignupEvent {
  final Map<String, dynamic> params;
  final Map<String, dynamic>? userDetails;

  OnSignupEvent({
    required this.params,
    this.userDetails,
  });
}
/// verify otp
abstract class VerifyOTPEvent {
  VerifyOTPEvent();
}

class OnVerifyOTPRequestEvent extends VerifyOTPEvent {
  final Map<String, dynamic> params;

  OnVerifyOTPRequestEvent({
    required this.params,
  });
}

/// change password event
abstract class ChangePasswordEvent {
  ChangePasswordEvent();
}

class OnChangePasswordEvent extends ChangePasswordEvent {
  final Map<String, dynamic> params;

  OnChangePasswordEvent({
    required this.params,
  });
}

/// login event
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






/// registration event
abstract class RegistrationEvent {
  RegistrationEvent();
}

class OnRegistrationInitialEvent extends RegistrationEvent {}

class OnRegistrationEvent extends RegistrationEvent {
  final Map<String, dynamic> params;
  final Map<String, dynamic>? userDetails;

  OnRegistrationEvent({
    required this.params,
     this.userDetails,
  });
}

/// forget password event
abstract class ForgetPasswordEvent {
  ForgetPasswordEvent();
}

class OnForgetPasswordInitialEvent extends ForgetPasswordEvent {}

class OnForgetPasswordEvent extends ForgetPasswordEvent {
  final Map<String, dynamic> params;

  OnForgetPasswordEvent({
    required this.params,
  });
}

/// request otp event
abstract class RequestOTPEvent {
  RequestOTPEvent();
}

class OnRequestOTPEventInitialEvent extends RequestOTPEvent {}

class OnRequestOTPEvent extends RequestOTPEvent {
  final Map<String, dynamic> params;

  OnRequestOTPEvent({
    required this.params,
  });
}

