/// SignUP event
sealed class SignupEvent {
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
sealed class VerifyOTPEvent {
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
sealed class ChangePasswordEvent {
  ChangePasswordEvent();
}

class OnChangePasswordEvent extends ChangePasswordEvent {
  final Map<String, dynamic> params;
  final bool isSignup;

  OnChangePasswordEvent({
    required this.params,
    required this.isSignup,
  });
}

/// login event
sealed class LoginEvent {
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
sealed class ForgetPasswordEvent {
  ForgetPasswordEvent();
}

class OnForgetPasswordEvent extends ForgetPasswordEvent {
  final String email;
  OnForgetPasswordEvent({
    required this.email,
  });
}

/// update user details

sealed class UpdateUserDetailsEvent {UpdateUserDetailsEvent();}

class OnUpdateUserDetailsEvent extends UpdateUserDetailsEvent {
  final Map<String, dynamic> params;

  OnUpdateUserDetailsEvent({
    required this.params,
  });
}



/// onboarding event
sealed class OnboardingEvent {
  OnboardingEvent();
}

class GetOnboardingEvent extends OnboardingEvent {
  final Map<String, dynamic> params;
  final bool isLoginUser;

  GetOnboardingEvent({
    required this.params,
     required this.isLoginUser,
  });
}



