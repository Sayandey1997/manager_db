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
  final bool? isSignup;

  OnVerifyOTPRequestEvent({
    required this.params,
    required this.isSignup,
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
class OnLoginEvent extends LoginEvent {
  final Map<String, dynamic> params;
  final Map<String, dynamic>? userDetails;

  OnLoginEvent({
    required this.params,
    this.userDetails,
  });
}
/// forget password event
abstract class ForgetPasswordEvent {
  ForgetPasswordEvent();
}

class OnForgetPasswordEvent extends ForgetPasswordEvent {
  final Map<String, dynamic> params;

  OnForgetPasswordEvent({
    required this.params,
  });
}

/// onboarding event
abstract class OnboardingEvent {
  OnboardingEvent();
}

class GetOnboardingEvent extends OnboardingEvent {
  final Map<String, dynamic> params;

  GetOnboardingEvent({
    required this.params,
  });
}



