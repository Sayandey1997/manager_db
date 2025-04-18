import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:quick_diagram/Common/common_all/common_function.dart';
import 'package:quick_diagram/Common/helper/navigation_helper.dart';
import 'package:quick_diagram/auth/bloc/auth_bloc.dart';
import 'package:quick_diagram/auth/bloc/auth_event.dart';
import 'package:quick_diagram/auth/bloc/auth_state.dart';
import 'package:quick_diagram/auth/login.dart';
import 'package:quick_diagram/auth/ui/auth_common.dart';
import 'package:quick_diagram/auth/ui/otp_dialog.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/network_connectivity/connectivity_bloc.dart';
import 'package:quick_diagram/network_connectivity/connectivity_state.dart';


class OTPPage extends StatefulWidget {
  final bool isSignup;
   const OTPPage({
    super.key,this.isSignup=true,
  });
  @override
  State<OTPPage> createState() => _OTPPageState();
}

class _OTPPageState extends State<OTPPage> {
  bool? isNetworkConnected;
  String? otp;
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
        CustomNavigationHelper.router.go(CustomNavigationHelper.signupPath,extra:true);
      }
    }else{
      if(context.read<ForgetPasswordBloc>().state is ForgetPasswordLoadedState){
        final forgetPassword = (context.read<ForgetPasswordBloc>().state as ForgetPasswordLoadedState).forgetPasswordModel;
        email = forgetPassword.data?.userDetails?.userEmail;
        token = forgetPassword.data?.token;
        newToken = forgetPassword.data?.newToken;
        userId = forgetPassword.data?.userDetails?.userId;
        otpLen = forgetPassword.otpLen;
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
                  BlocListener<OTPVerifyBloc, OTPVerifyState>(
                    listener: (context, state) {
                      if (state is OTPVerifyInitialState) {
                        EasyLoading.show();
                      }
                      if (state is OTPVerifyLoadedState) {
                        EasyLoading.dismiss();
                      }
                      if (state is OTPVerifyFailureState) {
                         EasyLoading.dismiss();
                      }
                    },
                  ),
                ],
                child:AuthBgUI(
                  child: SizedBox(
                    width:otpLen == 4 ? 460 : 590,
                    child: OTPDialogWidget(
                      otpValues:otp,
                      backgroundColor: Theme.of(context).cardColor,
                      borderColor: ColorConstants.dialogBackgroundColor,
                      emailText: email,
                      otpLength:otpLen??4,
                      onVerifyCodeClick: (otp) {
                        isBack.value=false;
                        _onVerifyCode(context, otp);
                        },
                      onResendCodeClick: () {
                        isBack.value=true;
                        _onResendOTP(context);},
                      onBackClick:widget.isSignup?(){
                        isBack.value=true;
                        CustomNavigationHelper.router.go(CustomNavigationHelper.signupPath,extra: false);
                      }:null
                    ),
                  ),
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

  void _onVerifyCode(BuildContext context, String otp) {
     if (isNetworkConnected??false) {
      OTPVerifyBloc otpVerify = BlocProvider.of<OTPVerifyBloc>(context);
      this.otp = otp;
    otpVerify.add(
      OnVerifyOTPRequestEvent(
        isSignup: widget.isSignup,
        params: {
          "inputData": {
            "userEmail": email,
            "otp": otp,
            "token": token,
            "new_token": newToken,
            "userId": userId
          }
        }
        ,
      ),
    );
    }else{
      showToastMessage(context, false, "No Network Connection");
    }
  }

  void _onResendOTP(BuildContext context) {
    if (isNetworkConnected??false) {
      if(widget.isSignup){
          Map<String, dynamic>  params= {
            "inputData": {
              "userEmail":email
            }
          };
          context.read<SignupBloc>().add(OnSignupEvent(params: params));
      }else{
        var forgotOTPBloc = BlocProvider.of<ForgetPasswordBloc>(context);
        forgotOTPBloc.add(OnForgetPasswordEvent(
            params:{
              "inputData": {
                "userEmail": email
              }
            }
        ),
        );
      }
    }else{
      showToastMessage(context, false, "No Network Connection");
    }
  }

}
