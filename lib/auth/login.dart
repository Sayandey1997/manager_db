import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:sql_manager/Common/helper/navigation_helper.dart';
import 'package:sql_manager/auth/bloc/auth_bloc.dart';
import 'package:sql_manager/auth/bloc/auth_event.dart';
import 'package:sql_manager/auth/bloc/auth_state.dart';
import 'package:sql_manager/auth/model/login_data.dart';
import 'package:sql_manager/auth/ui/auth_common.dart';
import 'package:sql_manager/auth/ui/change_password_dialog.dart';
import 'package:sql_manager/auth/ui/login_widget.dart';
import 'package:sql_manager/auth/ui/verify_account_dialog.dart';
import 'package:sql_manager/common_all/commonwidget/common_function.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/hive_db_provider.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/modules/network_connectivity/connectivity_bloc.dart';
import 'package:sql_manager/modules/network_connectivity/connectivity_state.dart';


enum _CurrentState{
  loginSignUp,
  createPassword,
  verifyAccount,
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
              return MultiBlocListener(
                listeners: [
                  BlocListener<SignupBloc, SignupState>(
                    listener: (context, state) {
                      if (state is SignupInitialState) {
                        EasyLoading.show();
                      }
                      if (state is SignupLoadedState) {
                        EasyLoading.dismiss();
                        showToastMessage(context, true, state.signupModel.msg);
                         HiveDBService().hiveSetString('token',state.signupModel.data?.token ?? "");
                        HiveDBService().hiveSetString('userName',state.signupModel.data?.userDetails?.userName ?? "");
                        CustomNavigationHelper.router.go(CustomNavigationHelper.otpPath,extra:true);
                      }
                      if (state is SignupFailureState) {
                        EasyLoading.dismiss();
                      }
                    },
                  ),

                  BlocListener<LoginBloc, LoginState>(
                    listener: (context, state) async {
                      if (state is LoginInitialState) {
                        EasyLoading.show();
                      }
                      if (state is LoginLoadedState) {
                       LoginModel data=state.loginDataModel;
                         EasyLoading.dismiss();
                      await setLoginData(token:data.data?.token ,userId:data.data?.userDetails?.userId.toString());
                       CustomNavigationHelper.router.go(CustomNavigationHelper.diagramDashboardPath);
                        showToastMessage(context, true, "Logged in Successfully");
                      }
                      if (state is LoginFailureState) {
                        EasyLoading.dismiss();
                         showToastMessage(context, false, state.message);
                      }
                    },
                  ),

                ],
                child: AuthBgUI(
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
                            case _CurrentState.createPassword:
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
                              );
                          }
                        },
                      )
                  ),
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




