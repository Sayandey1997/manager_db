import 'package:flutter/material.dart';
import 'package:sql_manager/Common/helper/navigation_helper.dart';
import 'package:sql_manager/auth/ui/auth_common.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_column.dart';
import 'package:sql_manager/r_widget/r_common_dialog.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_text.dart';


class ForgetPasswordDialogWidget extends StatefulWidget {
  Color? backgroundColor;
  Color? borderColor;
  double? dialogWidth;
  double? dialogHeight;
  String? email;
  final Function(String)? onSendCodeClick;
  final Function()? onBackClick;
  ForgetPasswordDialogWidget({
    this.backgroundColor,
    this.borderColor,
    this.dialogWidth,
    this.dialogHeight,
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
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            decoration: getLoginDialogDecoration(context),
            padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 50),
            child: RColumn(
              alignment: Alignment.centerLeft,
              children: [
                // MouseRegion(
                //   cursor: SystemMouseCursors.click,
                //   child: InkWell(
                //     onTap: () {
                //       CustomNavigationHelper.router.go(CustomNavigationHelper.loginPath);
                //     },
                //     child: const RSVGIcon(
                //       imageName: "arrow_left_circle",
                //       imagePath: "svg",
                //       color: ColorConstants.black35,
                //     ),
                //   ),
                // ),
                // const SizedBox(height: 20),
                RColumn(
                  alignment: Alignment.centerLeft,
                  children: [
                    RText(
                      height: 32,
                      alignment: Alignment.centerLeft,
                      text: "Forgot Password?",
                      color: AppThemes.getIconColor(),//Theme.of(context).colorScheme.onPrimary,
                      style: TextStyleTypography.typoNormalStyle24.copyWith(height: 0.06,fontWeight: FontWeight.w600),
                    ),
                    RText(
                      text: "Please enter your email address to receive a verification code",
                      color: ColorConstants.black35,//Theme.of(context).colorScheme.onPrimary,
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
                      RInputText(
                        labelText: "Email*",
                        cornerRadius: 4,
                        controller: _emailTextController,
                        height:100,
                        width: 360,
                        textColor: Theme.of(context).colorScheme.onPrimary,
                        paddingTop: 4,
                        paddingBottom: 4,
                        labelTextSize: 14,
                        customize: 1,
                        color: AppThemes.getIconColor(),//Theme.of(context).colorScheme.onPrimary,
                        borderColor: AppThemes.getTabTextColor(),//Theme.of(context).dividerColor,
                        borderWidth: 1,
                        contentPadding: const EdgeInsets.only(left: 12, right: 12),
                        enabled: true,
                        cursorColor: Theme.of(context).colorScheme.onPrimary,
                        bgColor: ColorConstants.transparent,
                        fillColor: Theme.of(context).colorScheme.onSecondaryContainer,//AppThemes.getCardColor(),
                        textFieldDecorationFilled: true,
                        focusColor: Theme.of(context).colorScheme.onPrimary,
                        hintTextColor: AppThemes.getTabTextColor(),//Theme.of(context).hintColor,
                        hintTextString: 'Enter your email',
                        fontSize: 14,
                        borderType: BorderType.Default,
                        fontWeight: FontWeight.w400,
                        inputType: InputType.Email,
                        isValidationRequired: true,
                        errorMessage: "Please enter valid email address",
                        onValued: (val) {},
                      ),
                      const SizedBox(height: 12,),
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: InkWell(
                          onTap: () {
                            if(_formKey.currentState!.validate()){
                              widget.onSendCodeClick!(_emailTextController.text);
                            }
                          },
                          child: Row(
                            children: [
                              CommonButton(
                                height: 44,
                                width: 175,
                                color: Theme.of(context).colorScheme.onSecondaryContainer,
                                textColor: AppThemes.getIconColor(),
                                text: 'Back',
                                onTap: () {
                                  CustomNavigationHelper.router.go(CustomNavigationHelper.loginPath);
                                },
                              ),
                              const SizedBox( width: 10,),
                              CommonButton(
                                height: 44,
                                width: 175,
                                text: 'Send Code',
                                color: ColorConstants.information0,
                                textColor: ColorConstants.white,
                              )
                            ],
                          ),
                          // child: RContainer(
                          //   height: 44,
                          //   width: double.infinity,
                          //   alignment: Alignment.center,
                          //   decoration: BoxDecoration(
                          //     color: ColorConstants.information0,
                          //     borderRadius: BorderRadius.circular(4),
                          //   ),
                          //   child: RText(
                          //     text: 'Send Code',
                          //     textAlign: TextAlign.center,
                          //     color: ColorConstants.white,
                          //     style: AppThemes.frontStyle14(),
                          //   ),
                          // ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
