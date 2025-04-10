import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:sql_manager/Common/helper/navigation_helper.dart';
import 'package:sql_manager/auth/bloc/auth_bloc.dart';
import 'package:sql_manager/auth/bloc/auth_event.dart';
import 'package:sql_manager/auth/bloc/auth_state.dart';
import 'package:sql_manager/auth/ui/auth_common.dart';
import 'package:sql_manager/auth/ui/change_password_dialog.dart';
import 'package:sql_manager/common_all/commonwidget/common_function.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/network_connectivity/connectivity_bloc.dart';
import 'package:sql_manager/modules/network_connectivity/connectivity_state.dart';


class ChangePasswordPage extends StatefulWidget {
 final bool isSignup ;
  const ChangePasswordPage({this.isSignup=true,
    super.key,
  });

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  double height = 534;
  double width = 460;
  bool? isNetworkConnected;

  String? email;
  String? token;
  int? otpLen;
  int? userId;
  @override
  void initState() {
    if(widget.isSignup){
      if(context.read<SignupBloc>().state is SignupLoadedState){
        final signupData = (context.read<SignupBloc>().state as SignupLoadedState).signupModel;
        email = signupData.data?.userDetails?.userEmail;
        token = signupData.data?.token;
        userId = signupData.data?.userDetails?.userId;
        otpLen = signupData.otpLen;
      }else{
        CustomNavigationHelper.router.go(CustomNavigationHelper.signupPath,extra:false);
      }
    }else{
      if(context.read<ForgetPasswordBloc>().state is ForgetPasswordLoadedState){
        final data = (context.read<ForgetPasswordBloc>().state as ForgetPasswordLoadedState).forgetPasswordModel;
        email = data.data?.userDetails?.userEmail;
        token = data.data?.token;
        userId = data.data?.userDetails?.userId;
        otpLen = data.otpLen;
      }else{
        CustomNavigationHelper.router.go(CustomNavigationHelper.signupPath,extra:true);
      }
    }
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
            isNetworkConnected = state.isConnected;
            if (state.isConnected == true) {
              return MultiBlocListener(
                listeners: [
                  BlocListener<ChangePasswordBloc, ChangePasswordState>(
                    listener: (context, state) {
                      if (state is ChangePasswordInitialState) {
                        EasyLoading.show();
                      }
                      if (state is ChangePasswordLoadedState) {
                          EasyLoading.dismiss();
                          showToastMessage(context, true, state.changePasswordModel.msg);
                         if(state.changePasswordModel.redirect.toString().toLowerCase()=="home"){
                            setLoginData(token:state.changePasswordModel.data?.token ,userId:state.changePasswordModel.data?.userDetails?.userId.toString());
                           CustomNavigationHelper.router.go(CustomNavigationHelper.diagramDashboardPath);
                         }else{
                           CustomNavigationHelper.router.go(CustomNavigationHelper.loginPath);
                         }
                      }
                      if (state is ChangePasswordFailureState) {
                        EasyLoading.dismiss();
                      }
                    },
                  )
                ],
                child: AuthBgUI(
                    child:SizedBox(
                        width: width,
                        child:  ChangePasswordDialogWidget(
                          email:email,
                          backgroundColor: Theme.of(context).cardColor,
                          borderColor: ColorConstants.dialogBackgroundColor,
                          onSubmitPasswordClick: (password){
                            if (isNetworkConnected??false) {
                              var changePasswordBloc = BlocProvider.of<ChangePasswordBloc>(context);
                              changePasswordBloc.add(
                                OnChangePasswordEvent(
                                  params: {
                                    "inputData": {
                                      "userId": userId,
                                      "userEmail": email,
                                      "userPassword": password,
                                      "type": "password"
                                    }
                                  }
                                  ,
                                ),
                              );
                            } else {
                              showToastMessage(context, false, "No Network Connection");
                            }
                          },
                        )
                    )
                ),
              );
            } else {
              return const SizedBox();
            }
          } else {
            return const SizedBox();
          }
        },
      ),
    );
  }
}
