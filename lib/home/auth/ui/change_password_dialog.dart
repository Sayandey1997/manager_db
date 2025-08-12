import 'package:flutter/material.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/auth/ui/auth_common.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import 'package:kuick_diagram/r_widget/r_common_dialog.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';


class ChangePasswordDialogWidget extends StatefulWidget {
  final bool isSignup;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? dialogWidth;
  final double? dialogHeight;
  final String? email;
  final String? buttonOneText;
  final String? buttonTwoText;
  final String secondText;
  final void Function()? onButtonOneClick;
  final void Function()? onButtonTwoClick;


  final Function(String)? onSubmitPasswordClick;

  const ChangePasswordDialogWidget({
    this.backgroundColor,
    this.borderColor,
    this.dialogWidth,
    this.dialogHeight,
    this.onSubmitPasswordClick,
    this.email,
    this.buttonOneText,
    this.buttonTwoText,
    this.onButtonOneClick,
    this.onButtonTwoClick,
    this.secondText = "Please enter the new password",
    this.isSignup = false,
    super.key,
  });

  @override
  State<ChangePasswordDialogWidget> createState() => _ChangePasswordDialogWidgetState();
}

class _ChangePasswordDialogWidgetState extends State<ChangePasswordDialogWidget> {
  final TextEditingController _createPasswordTextController = TextEditingController();
  final TextEditingController _confirmPasswordTextController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: getLoginDialogDecoration(context),
    padding: const EdgeInsets.only(top: 50,left: 50,right: 50),
    child: SingleChildScrollView(
    padding: const EdgeInsets.only(bottom: 50),
        child: RColumn(
          alignment: Alignment.centerLeft,
          children: [
            RText(
              height: 32,
              alignment: Alignment.centerLeft,
              text: "Create New Password",
              color: AppThemes.color9,
              style: TextStyleTypography.typoNormalStyle24.copyWith(height: 0.06),
            ),
            RText(
              height: 24,
              text: widget.secondText,
              color: AppThemes.color8,
              style: TextStyleTypography.typoNormalStyle16.copyWith(fontWeight: FontWeight.w400),
            ),
            const SizedBox(
              height: 26,
            ),
            Form(
              key: _formKey,
              child: RColumn(
                alignment: Alignment.centerLeft,
                children: [
                  HoverBuilder(
                    builder: (isHover) {
                      return authTextField(
                        context: context,
                        labelText:"Create Password*",
                        fillColor: AppThemes.color3,
                        borderColor: isHover? AppThemes.blueHoverColor: AppThemes.color5,
                        controller: _createPasswordTextController,
                        visibilityOnOffSwitch: true,
                        hintTextString: 'Enter your password',
                        isValidationRequired: true,
                        minLength: 6,
                        inputType: InputType.Password,
                        onValued: (val) {},
                        defaultValidator: true,
                        validator: (value){
                          if(value!=null&&value.isNotEmpty&&value.length<6){
                            return "Password must be six or more characters";
                          } else if(value==null||value.isEmpty){
                            return "Please enter your password";
                          }else if(passwordRegex.hasMatch(value)==false){
                            return "Please enter a strong password";
                          }
                          return null;
                        },
                      );
                    }
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  HoverBuilder(
                    builder: (isHover) {
                      return authTextField(
                        context: context,
                        labelText:"Confirm Password*",
                        fillColor: AppThemes.color3,
                        borderColor: AppThemes.color5,
                        isHover: isHover,
                        controller: _confirmPasswordTextController,
                        visibilityOnOffSwitch: true,
                        hintTextString: 'Confirm your password',
                        isValidationRequired: true,
                        errorMessage: "Please enter your password",
                        minLength: 6,
                        inputType: InputType.Password,
                        onValued: (val) {},
                        defaultValidator: true,
                        validator: (value){
                          if(value!=null&&value.isNotEmpty&&value.length<6){
                            return "Password must be six or more characters";
                          } else if(value==null||value.isEmpty){
                            return "Please enter your password";
                          }else if(passwordRegex.hasMatch(value)==false){
                            return "Please enter a strong password";
                          }else if(_createPasswordTextController.text!=_confirmPasswordTextController.text){
                            return "Password does not match";
                          }
                          return null;
                        },
                      );
                    }
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  Row(
                    children: [
                      if(widget.buttonOneText!=null)...{
                        Expanded(
                          child: HoverBuilder(
                            builder: (isHover) {
                              return CommonButton(
                                height: 44,
                                width: 175,
                                buttonType: ButtonType.outline,
                                borderColor: isHover? AppThemes.color9: AppThemes.color8,
                                color: Colors.transparent,
                                textColor: isHover? AppThemes.color9: AppThemes.color8,
                                text: widget.buttonOneText??"Back",
                                onTap: widget.onButtonOneClick,
                              );
                            }
                          ),
                        ),
                        const SizedBox( width: 10,),
                      },
                      Expanded(
                        child: HoverBuilder(
                          builder: (isHover) {
                            return CommonButton(
                              height: 44,
                              width: 175,
                              text: widget.buttonTwoText??"Submit",
                              color: isHover? AppThemes.blueHoverColor: AppThemes.appColor,
                              textColor: AppThemes.color9,
                              onTap:(){
                                if(_formKey.currentState!.validate()){
                                  if(_createPasswordTextController.text!=_confirmPasswordTextController.text){
                                    showToastMessage(context, false, "Password does not match");
                                  }
                                  else{
                                    /*if(widget.isSignup){
                                  var registrationBloc = BlocProvider.of<RegistrationBloc>(context);
                                  registrationBloc.add(OnRegistrationEvent(
                                    userDetails: {"email":widget.email, "password":_createPasswordTextController.text ,"isRemember":false},
                                    params: {
                                      "inputData": {
                                        "formdata": {
                                          "user_Username":widget.email,
                                          "user_Password": _createPasswordTextController.text,
                                        },
                                      }
                                    },
                                  ));
                                }
                                else */if(widget.onSubmitPasswordClick!=null){
                                      widget.onSubmitPasswordClick!(_createPasswordTextController.text);
                                    }
                                  }
                                }
                              },
                            );
                          }
                        ),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  RichText(
                      text: TextSpan(
                          text: 'Note: ',
                          // style: TextStyleTypography.typoNormalStyle16,
                          style: AppThemes.frontStyle14().copyWith(color: AppThemes.color8),
                          children: [
                            TextSpan(
                              text: 'Password should contain at least ',
                              style: AppThemes.frontStyle14().copyWith(color: AppThemes.color8),
                            ),
                            TextSpan(
                              text: '6 characters',
                              style: AppThemes.frontStyle14().copyWith(color: AppThemes.color8,fontWeight: FontWeight.bold),
                            ),
                            TextSpan(
                              text: ', containing ',
                              style: AppThemes.frontStyle14().copyWith(color: AppThemes.color8),
                            ),
                            TextSpan(
                              text: 'upper case, lower case, special character ',
                              style: AppThemes.frontStyle14().copyWith(color: AppThemes.color8,fontWeight: FontWeight.bold),
                            ),
                            TextSpan(
                              text: 'and ',
                              style: AppThemes.frontStyle14().copyWith(color: AppThemes.color8),
                            ),
                            TextSpan(
                              text: 'a numbers. (ex:123456@Abc)',
                              style: AppThemes.frontStyle14().copyWith(color: AppThemes.color8,fontWeight: FontWeight.bold),
                            ),
                          ]
                      )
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