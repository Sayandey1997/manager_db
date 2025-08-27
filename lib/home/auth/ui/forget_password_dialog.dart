import 'package:flutter/material.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/auth/login.dart';
import 'package:kuick_diagram/home/auth/ui/auth_common.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import 'package:kuick_diagram/r_widget/r_common_dialog.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';


class ForgetPasswordDialogWidget extends StatefulWidget {
  String? email;
  final Function(String)? onSendCodeClick;
  final Function()? onBackClick;
  ForgetPasswordDialogWidget({
    this.onSendCodeClick,
    this.onBackClick,
    this.email,
    super.key,
  });

  @override
  State<ForgetPasswordDialogWidget> createState() => _ForgetPasswordDialogWidgetState();
}

class _ForgetPasswordDialogWidgetState extends State<ForgetPasswordDialogWidget> {
  final TextEditingController _emailTextController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool isEmailErrorShow = false;

  @override
  Widget build(BuildContext context) {
    if (widget.email != "") {
      _emailTextController.text = widget.email ?? "";
    }
    return Container(
      decoration: getLoginDialogDecoration(context),
      padding: const EdgeInsets.only(top: 50, left: 50, right: 50),
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 50),
        child: RColumn(
          alignment: Alignment.centerLeft,
          children: [
            RColumn(
              alignment: Alignment.centerLeft,
              children: [
                RText(
                  height: 32,
                  alignment: Alignment.centerLeft,
                  text: "Forgot Password?",
                  color: AppThemes.color9,
                  style: TextStyleTypography.typoNormalStyle24.copyWith(height: 0.06, fontWeight: FontWeight.w600),
                ),
                RText(
                  text: "Please enter your email address to receive a verification code",
                  color: AppThemes.color8,
                  style: TextStyleTypography.typoNormalStyle16.copyWith(fontWeight: FontWeight.w400),
                ),
              ],
            ),
            const SizedBox(
              height: 26,
            ),
            Form(
              key: _formKey,
              child: RColumn(
                alignment: Alignment.centerLeft,
                children: [
                  HoverBuilder(builder: (isHover) {
                    print("ishover::$isHover");
                    return authTextField(
                      fillColor: AppThemes.color3,
                      context: context,
                      labelText: "Email*",
                      controller: _emailTextController,
                      hintTextString: 'Enter your email',
                      borderColor: isHover ? AppThemes.blueHoverColor : AppThemes.color5,
                      inputType: InputType.Email,
                      isValidationRequired: true,
                      errorMessage: "Please enter valid email address",
                      onValued: (val) {},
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
                    );
                  }),
                  const SizedBox(
                    height: 12,
                  ),
                  Row(
                    children: [
                      HoverBuilder(builder: (isHover) {
                        return CommonButton(
                          height: 44,
                          width: 175,
                          buttonType: ButtonType.outline,
                          borderColor: isHover ? AppThemes.color9 : AppThemes.color8,
                          color: Colors.transparent,
                          textColor: isHover ? AppThemes.color9 : AppThemes.color8,
                          text: 'Back',
                          onTap: () {
                            authEmailId.value = _emailTextController.text;
                            CustomNavigationHelper.router.go(CustomNavigationHelper.loginPath);
                          },
                        );
                      }),
                      const SizedBox(
                        width: 10,
                      ),
                      HoverBuilder(builder: (isHover) {
                        return CommonButton(
                          height: 44,
                          width: 175,
                          text: 'Send Code',
                          color: isHover ? AppThemes.blueHoverColor : AppThemes.appColor,
                          textColor: AppThemes.color9,
                          onTap: () {
                            if (_formKey.currentState!.validate()) {
                              widget.onSendCodeClick!(_emailTextController.text);
                            }
                          },
                        );
                      })
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
