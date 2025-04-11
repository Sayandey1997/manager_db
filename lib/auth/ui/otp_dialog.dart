import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sql_manager/Common/helper/navigation_helper.dart';
import 'package:sql_manager/auth/ui/auth_common.dart';
import 'package:sql_manager/common_all/commonwidget/common_function.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/hive_db_provider.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/q_otp/otp_Widget.dart';
import 'package:sql_manager/r_widget/r_column.dart';
import 'package:sql_manager/r_widget/r_common_dialog.dart';
import 'package:sql_manager/r_widget/r_text.dart';


class OTPDialogWidget extends StatefulWidget {
  final String? otpValues;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? dialogWidth;
  final double? dialogHeight;
  final String? emailText;
  final String? title;
  final String? subTitle;
  final bool isValid;
  final int otpLength;
  final bool isShowTimer;
  final  bool isShowResend;
  final int timerProviders;
  final Function(String)? onVerifyCodeClick;
  final Function()? onResendCodeClick;
  final Function()? onBackClick;

  const OTPDialogWidget({
    this.otpValues,
    this.backgroundColor,
    this.borderColor,
    this.dialogWidth,
    this.dialogHeight,
    this.emailText,
    this.onVerifyCodeClick,
    this.onResendCodeClick,
    this.onBackClick,
    this.otpLength = 4,
    this.title,
    this.timerProviders = 34,
    this.isShowResend = true,
    this.isShowTimer = true,
    this.isValid = true,
    super.key,
    this.subTitle,
  });

  @override
  State<OTPDialogWidget> createState() => _OTPDialogWidgetState();
}

class _OTPDialogWidgetState extends State<OTPDialogWidget> {
   String? otpValue;
   Timer? _timer;
   ValueNotifier<int> timerProvider=ValueNotifier(34);
   @override
  void initState() {
     otpValue=widget.otpValues;
     timerProvider.value=widget.timerProviders;
     startTimer();
    super.initState();
  }
   void startTimer() {
     const oneSec = Duration(seconds: 1);
     _timer =  Timer.periodic(
       oneSec,
           (Timer timer) {
         if (timerProvider.value == 0) {
           setState(() {
             timer.cancel();
           });
         } else {
             timerProvider.value--;
         }
       },
     );
   }

  @override
  Widget build(BuildContext context) {
    getOtpFieldValueSet();
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
          decoration: getLoginDialogDecoration(context),
            padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 50),
            child: ValueListenableBuilder(
              valueListenable: timerProvider,
              builder: (context,value,child) {
                // if (widget.isShowTimer) {
                //   Future.delayed(const Duration(seconds: 1), () {
                //     if (timerProvider.value > 0) {
                //       timerProvider.value--;
                //     }
                //   });
                // }
                return RColumn(
                  alignment: Alignment.centerLeft,
                  children: [
                    // MouseRegion(
                    //   cursor: SystemMouseCursors.click,
                    //   child: InkWell(
                    //     onTap: () {
                    //       CustomNavigationHelper.router.go(
                    //         CustomNavigationHelper.forgotPasswordPath,
                    //       );
                    //     },
                    //     child: const RSVGIcon(
                    //       imageName: "arrow_left_circle",
                    //       imagePath: "svg",
                    //       color: ColorConstants.black35,
                    //     ),
                    //   ),
                    // ),
                    // const SizedBox(height: 20),
                    RColumn(
                      alignment: Alignment.centerLeft,
                      children: [
                        RText(
                          height: 32,
                          alignment: Alignment.centerLeft,
                          text: "Verification Code",
                          color: AppThemes.getIconColor(),//Theme.of(context).colorScheme.onPrimary,
                          style: TextStyleTypography.typoNormalStyle24.copyWith(height: 0.06,fontWeight: FontWeight.w600),
                        ),
                        RText(
                          maxLines: 2,
                          text: '${"Don't worry! it happens. Please enter the code sent to"} ${widget.emailText}',
                          color: ColorConstants.black35,//Theme.of(context).colorScheme.onPrimary,
                          style: TextStyleTypography.typoNormalStyle16.copyWith(fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    RColumn(
                      alignment: Alignment.center,
                      children: [
                        ROtpTextField(
                          appContext: context,
                          onChanged: (value) {},
                          onCompleted: (value) {
                            otpValue = value;
                            setState(() {
                              if (value.length == widget.otpLength) {
                                widget.onVerifyCodeClick!(otpValue!);
                              }
                            });
                          },
                          length: widget.otpLength,
                          isValid: widget.isValid,
                        ),
                        Visibility(
                            visible: widget.isShowResend&&timerProvider.value>0,
                            child: RText(
                              marginTop: 11,
                                text: formattedTime(timeInSecond: timerProvider.value),
                                style: TextStyleTypography.typoSemiBoldStyle16,
                                color: Theme.of(context).colorScheme.onPrimary)),
                        const SizedBox(height: 30),
                        MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: InkWell(
                            onTap: () {
                              widget.onVerifyCodeClick!(otpValue!);
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CommonButton(
                                  height: 44,
                                  width: 175,
                                  color: Theme.of(context).colorScheme.onSecondaryContainer,
                                  textColor: AppThemes.getIconColor(),
                                  text: 'Back',
                                  onTap: widget.onBackClick ?? () async{
                                    CustomNavigationHelper.router.go(CustomNavigationHelper.forgotPasswordPath,extra: {
                                    'emailId':  await HiveDBService().hiveRemGetString(HiveConstants.tempEmail)
                                    } );
                                  },
                                ),
                                const SizedBox( width: 10,),
                                CommonButton(
                                  height: 44,
                                  width: 175,
                                  text: 'Verify Code',
                                  color: ColorConstants.information0,
                                  textColor: ColorConstants.white,
                                  onTap: (){
                                    widget.onVerifyCodeClick?.call('');
                                  },
                                )
                              ],
                            ),
                            // child: RContainer(
                            //   height: 44,
                            //   width: double.infinity,
                            //   alignment: Alignment.center,
                            //   decoration: BoxDecoration(
                            //     color: ColorConstants.information0,
                            //     borderRadius: BorderRadius.circular(4),
                            //   ),
                            //   child: RText(
                            //     text: 'Verify Code',
                            //     textAlign: TextAlign.center,
                            //     color: ColorConstants.white,
                            //     style: AppThemes.frontStyle14(),
                            //   ),
                            // ),
                          ),
                        ),
                        SizedBox(height: 26),
                        Visibility(
                          visible: widget.isShowResend,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              RText(
                                text: "Don’t get the code? ",
                                style: TextStyleTypography.typoMediumStyle14,
                                color: AppThemes.getTabTextColor(),//Theme.of(context).colorScheme.onPrimary,
                              ),
                              InkWell(
                                splashColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                onTap:timerProvider.value == 0||timerProvider.value<=0?() {
                                  otpValue = '';
                                      timerProvider.value = 34;
                                    widget.onResendCodeClick!();
                                      startTimer();
                                }:null,
                                child: RText(
                                  text: "Resend It",
                                  style: AppThemes.frontStyle14(
                                      color: ColorConstants.white
                                  ),
                                  color: ColorConstants.information0,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              }
            ),
          ),
        ],
      ),
    );
  }

  void getOtpFieldValueSet() {
      OTPFieldData.mainAxisAlignment=MainAxisAlignment.center;
    /// for fill
    OTPFieldData.activeFillColor=Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).colorScheme.onSecondaryContainer;
    OTPFieldData.inactiveFillColor=OTPFieldData.activeFillColor;
    OTPFieldData.selectedFillColor =OTPFieldData.activeFillColor;
    /// for border
    OTPFieldData.selectedColor = AppThemes.getDividerColor();//Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).secondaryHeaderColor;
    OTPFieldData.disabledColor = OTPFieldData.selectedColor;
    OTPFieldData.activeColor = OTPFieldData.selectedColor;
    OTPFieldData.inactiveColor = OTPFieldData.selectedColor;
    OTPFieldData.boxShadows =null;
    OTPFieldData.textColor =Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).focusColor;
    OTPFieldData.textStyle =TextStyleTypography.typoNormalStyle18;
    OTPFieldData.borderRadius = BorderRadius.circular(4);
    OTPFieldData.fieldHeight = 50;
    OTPFieldData.fieldWidth = 50;
    OTPFieldData.borderWidth = 1;
    OTPFieldData.fieldMiddleSpace = 10;
    OTPFieldData.fieldOuterPadding = const EdgeInsets.symmetric(vertical: 0, horizontal: 0);
    OTPFieldData.errorBorderColor = ColorConstants.alert;
    OTPFieldData.errorTextColor = ColorConstants.alert;
  }

  @override
  void dispose() {
    timerProvider.value = 0;
    _timer?.cancel();
    super.dispose();
  }

}

