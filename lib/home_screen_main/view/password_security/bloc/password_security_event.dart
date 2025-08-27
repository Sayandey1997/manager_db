abstract class PasswordSecurityEvent {}

class UpdatePasswordEvent extends PasswordSecurityEvent{
  final String currentPassword;
  final String newPassword;
  final String confirmPassword;

  UpdatePasswordEvent({
    required this.currentPassword,
    required this.newPassword,
    required this.confirmPassword
});
}