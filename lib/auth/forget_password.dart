import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:sql_manager/Common/helper/navigation_helper.dart';
import 'package:sql_manager/auth/bloc/auth_bloc.dart';
import 'package:sql_manager/auth/bloc/auth_event.dart';
import 'package:sql_manager/auth/bloc/auth_state.dart';
import 'package:sql_manager/auth/ui/auth_common.dart';
import 'package:sql_manager/auth/ui/forget_password_dialog.dart';
import 'package:sql_manager/common_all/commonwidget/common_function.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/hive_db_provider.dart';
import 'package:sql_manager/modules/network_connectivity/connectivity_bloc.dart';
import 'package:sql_manager/modules/network_connectivity/connectivity_state.dart';


class ForgetPasswordPage extends StatefulWidget {
   String email;
   ForgetPasswordPage({
    this.email = "",
    super.key,
  });

  @override
  State<ForgetPasswordPage> createState() => _ForgetPasswordPageState();
}

class _ForgetPasswordPageState extends State<ForgetPasswordPage> {
  final hiveService = HiveDBService();
  double height = 406;
  double width = 460;
  bool? isNetworkConnected;
  String userEmail="";
  @override
  void initState() {
    getEmail();
    super.initState();
  }

  Future<void> getEmail() async {
    widget.email = await HiveDBService().hiveRemGetString(HiveConstants.tempEmail) ?? "";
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
                  BlocListener<ForgetPasswordBloc, ForgetPasswordState>(
                    listener: (context, state) {
                      if (state is ForgetPasswordInitialState) {
                        EasyLoading.show();
                      }
                      if (state is ForgetPasswordLoadedState) {
                        EasyLoading.dismiss();
                        showToastMessage(context, true, state.forgetPasswordModel.msg);
                        HiveDBService().hiveRemSetString(HiveConstants.tempEmail, userEmail);
                        CustomNavigationHelper.router.go(CustomNavigationHelper.otpPath, extra: false);
                      }
                      if (state is ForgetPasswordFailureState) {
                        EasyLoading.dismiss();
                        // showToastMessage(context, false, state.message);
                      }
                    },
                  ),
                ],
                child: AuthBgUI(
                  child:  SizedBox(
                      width: width,
                      child:  ForgetPasswordDialogWidget(
                        email: widget.email,
                        backgroundColor: Theme.of(context).cardColor,
                        borderColor: ColorConstants.dialogBackgroundColor,
                        onSendCodeClick: (email) {
                          userEmail=email;
                          if (isNetworkConnected!) {
                            var forgotOTPBloc = BlocProvider.of<ForgetPasswordBloc>(context);
                            forgotOTPBloc.add(OnForgetPasswordEvent(
                              params:{
                                "inputData": {
                                  "userEmail": email
                                }
                              }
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
