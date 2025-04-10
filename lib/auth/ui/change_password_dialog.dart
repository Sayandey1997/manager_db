import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/auth/ui/auth_common.dart';
import 'package:sql_manager/common_all/commonwidget/common_function.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_column.dart';
import 'package:sql_manager/r_widget/r_common_dialog.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_text.dart';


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
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            decoration: getLoginDialogDecoration(context),
            padding: const EdgeInsets.symmetric(horizontal: 50,vertical: 50),
            child: RColumn(
              alignment: Alignment.centerLeft,
              children: [
                RColumn(
                  alignment: Alignment.centerLeft,
                  children: [
                    RText(
                      height: 32,
                      alignment: Alignment.centerLeft,
                      text: "Create New Password",
                      color: Theme.of(context).colorScheme.onPrimary,
                      style: TextStyleTypography.typoNormalStyle24.copyWith(height: 0.06),
                    ),
                    RText(
                      height: 24,
                      text: widget.secondText,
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
                        labelText:"Create a Password*",
                        cornerRadius: 4,
                        controller: _createPasswordTextController,
                        height:100,
                        width: 360,
                        textColor: Theme.of(context).colorScheme.onPrimary,
                        paddingBottom: 4,
                        color: AppThemes.getIconColor(),//Theme.of(context).colorScheme.onPrimary,
                        paddingTop: 4,
                        customize: 1,
                        labelTextSize: 14,
                        borderColor: AppThemes.getTabTextColor(),//Theme.of(context).dividerColor,
                        borderWidth: 1,
                        contentPadding: const EdgeInsets.only(left: 12, right: 12,),
                        enabled: true,
                        cursorColor: Theme.of(context).colorScheme.onPrimary,
                        bgColor: ColorConstants.transparent,
                        fillColor: Theme.of(context).colorScheme.onSecondaryContainer,//AppThemes.getCardColor(),
                        textFieldDecorationFilled: true,
                        focusColor: Theme.of(context).colorScheme.onPrimary,
                        hintTextColor: AppThemes.getTabTextColor(),//Theme.of(context).hintColor,
                        visibilityOnOffSwitch: true,
                        hintTextString: '**********',
                        fontSize: 14,
                        borderType: BorderType.Default,
                        isValidationRequired: true,
                        errorMessage: "Please enter your password",
                        customErrorMessage: "Password must be six or more characters",
                        minLength: 6,
                        fontWeight: FontWeight.w400,
                        inputType: InputType.Password,
                        onValued: (val) {},
                        defaultValidator: false,
                        validator: (value){
                          if(value!=null&&value.isNotEmpty&&value.length<6){
                            return "Password must be six or more characters";
                          } else if(value==null||value.isEmpty){
                            return "Please enter your password";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      RInputText(
                        labelText:"Confirm Password*",
                        cornerRadius: 4,
                        controller: _confirmPasswordTextController,
                        height:100,
                        width: 360,
                        textColor: Theme.of(context).colorScheme.onPrimary,
                        paddingBottom: 4,
                        color: AppThemes.getIconColor(),//Theme.of(context).colorScheme.onPrimary,
                        paddingTop: 4,
                        customize: 1,
                        labelTextSize: 14,
                        borderColor: AppThemes.getTabTextColor(),//Theme.of(context).dividerColor,
                        borderWidth: 1,
                        contentPadding: const EdgeInsets.only(left: 12, right: 12,),
                        enabled: true,
                        cursorColor: Theme.of(context).colorScheme.onPrimary,
                        bgColor: ColorConstants.transparent,
                        fillColor: Theme.of(context).colorScheme.onSecondaryContainer,//AppThemes.getTextIconColor(),
                        textFieldDecorationFilled: true,
                        focusColor: Theme.of(context).colorScheme.onPrimary,
                        hintTextColor: AppThemes.getTabTextColor(),//Theme.of(context).hintColor,
                        visibilityOnOffSwitch: true,
                        hintTextString: '**********',
                        fontSize: 14,
                        borderType: BorderType.Default,
                        isValidationRequired: true,
                        errorMessage: "Please enter your password",
                        customErrorMessage: "Password must be six or more characters",
                        minLength: 6,
                        fontWeight: FontWeight.w400,
                        inputType: InputType.Password,
                        onValued: (val) {},
                        defaultValidator: false,
                          validator: (val){
                            if(val!.isEmpty){
                              return "Please enter your password";
                            }else if(_createPasswordTextController.text!=val){
                              return "Password does not match";
                            }else if(val.length<6){
                              return "Password must be six or more characters";
                            }
                            return null;
                          }
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Row(
                        children: [
                         if(widget.buttonOneText!=null)...{
                           Expanded(
                             child: CommonButton(
                               height: 44,
                               width: 175,
                               color: Theme.of(context).colorScheme.onSecondaryContainer,
                               textColor: AppThemes.getIconColor(),
                               text: widget.buttonOneText??"Back",
                               onTap: widget.onButtonOneClick,
                             ),
                           ),
                           const SizedBox( width: 10,),
                         },
                          Expanded(
                            child: CommonButton(
                              height: 44,
                              width: 175,
                              text: widget.buttonTwoText??"Submit",
                              color: ColorConstants.information0,
                              textColor: ColorConstants.white,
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
                            style: AppThemes.frontStyle14().copyWith(color: ColorConstants.black35),
                            children: [
                              TextSpan(
                                text: 'Password should contain at least ',
                                style: AppThemes.frontStyle14().copyWith(color: ColorConstants.black35),
                              ),
                              TextSpan(
                                text: '8 characters',
                                style: AppThemes.frontStyle14().copyWith(color: ColorConstants.black35,fontWeight: FontWeight.bold),
                              ),
                              TextSpan(
                                text: ', containing ',
                                style: AppThemes.frontStyle14().copyWith(color: ColorConstants.black35),
                              ),
                              TextSpan(
                                text: 'a letter ',
                                style: AppThemes.frontStyle14().copyWith(color: ColorConstants.black35,fontWeight: FontWeight.bold),
                              ),
                              TextSpan(
                                text: 'and ',
                                style: AppThemes.frontStyle14().copyWith(color: ColorConstants.black35),
                              ),
                              TextSpan(
                                text: 'a number.',
                                style: AppThemes.frontStyle14().copyWith(color: ColorConstants.black35,fontWeight: FontWeight.bold),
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
        ],
      ),
    );
  }
}