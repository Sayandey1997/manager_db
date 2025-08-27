import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/auth/ui/auth_common.dart';
import 'package:kuick_diagram/home/auth/ui/login_widget.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_bloc.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_state.dart';


enum _CurrentState{ loginSignUp, }
ValueNotifier<String> authEmailId  = ValueNotifier("");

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
                                ),
                              );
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




