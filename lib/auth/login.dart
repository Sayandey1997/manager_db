import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:sql_manager/auth/bloc/auth_bloc.dart';
import 'package:sql_manager/auth/bloc/auth_event.dart';
import 'package:sql_manager/auth/ui/auth_common.dart';
import 'package:sql_manager/auth/ui/login_widget.dart';
import 'package:sql_manager/common_all/commonwidget/common_function.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/network_connectivity/connectivity_bloc.dart';
import 'package:sql_manager/modules/network_connectivity/connectivity_state.dart';


enum _CurrentState{
  loginSignUp,
 /* createPassword,
  verifyAccount,*/
}
ValueNotifier<bool> isBack  = ValueNotifier(false);
ValueNotifier<String> signupEmailId  = ValueNotifier("");

class LoginPage extends StatefulWidget {
 final bool? isLogin;
  const LoginPage({
    this.isLogin = true,
    super.key,
  });
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final double height = 580;
  final double width = 460;
  ValueNotifier<_CurrentState> currentState = ValueNotifier(_CurrentState.loginSignUp);
  String? capturedEmail;
  @override
  void initState() {
    EasyLoading.dismiss();
    super.initState();
  }
  @override
  void dispose() {
    EasyLoading.dismiss();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<ConnectivityBloc, ConnectivityState>(
        listener: (context, state) {
          if (state is ConnectivityLoadSuccess) {
            if (state.isConnected == false) {
              showToastMessage(context, false, "No Network Connection");
            }
          }
        },
        builder: (context, state) {
          if (state is ConnectivityLoadSuccess) {
            if (state.isConnected == true) {
              return  AuthBgUI(
                  child:  SizedBox(
                      width: width,
                      child:  ValueListenableBuilder(
                        valueListenable: currentState,
                        builder: (context, value, child) {
                          switch (value) {
                            case _CurrentState.loginSignUp:
                              return AnimatedSize(
                                duration: Duration(milliseconds: 500),
                                child: LoginDialogWidget(
                                  backgroundColor: ColorConstants.dialogBackgroundColor,
                                  borderColor: ColorConstants.dialogBackgroundColor,
                                  isLogin: widget.isLogin,
                                  onSignUpButtonClick: widget.isLogin == true ? null : (email) {
                                    capturedEmail = email;
                                    Map<String, dynamic>  params= {
                                      "inputData": {
                                        "userEmail":email
                                      }
                                    };
                                    context.read<SignupBloc>().add(OnSignupEvent(params: params));
                                  },
                                ),
                              );

                        /*    case _CurrentState.createPassword:
                            return AnimatedSize(
                                duration: Duration(milliseconds: 500),
                                child: ChangePasswordDialogWidget(
                                  isSignup: true,
                                  secondText: 'Please enter a unique password',
                                  backgroundColor: AppThemes.getCardColor(),
                                  buttonOneText: "Back",
                                  buttonTwoText: "Sign Up",
                                  email: capturedEmail,
                                  onButtonOneClick: () {
                                    isBack.value=true;
                                    signupEmailId.value=capturedEmail??"";
                                    currentState.value = _CurrentState.loginSignUp;
                                  },
                                ),
                              );
                              case _CurrentState.verifyAccount:
                              return VerifyAccountDialog(
                                emailText: capturedEmail,
                                backgroundColor: AppThemes.getCardColor(),
                              );*/
                          }
                        },
                      )
                  ),
                );
            }
          }
          return const SizedBox();
        },
      ),
    );
  }
}




