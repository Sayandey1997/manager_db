import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/auth/bloc/auth_bloc.dart';
import 'package:kuick_diagram/home/auth/bloc/auth_event.dart';
import 'package:kuick_diagram/home/auth/bloc/auth_state.dart';
import 'package:kuick_diagram/home/auth/ui/auth_common.dart';
import 'package:kuick_diagram/home/auth/ui/change_password_dialog.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_bloc.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_state.dart';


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
  String? newToken;
  int? otpLen;
  int? userId;
  @override
  void initState() {
    EasyLoading.dismiss();
    if(widget.isSignup){
      if(context.read<SignupBloc>().state is SignupLoadedState){
        final signupData = (context.read<SignupBloc>().state as SignupLoadedState).signupModel;
        email = signupData.data?.userDetails?.userEmail;
        token = signupData.data?.token;
        newToken = signupData.data?.newToken;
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
        newToken = data.data?.newToken;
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
              return  AuthBgUI(
                    child:SizedBox(
                        width: width,
                        child:  ChangePasswordDialogWidget(
                          email:email,
                          backgroundColor: Theme.of(context).cardColor,
                          borderColor: ColorConstants.dialogBackgroundColor,
                          onSubmitPasswordClick: (password){
                            onSubmitPassword(context, password,widget.isSignup);
                          },
                        )
                    )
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

  void onSubmitPassword(BuildContext context, String password,bool isSignup) {
     if (isNetworkConnected??false) {
      var changePasswordBloc = BlocProvider.of<ChangePasswordBloc>(context);
      changePasswordBloc.add(
        OnChangePasswordEvent(
          isSignup:isSignup,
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
  }
}
