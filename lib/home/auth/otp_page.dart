import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/home/auth/bloc/auth_bloc.dart';
import 'package:kuick_diagram/home/auth/bloc/auth_event.dart';
import 'package:kuick_diagram/home/auth/bloc/auth_state.dart';
import 'package:kuick_diagram/home/auth/login.dart';
import 'package:kuick_diagram/home/auth/ui/auth_common.dart';
import 'package:kuick_diagram/home/auth/ui/otp_dialog.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_bloc.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_state.dart';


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
                    child: HoverBuilder(
                      builder: (isHover) {
                        return OTPDialogWidget(
                          backgroundColor: AppThemes.color3,
                          borderColor: isHover?AppThemes.blueHoverColor:AppThemes.color5,
                          emailText: email,
                          otpLength:otpLen??4,
                          onVerifyCodeClick: (otp) {
                            _onVerifyCode(context, otp);
                            },
                          onResendCodeClick: () {
                            _onResendOTP(context);},
                          onBackClick:widget.isSignup?(){
                            CustomNavigationHelper.router.go(CustomNavigationHelper.signupPath,extra: false);
                          }:null
                        );
                      }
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
        authEmailId.value =  email??"";
          Map<String, dynamic>  params= {
            "inputData": {
              "userEmail":email
            }
          };
          context.read<SignupBloc>().add(OnSignupEvent(params: params));
      }else{
        var forgotOTPBloc = BlocProvider.of<ForgetPasswordBloc>(context);
        authEmailId.value =  email??"";
        forgotOTPBloc.add(OnForgetPasswordEvent(email:email??"" ,
        ),
        );
      }
    }else{
      showToastMessage(context, false, "No Network Connection");
    }
  }

}
