import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/auth/bloc/auth_bloc.dart';
import 'package:kuick_diagram/home/auth/bloc/auth_event.dart';
import 'package:kuick_diagram/home/auth/login.dart';
import 'package:kuick_diagram/home/auth/ui/auth_common.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/home/theme/bloc/state.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_checkBox.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_row.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';


class LoginDialogWidget extends StatefulWidget {
  final Color? backgroundColor;
  final Color? borderColor;
  final bool? isLogin;

  const LoginDialogWidget({super.key, this.backgroundColor, this.borderColor, this.isLogin});

  @override
  State<LoginDialogWidget> createState() => _LoginDialogWidgetState();
}

class _LoginDialogWidgetState extends State<LoginDialogWidget> {
  final TextEditingController _emailTextController = TextEditingController();
  final TextEditingController _passwordTextController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  ValueNotifier<bool> isChecked = ValueNotifier(false);
  String? email;
  String? password;

  @override
  void initState() {
    super.initState();
    if (widget.isLogin ?? false) {
      remDataset();
    }
    if (!checkEmpty(authEmailId.value)) {
      _emailTextController.text = authEmailId.value;
    }
  }

  void remDataset() {
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      email = await HiveDBService().hiveRemGetString(HiveConstants.remEmail);
      password = await HiveDBService().hiveRemGetString(HiveConstants.remPassword);
      _emailTextController.text = email ?? "";
      _passwordTextController.text = password ?? "";
      if (!checkEmpty(email) && !checkEmpty(password)) {
        isChecked.value = true;
      } else {
        isChecked.value = false;
      }
      if (!checkEmpty(authEmailId.value)) {
        _emailTextController.text = authEmailId.value;
      }
    });
  }

  @override
  dispose() {
    _emailTextController.dispose();
    _passwordTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var loginBloc = BlocProvider.of<LoginBloc>(context);
    // var registrationBloc = BlocProvider.of<RegistrationBloc>(context);
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        return Container(
          decoration: getLoginDialogDecoration(context),
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 30, bottom: 30, left: 50, right: 50),
            child: Form(
              key: _formKey,
              child: RColumn(
                alignment: Alignment.center,
                children: [
                  state.themeData == AppThemes.darkTheme
                      ? RSVGIcon(
                          imageName: "kuick_logo",
                          imagePath: "svg",
                          height: 80,
                          width: 156,
                          removeImageColor: true,
                        )
                      : RSVGIcon(
                          imageName: "kuick_logo_light",
                          imagePath: "svg",
                          height: 80,
                          width: 156,
                          removeImageColor: true,
                        ),
                  const SizedBox(
                    height: 30,
                  ),
                  RColumn(
                    alignment: Alignment.centerLeft,
                    children: [
                      RText(
                        height: 32,
                        alignment: Alignment.centerLeft,
                        text: widget.isLogin! ? "Log In To Your Account" : "Sign Up",
                        color: AppThemes.color9,
                        style: TextStyleTypography.typoNormalStyle24.copyWith(height: 0.06, fontWeight: FontWeight.w600),
                      ),
                      RText(
                        height: 24,
                        text: widget.isLogin! ? "Welcome back! Please enter your details." : "Please create your account.",
                        color: AppThemes.color8,
                        style: TextStyleTypography.typoNormalStyle16.copyWith(fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 26,
                  ),
                  HoverBuilder(builder: (isHover) {
                    return authTextField(
                      context: context,
                      labelText: "Email*",
                      borderColor: isHover ? AppThemes.blueHoverColor : AppThemes.color5,
                      fillColor: AppThemes.color3,
                      controller: _emailTextController,
                      hintTextString: 'Enter your email',
                      // inputType: InputType.Email,
                      isValidationRequired: true,
                      defaultValidator: true,
                      validator: (value) {
                        // Regex for standard email validation (with escaping)
                        final RegExp validEmail = RegExp(
                          r'''^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@([a-zA-Z0-9-]+\.)+[a-zA-Z]{2,63}$''',
                          caseSensitive: false,
                        );

                        // Allow null or empty input
                        if (value == null || value.trim().isEmpty) {
                          return null; // Empty is allowed
                        }

                        final trimmedValue = value.trim().toLowerCase();

                        // Check for valid email format
                        if (!validEmail.hasMatch(trimmedValue)) {
                          return 'Enter a valid email address (e.g., user@example.com).';
                        }

                        // Check for maximum email length (320 characters, per RFC 5321)
                        if (trimmedValue.length > 320) {
                          return 'Enter a valid email address (e.g., user@example.com).';
                        }

                        // Check for consecutive dots or dashes
                        if (trimmedValue.contains('..') || trimmedValue.contains('--')) {
                          return 'Enter a valid email address (e.g., user@example.com).';
                        }

                        return null; // Valid
                      },
                      errorMessage: "Please enter valid email address",
                      onValued: (val) {},
                    );
                  }),
                  const SizedBox(
                    height: 12,
                  ),
                  HoverBuilder(builder: (isHover) {
                    return Visibility(
                      visible: widget.isLogin ?? true,
                      child: authTextField(
                        fillColor: AppThemes.color3,
                        context: context,
                        labelText: widget.isLogin! ? "Password*" : "Create Password*",
                        controller: _passwordTextController,
                        borderColor: isHover ? AppThemes.blueHoverColor : AppThemes.color5,
                        visibilityOnOffSwitch: true,
                        hintTextString: 'Enter your password',
                        isValidationRequired: true,
                        errorMessage: "Please enter your password",
                        minLength: 6,
                        maxLength: 20,
                        defaultValidator: true,
                        // validator: (value) {
                        //   // Regex for password: at least 8 chars, with uppercase, lowercase, number, and symbol
                        //   final RegExp passwordRegex = RegExp(
                        //     r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#$%^&*(),.?":{}|<>])[A-Za-z\d!@#$%^&*(),.?":{}|<>]{8,}$',
                        //     caseSensitive: true,
                        //   );

                        //   // Check for null or empty input
                        //   if (value == null || value.isEmpty) {
                        //     return 'Please fill in this field';
                        //   }

                        //   // Check password strength using regex
                        //   if (!passwordRegex.hasMatch(value)) {
                        //     return 'Password must have 8+ chars, incl. uppercase, lowercase, number, and symbol.';
                        //   }

                        //   return null; // Valid
                        // },
                        inputType: InputType.Password,
                        onValued: (val) {},
                      ),
                    );
                  }),
                  const SizedBox(
                    height: 1,
                  ),
                  Visibility(
                    visible: widget.isLogin ?? false,
                    child: RRow(
                      alignment: Alignment.centerLeft,
                      children: [
                        ValueListenableBuilder(
                          valueListenable: isChecked,
                          builder: (context, value, child) {
                            return HoverBuilder(builder: (isHover) {
                              return RCheckBox(
                                label: "Remember Me",
                                labelStyle: AppThemes.frontStyle14().copyWith(color: AppThemes.color8),
                                value: isChecked.value,
                                onChanged: (value) {
                                  isChecked.value = value;
                                },
                                width: 16,
                                height: 16,
                                border: true,
                                unSelectionBorderColor: AppThemes.color8,
                                selectionColor: AppThemes.fixColor3,
                                unSelectionColor: isHover ? AppThemes.color4 : Colors.transparent,
                                selectionTickColor: AppThemes.fixColor1,
                              );
                            });
                          },
                        ),
                        const Spacer(),
                        InkWell(
                          onTap: () async {
                            authEmailId.value = _emailTextController.text;
                            await HiveDBService().hiveRemSetString(HiveConstants.tempEmail, widget.isLogin! ? _emailTextController.text : "");
                            CustomNavigationHelper.router.go(CustomNavigationHelper.forgotPasswordPath, extra: {'emailId': await HiveDBService().hiveRemGetString(HiveConstants.tempEmail)});
                          },
                          child: HoverBuilder(builder: (isHover) {
                            return Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: isHover ? AppThemes.blueHoverColor : Colors.transparent,
                                  ),
                                ),
                              ),
                              child: RText(
                                height: 20,
                                text: "Forgot Password",
                                color: isHover ? AppThemes.blueHoverColor : AppThemes.infoShade2,
                                style: AppThemes.frontStyle14(),
                              ),
                            );
                          }),
                        )
                      ],
                    ),
                  ),
                  Visibility(visible: widget.isLogin ?? false, child: const SizedBox(height: 30)),
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: InkWell(
                      onTap: (widget.isLogin ?? false)
                          ? () async {
                              _onLogin(loginBloc);
                            }
                          : () {
                              _onSignup(context);
                            },
                      child: HoverBuilder(builder: (isHover) {
                        return RContainer(
                          height: 44,
                          width: double.infinity,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isHover ? AppThemes.blueHoverColor : AppThemes.fixColor3,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: RText(
                            text: widget.isLogin! ? 'Sign In' : 'Continue',
                            textAlign: TextAlign.center,
                            color: AppThemes.fixColor1,
                            style: AppThemes.frontStyle14(),
                          ),
                        );
                      }),
                    ),
                  ),
                  RText(
                    marginTop: 30,
                    marginBottom: 30,
                    height: 20,
                    text: widget.isLogin! ? 'Or Login with' : 'Or Sign up with',
                    color: AppThemes.color8,
                    style: AppThemes.frontStyle14(),
                  ),
                  Row(
                    children: [
                      Expanded(child: commonContainer(imageName: "facebook_logo")),
                      const SizedBox(
                        width: 9,
                      ),
                      Expanded(child: commonContainer(imageName: "google_icon")),
                      const SizedBox(
                        width: 9,
                      ),
                      Expanded(
                        child: commonContainer(
                          imageName: "apple_logo",
                          isColorRequired: true,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: InkWell(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      onTap: () {
                        authEmailId.value = _emailTextController.text;
                        if (widget.isLogin!) {
                          CustomNavigationHelper.router.go(CustomNavigationHelper.signupPath, extra: false);
                        } else {
                          CustomNavigationHelper.router.go(CustomNavigationHelper.loginPath, extra: true);
                        }
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RText(
                            text: widget.isLogin! ? 'Don’t have an account?' : 'Already have an account?',
                            color: AppThemes.color8,
                            style: AppThemes.frontStyle14(),
                          ),
                          const SizedBox(width: 4),
                          HoverBuilder(builder: (isHover) {
                            return Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: isHover ? AppThemes.blueHoverColor : Colors.transparent,
                                  ),
                                ),
                              ),
                              child: RText(
                                height: 20,
                                text: widget.isLogin! ? 'Sign Up' : 'Log In',
                                color: isHover ? AppThemes.blueHoverColor : AppThemes.infoShade2,
                                style: AppThemes.frontStyle14(),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _onSignup(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      email = _emailTextController.text.trim();
      authEmailId.value = _emailTextController.text.trim();
      Map<String, dynamic> params = {
        "inputData": {"userEmail": email}
      };
      context.read<SignupBloc>().add(OnSignupEvent(params: params));
    }
  }

  void _onLogin(LoginBloc loginBloc) {
    if (_formKey.currentState!.validate()) {
      authEmailId.value = _emailTextController.text.trim();
      email = _emailTextController.text.trim();
      password = _passwordTextController.text.trim();
      if (widget.isLogin!) {
        loginBloc.add(OnLoginEvent(
          userDetails: {"email": email, "password": password, "isRemember": isChecked.value},
          params: {
            "inputData": {"userEmail": email, "userPassword": password}
          },
        ));
      }
    }
  }
}

class commonContainer extends StatelessWidget {
  final String imageName;
  final String imagePath;
  final Color color;
  final bool isColorRequired;

  const commonContainer({super.key, required this.imageName, this.imagePath = "svg", this.color = Colors.white, this.isColorRequired = false});

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(builder: (isHover) {
      return RContainer(
        paddingTop: 9,
        paddingBottom: 9,
        width: 114,
        height: 44,
        decoration: BoxDecoration(
          color: isHover ? AppThemes.color5 : AppThemes.color6,
          borderRadius: BorderRadius.circular(4),
        ),
        child: isColorRequired
            ? RSVGIcon(
                imageName: imageName,
                imagePath: imagePath,
                height: 26,
                width: 26,
                //removeImageColor: true,
                color: AppThemes.color8,
              )
            : RSVGIcon(
                imageName: imageName,
                imagePath: imagePath,
                height: 26,
                width: 26,
                removeImageColor: true,
              ),
      );
    });
  }
}
