
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/common_all/common_function.dart';
import 'package:quick_diagram/Common/helper/navigation_helper.dart';
import 'package:quick_diagram/auth/bloc/auth_bloc.dart';
import 'package:quick_diagram/auth/bloc/auth_event.dart';
import 'package:quick_diagram/auth/bloc/auth_state.dart';
import 'package:quick_diagram/auth/login.dart';
import 'package:quick_diagram/auth/ui/auth_common.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/hive_db_provider.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/r_widget/r_checkBox.dart';
import 'package:quick_diagram/r_widget/r_column.dart';
import 'package:quick_diagram/r_widget/r_container.dart';
import 'package:quick_diagram/r_widget/r_input_text.dart';
import 'package:quick_diagram/r_widget/r_row.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';


class LoginDialogWidget extends StatefulWidget {
  final Color? backgroundColor;
  final Color? borderColor;
  final bool? isLogin;
  final void Function(String)? onSignUpButtonClick;
  const LoginDialogWidget({
    super.key,
    this.backgroundColor,
    this.borderColor,
    this.isLogin,
    this.onSignUpButtonClick
  });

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
    // if(kDebugMode&&widget.isLogin==true&&Constants.environment==Environment.dev){
    //     _emailTextController.text = "asd@yopmail.com";
    //     _passwordTextController.text = "123456";
    //     isChecked.value = true;
    // }
    if(widget.isLogin??false){
      SchedulerBinding.instance.addPostFrameCallback((_) async {
        email = await HiveDBService().hiveRemGetString(HiveConstants.remEmail);
        password = await HiveDBService().hiveRemGetString(HiveConstants.remPassword);
        if(!checkEmpty(signupEmailId.value)){
          _emailTextController.text = signupEmailId.value;
        }else if(!checkEmpty(email) && !checkEmpty(password)){
          isChecked.value = true;
          _emailTextController.text = email??"";
          _passwordTextController.text = password??"";
        }
        signupEmailId.value="";
      });
    }else if(isBack.value){
      email=signupEmailId.value;
      if(context.read<SignupBloc>().state is SignupLoadedState){
        final signupData = (context.read<SignupBloc>().state as SignupLoadedState).signupModel;
        _emailTextController.text= signupData.data?.userDetails?.userEmail??"";
      }else{
        SchedulerBinding.instance.addPostFrameCallback((_) async {
          if(!checkEmpty(signupEmailId.value)){
            _emailTextController.text = signupEmailId.value;
          }
          signupEmailId.value="";
        });
      }
    }
  }
  @override
  dispose(){
    _emailTextController.dispose();
    _passwordTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var loginBloc = BlocProvider.of<LoginBloc>(context);
    // var registrationBloc = BlocProvider.of<RegistrationBloc>(context);
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
              decoration: getLoginDialogDecoration(context),
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 50),
              child:Form(
                key: _formKey,
                child: RColumn(
                  alignment: Alignment.center,
                  children: [
                    // RText(
                    //   height: 34,
                    //   text: "CMS DESIGNER ",
                    //   color: AppThemes.getIconColor(),//Theme.of(context).colorScheme.onPrimary,
                    //   style: TextStyleTypography.typoItalicStyle28,
                    // ),
                    AppThemes.getBackgroundColor() == ColorConstants.black0
                        ? RSVGIcon(
                      imageName: "kuick_logo",
                      imagePath: "svg",
                      height: 80,
                      width: 156,
                      removeImageColor: true,
                      // color: AppThemes.getShadowColor(),
                    )
                        : RSVGIcon(
                      imageName: "kuick_logo_light",
                      imagePath: "svg",
                      height: 80,
                      width: 156,
                      removeImageColor: true,
                      // color: AppThemes.getShadowColor(),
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
                          color: AppThemes.getIconColor(),//Theme.of(context).colorScheme.onPrimary,
                          style: TextStyleTypography.typoNormalStyle24.copyWith(height: 0.06,fontWeight: FontWeight.w600),
                        ),
                        RText(
                          height: 24,
                          text: widget.isLogin! ? "Welcome back! Please enter your details." : "Please create your account.",
                          color: ColorConstants.black35,//Theme.of(context).colorScheme.onPrimary,
                          style: TextStyleTypography.typoNormalStyle16.copyWith(fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 26,
                    ),
                    /*RInputText(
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
                      fillColor: Theme.of(context).colorScheme.onSecondaryContainer,//Theme.of(context).cardColor,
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
*/
                    RInputText(
                      labelText: "Email*",
                      cornerRadius: 4,
                      controller: _emailTextController,
                      height:100,
                      width: 360,
                      textColor: Theme.of(context).colorScheme.onPrimary,
                      paddingBottom: 0,
                      //color: AppThemes.getIconColor(),//AppThemes.getIconColor(),//Theme.of(context).colorScheme.onPrimary,
                      paddingTop: 0,
                      customize: 1,
                      labelTextSize: 14,
                      borderColor: AppThemes.getTabTextColor(),//Theme.of(context).dividerColor,
                      borderWidth: 1,
                      contentPadding: const EdgeInsets.only(left: 12, right: 12,),
                      enabled: true,
                      cursorColor: Theme.of(context).colorScheme.onPrimary,
                      bgColor: ColorConstants.transparent,
                      fillColor: Theme.of(context).colorScheme.onSecondaryContainer,//Theme.of(context).cardColor,
                      textFieldDecorationFilled: true,
                      focusColor: Theme.of(context).colorScheme.onPrimary,
                      hintTextColor: AppThemes.getTabTextColor(),//Theme.of(context).hintColor,
                      //visibilityOnOffSwitch: true,
                      hintTextString: 'Enter your email',
                      fontSize: 14,
                      borderType: BorderType.Default,
                      isValidationRequired: true,
                      errorMessage: "Please enter valid email address",
                      customErrorMessage: "Please enter valid email address",
                      fontWeight: FontWeight.w400,
                      inputType: InputType.Email,
                      onValued: (val) {},
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Visibility(
                      visible: widget.isLogin ?? true,
                      child: RInputText(
                        labelText: widget.isLogin!?"Password*":"Create Password*",
                        cornerRadius: 4,
                        controller: _passwordTextController,
                        height:100,
                        width: 360,
                        textColor: Theme.of(context).colorScheme.onPrimary,
                        paddingBottom: 0,
                        color: AppThemes.getIconColor(),//AppThemes.getIconColor(),//Theme.of(context).colorScheme.onPrimary,
                        paddingTop: 0,
                        customize: 1,
                        labelTextSize: 14,
                        borderColor: AppThemes.getTabTextColor(),//Theme.of(context).dividerColor,
                        borderWidth: 1,
                        contentPadding: const EdgeInsets.only(left: 12, right: 12,),
                        enabled: true,
                        cursorColor: Theme.of(context).colorScheme.onPrimary,
                        bgColor: ColorConstants.transparent,
                        fillColor: Theme.of(context).colorScheme.onSecondaryContainer,//Theme.of(context).cardColor,
                        textFieldDecorationFilled: true,
                        focusColor: Theme.of(context).colorScheme.onPrimary,
                        hintTextColor: AppThemes.getTabTextColor(),//Theme.of(context).hintColor,
                        visibilityOnOffSwitch: true,
                        hintTextString: 'Enter your password',
                        fontSize: 14,
                        borderType: BorderType.Default,
                        isValidationRequired: true,
                        errorMessage: "Please enter your password",
                        customErrorMessage: "Password must be six or more characters",
                        minLength: 6,
                        fontWeight: FontWeight.w400,
                        inputType: InputType.Password,
                        onValued: (val) {},
                      ),
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    Visibility(
                      visible: widget.isLogin ?? false,
                      child: RRow(
                        alignment: Alignment.centerLeft,
                        children: [
                          ValueListenableBuilder(
                            valueListenable: isChecked,
                            builder: (context, value, child) {
                              return  RRow(
                                children: [
                                  RCheckBox(
                                      value: isChecked.value,
                                      onChanged: (value) {
                                        isChecked.value = value;
                                      },
                                      width: 16,
                                      height: 16,
                                      border: true,
                                      unSelectionBorderColor: AppThemes.getDividerColor(),
                                      selectionColor: ColorConstants.information0,//AppThemes.getIconColor(),
                                    selectionTickColor: AppThemes.darkTextColor//Theme.of(context).colorScheme.onSecondaryContainer
                                      ),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  RText(
                                    height: 20,
                                    text: "Remember Me",
                                    color: AppThemes.getTabTextColor(),//AppThemes.getTextIconColor(),
                                    style: AppThemes.frontStyle14(),
                                  ),
                                ],);
                            },),
                          const Spacer(),
                          MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child: GestureDetector(
                              onTap: () async {
                                await HiveDBService().hiveRemSetString(HiveConstants.tempEmail,widget.isLogin! ? _emailTextController.text : "");
                                CustomNavigationHelper.router.go(CustomNavigationHelper.forgotPasswordPath,
                                    extra: {
                                  'emailId':  await HiveDBService().hiveRemGetString(HiveConstants.tempEmail)
                                });},
                                child: RText(
                                height: 20,
                                text: "Forgot Password",
                                color: ColorConstants.information0,
                                style: AppThemes.frontStyle14(),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    Visibility(
                      visible: widget.isLogin ?? false,
                        child: const SizedBox(height: 30)
                    ),
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: InkWell(
                        onTap: widget.onSignUpButtonClick!=null?(){
                          if(_formKey.currentState!.validate()){
                            email=_emailTextController.text;
                            widget.onSignUpButtonClick?.call(_emailTextController.text);
                          }
                        } : () async{
                          if(_formKey.currentState!.validate()){
                            email=_emailTextController.text;
                            password=_passwordTextController.text;
                           // print('login===${widget.isLogin}');
                            if(widget.isLogin!){
                              loginBloc.add(OnLoginEvent(
                                userDetails: {"email": email, "password": password,"isRemember":isChecked.value},
                                params: {
                                  "inputData": {
                                    "userEmail": email,
                                    "userPassword": password
                                  }
                                }
                                ,
                              ));
                            }
                          }
                        },
                        child: RContainer(
                          height: 44,
                          width: double.infinity,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: ColorConstants.information0,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: RText(
                            text: widget.isLogin! ? 'Sign In' : 'Continue',
                            textAlign: TextAlign.center,
                            color: ColorConstants.white,
                            style: AppThemes.frontStyle14(),
                          ),
                        ),
                      ),
                    ),
                    RText(
                      marginTop: 30,
                      marginBottom: 30,
                      height: 20,
                      text: widget.isLogin! ? 'Or Login with' : 'Or Sign up with',
                      color: AppThemes.getTabTextColor(),
                      style: AppThemes.frontStyle14(),
                    ),
                    Row(
                      children: [
                        _commonContainer(imageName: "facebook_logo"),
                        const SizedBox(width: 9,),
                        _commonContainer(imageName: "google_icon"),
                        const SizedBox(width: 9,),
                        _commonContainer(imageName: "apple_logo", isColorRequired: true,),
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
                              color: AppThemes.getTabTextColor(),//Theme.of(context).colorScheme.onPrimary,
                              style: AppThemes.frontStyle14(),
                            ),
                            const SizedBox(width: 4),
                            RText(
                              height: 20,
                              text: widget.isLogin! ? 'Sign Up' : 'Log In',
                              color: ColorConstants.information0,
                              style: AppThemes.frontStyle14(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),)
          ),
        ],
      ),
    );
  }
}

class _commonContainer extends StatelessWidget {
  final String imageName;
  final String imagePath;
  final Color color;
  final bool isColorRequired;

  const _commonContainer({super.key, required this.imageName, this.imagePath = "svg",this.color = Colors.white,this.isColorRequired=false });

  @override
  Widget build(BuildContext context) {
    return RContainer(
      paddingTop: 9,
      paddingBottom: 9,
      width: 114,
      height: 44,
      decoration: BoxDecoration(
        color: AppThemes.getDividerColor(),
        borderRadius: BorderRadius.circular(4),
      ),
      child: isColorRequired?RSVGIcon(
        imageName: imageName,
        imagePath: imagePath,
        height: 26,
        width: 26,
        //removeImageColor: true,
        color: AppThemes.getIconColor(),
      ):RSVGIcon(
        imageName: imageName,
        imagePath: imagePath,
        height: 26,
        width: 26,
        removeImageColor: true,
      ),
    );
  }
}
