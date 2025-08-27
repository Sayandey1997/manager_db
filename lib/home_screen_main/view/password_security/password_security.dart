import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home_screen_main/utils/Textfield_utils.dart';
import 'package:kuick_diagram/home_screen_main/utils/button_utils.dart';
import 'package:kuick_diagram/home_screen_main/utils/common_header.dart';
import 'package:kuick_diagram/home_screen_main/utils/hoveralble_member_row.dart';
import 'package:kuick_diagram/home_screen_main/utils/title_utils.dart';
import 'package:kuick_diagram/home_screen_main/view/password_security/bloc/password_security_bloc.dart';
import 'package:kuick_diagram/home_screen_main/view/password_security/bloc/password_security_event.dart';
import 'package:kuick_diagram/home_screen_main/view/password_security/bloc/password_security_state.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/dashboard_template_view.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import '../../../r_widget/r_input_text.dart';
import '../../shimmer/password_security_shimmer.dart';
import 'bloc/user_log_bloc.dart';
import 'model/user_log_model.dart';

class PasswordSecurity extends StatefulWidget {
  const PasswordSecurity({super.key, this.onNewProjectTap});
  final void Function()? onNewProjectTap;

  @override
  State<PasswordSecurity> createState() => _PasswordSecurityState();
}

class _PasswordSecurityState extends State<PasswordSecurity> {
  TextEditingController currentPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  initState() {
    super.initState();
    context.read<UserLogBloc>().add(FetchUserLogEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PasswordSecurityBloc, PasswordSecurityState>(
      listener: (context, state) {
        if (state is PasswordSecuritySuccess) {
          currentPasswordController.clear();
          newPasswordController.clear();
          confirmPasswordController.clear();
        }
      },
      child: BlocBuilder<PasswordSecurityBloc, PasswordSecurityState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.transparent,
            body: SingleChildScrollView(
              child: RColumn(
                width: double.infinity,
                bgColor: AppThemes.color2,
                paddingBottom: 30.0,
                paddingTop: 30,
                paddingLeft: (MediaQuery.sizeOf(context).width) / (50),
                paddingRight: (MediaQuery.sizeOf(context).width) / (50),
                alignment: Alignment.centerLeft,
                children: [
                  CommonHeaderForAll(
                    showButton: true,
                    title: 'Password & Security',
                    subTitle: "Update your photo and personal details here.",
                    buttonTitle: "New Project",
                    onNewProjectTap: widget.onNewProjectTap,
                  ),
                  Form(
                    key: _formKey,
                    child: RColumn(
                      marginTop: 30,
                      children: [
                        CommonTemplateTextField(
                          width: 360,
                          helperTextString: '',
                          height: 50,
                          controller: currentPasswordController,
                          labelText: "Current Password",
                          hintText: 'Enter Your Password',
                          inputType: InputType.Password,
                          isValidationRequired: true,
                          onEditingComplete: () {},
                          visibilityOnOffSwitch: true,
                          minLength: 6,
                          onValued: (val) {},
                          validator: validateCurrentPassword,
                        ),
                        CommonTemplateTextField(
                          helperTextString: '',
                          height: 50,
                          width: 360,
                          controller: newPasswordController,
                          labelText: "New Password",
                          hintText: 'Enter Your Password',
                          inputType: InputType.Password,
                          isValidationRequired: true,
                          onEditingComplete: () {},
                          visibilityOnOffSwitch: true,
                          minLength: 8,
                          onValued: (val) {},
                          validator: (value) => validateNewPassword(value, currentPasswordController.text),
                        ),
                        CommonTemplateTextField(
                          helperTextString: '',
                          height: 50,
                          width: 360,
                          controller: confirmPasswordController,
                          labelText: "Confirm Password",
                          hintText: 'Enter Your Password',
                          inputType: InputType.Password,
                          isValidationRequired: true,
                          onEditingComplete: () {},
                          visibilityOnOffSwitch: true,
                          minLength: 6,
                          onValued: (val) {},
                          validator: (value) => validateConfirmPassword(value, newPasswordController.text),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 11),
                  CommonTemplateButton(
                    onPressed: () => _savePassword(context),
                    text: "Save Password",
                    buttonType: ButtonType.fillButton,
                    backgroundColor: AppThemes.appBlueColor,
                    buttonWidth: 119,
                  ),
                  const SizedBox(height: 30),
                  CommonTemplateText(
                    text: "Account Activity",
                    textType: TextType.headingTitle,
                  ),
                  const SizedBox(height: 10),
                  BlocConsumer<UserLogBloc, UserLogState>(
                    listener: (context, state) {},
                    builder: (context, state) {
                      if (state is UserLogLoading) {
                         return PasswordSecurityShimmer();
                      } else if (state is UserLogDataLoaded) {
                        return state.userLog.isNotEmpty
                            ? _buildTable(state.userLog)
                            : SizedBox(
                                width: double.infinity,
                                height: 200,
                                child: const Center(
                                  child: NoDataFounds(),
                                ),
                              );
                      } else {
                        return Center(child: NoDataFounds(),);
                      }
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTable(List<LogEntry> userLog) {
    return RColumn(
      marginTop: 10,
      children: [
        _buildTableHeader(),
        const SizedBox(height: 5),
        SingleChildScrollView(child: _buildMemberList(userLog)),
      ],
    );
  }

  Widget _buildTableHeader() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppThemes.color4, width: 1),
        borderRadius: BorderRadius.circular(4),
        color: AppThemes.color4,
      ),
      height: 45,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            _buildHeaderCell('Date', 1),
            _buildHeaderCell('Event', 1),
          ],
        ),
      ),
    );
  }

  Widget _buildMemberList(List<LogEntry> userLog) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: userLog.length,
      itemBuilder: (context, index) => _buildMemberRow(userLog[index].date, userLog[index].event),
    );
  }

  Widget _buildMemberRow(String date, String event) {
    return HoverableMemberRow(
      date: date,
      event: event,
    );
  }

  Widget _buildHeaderCell(String text, int flex) {
    return Expanded(
      flex: flex,
      child: CommonTemplateText(
        text: text,
        textType: TextType.title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          fontFamily: text == 'User Name' ? 'Inter' : null,
          color: AppThemes.color9,
        ),
      ),
    );
  }

  /*  Widget _buildMemberCell2(String text, int flex, Color? color) {
    return Expanded(
      flex: flex,
      child: CommonTemplateText(
        text: text,
        textType: TextType.subtitle,
        style: TextStyle(color: AppThemes.color8, fontWeight: FontWeight.w400),
      ),
    );
  } */

  void _savePassword(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      String currentPassword = currentPasswordController.text.trim();
      String newPassword = newPasswordController.text.trim();
      String confirmPassword = confirmPasswordController.text.trim();

      if (newPassword != confirmPassword) {
        showToastMessage(
          context,
          false,
          "New password and confirm password do not match.",
        );
        return;
      }

      if (newPassword.isEmpty || confirmPassword.isEmpty) {
        showToastMessage(
          context,
          false,
          "Please enter a password.",
          textStyle: AppThemes.frontStyle14(),
        );
        return;
      }

      if (newPassword.length < 6 || confirmPassword.length < 6) {
        showToastMessage(
          context,
          false,
          "Password must be at least 6 characters long.",
          textStyle: AppThemes.frontStyle14(),
        );
        return;
      }

      context.read<PasswordSecurityBloc>().add(
            UpdatePasswordEvent(
              currentPassword: currentPassword,
              newPassword: newPassword,
              confirmPassword: confirmPassword,
            ),
          );
    }
  }
}

String? validateCurrentPassword(String? value) {
  if (value == null || value.isEmpty) {
    return "Password must have 8+ chars, incl. uppercase, lowercase, number, and symbol.";
  }

  // At least 8 characters, one uppercase, one lowercase, one number, one symbol
  final passwordRegex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{8,}$');

  if (!passwordRegex.hasMatch(value)) {
    return "Password must have 8+ chars, incl. uppercase, lowercase, number, and symbol.";
  }

  return null; // valid
}

// Validate the new password
String? validateNewPassword(String? value, String currentPassword) {
  if (value == null || value.isEmpty) {
    return "Password must have 8+ chars, incl. uppercase, lowercase, number, and symbol.";
  }

  // At least 8 characters, one uppercase, one lowercase, one number, one symbol
  final passwordRegex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{8,}$');

  if (!passwordRegex.hasMatch(value)) {
    return "Password must have 8+ chars, incl. uppercase, lowercase, number, and symbol.";
  }

  return null; // valid
}

// Validate the confirm password
String? validateConfirmPassword(String? value, String newPassword) {
  if (value == null || value.isEmpty) {
    return "Please confirm your password.";
  }

  if (value != newPassword) {
    return "Passwords do not match. Please confirm your password.";
  }

  return null; // Valid
}
