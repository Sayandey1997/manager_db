import 'dart:async';
import 'package:flutter/material.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/auth/ui/auth_common.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/q_otp/otp_Widget.dart';
import 'package:kuick_diagram/r_widget/r_column.dart';
import 'package:kuick_diagram/r_widget/r_common_dialog.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';



class OTPDialogWidget extends StatefulWidget {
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
      child: Container(
      decoration: getLoginDialogDecoration(context),
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 50),
        child: ValueListenableBuilder(
          valueListenable: timerProvider,
          builder: (context,value,child) {
            return RColumn(
              alignment: Alignment.centerLeft,
              children: [
                RColumn(
                  alignment: Alignment.centerLeft,
                  children: [
                    RText(
                      height: 32,
                      alignment: Alignment.centerLeft,
                      text: "Verification Code",
                      color: AppThemes.color9,//Theme.of(context).colorScheme.onPrimary,
                      style: TextStyleTypography.typoNormalStyle24.copyWith(height: 0.06,fontWeight: FontWeight.w600),
                    ),
                    RText(
                      maxLines: 2,
                      text: '${"Don't worry! it happens. Please enter the code sent to"} ${widget.emailText}',
                      color: AppThemes.color8,//Theme.of(context).colorScheme.onPrimary,
                      style: TextStyleTypography.typoNormalStyle16.copyWith(fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                RColumn(
                  alignment: Alignment.center,
                  children: [
                    Builder(
                      builder: (context) {
                        return ROtpTextField(
                          appContext: context,
                          onChanged: (value) {
                            setState(() {
                              otpValue = value;
                            });
                          },
                          onCompleted: (value) {
                            setState(() {
                              if (value.length == widget.otpLength) {
                                widget.onVerifyCodeClick!(otpValue??"");
                              }
                            });
                          },
                          length: widget.otpLength,
                          isValid: widget.isValid,
                        );
                      }
                    ),

                    const SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        HoverBuilder(
                          builder: (isHover) {
                            return CommonButton(
                              height: 44,
                              width: 175,
                              buttonType: ButtonType.outline,
                              borderColor: isHover? AppThemes.color9: AppThemes.color8,
                              color: Colors.transparent,
                              textColor: isHover? AppThemes.color9: AppThemes.color8,
                              text: 'Back',
                              onTap: widget.onBackClick ?? () async{
                                CustomNavigationHelper.router.go(CustomNavigationHelper.forgotPasswordPath,extra: {
                                'emailId':  await HiveDBService().hiveRemGetString(HiveConstants.tempEmail)
                                } );
                              },
                            );
                          }
                        ),
                        const SizedBox( width: 10),
                        HoverBuilder(
                          builder: (isHover) {
                            return CommonButton(
                              height: 44,
                              width: 175,
                              text: 'Verify Code',
                              color: isHover? AppThemes.blueHoverColor: AppThemes.fixColor3
                              ,
                              textColor: AppThemes.fixColor1,
                              onTap: (){
                                if(widget.onVerifyCodeClick!=null) {
                                  widget.onVerifyCodeClick!(otpValue??"");
                                }
                              },
                            );
                          }
                        )
                      ],
                    ),

                    const SizedBox(height: 16),
                    Visibility(
                      visible: widget.isShowResend && timerProvider.value > 0,
                      child: RText(
                        text: formattedTime(timeInSecond: timerProvider.value),
                        style: TextStyleTypography.typoSemiBoldStyle16,
                        color: AppThemes.color9,
                      ),
                    ),
                    SizedBox(height: 30),
                    Visibility(
                      visible: widget.isShowResend,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          RText(
                            text: "Didn’t get the code? ",
                            style: TextStyleTypography.typoMediumStyle14,
                            color: AppThemes.color9,
                          ),
                          InkWell(
                            splashColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            onTap:(timerProvider.value == 0||timerProvider.value<=0)
                                ?() {
                              otpValue = '';
                                  timerProvider.value = 34;
                                widget.onResendCodeClick?.call();
                                  startTimer();
                            }
                            :null,
                            child:Padding(
                              padding: EdgeInsets.all(0),
                              child: HoverBuilder(
                               builder: (isHovered) {
                                 final timerDone = timerProvider.value == 0 || timerProvider.value <= 0;
                                 return Container(
                                     decoration: BoxDecoration(
                                     border: Border(
                                       bottom: BorderSide(
                                         color: timerDone && isHovered
                                             ? AppThemes.blueHoverColor
                                             : Colors.transparent,
                                          ),
                                         ),
                                       ),
                                   child: RText(
                                     text: "Resend It",
                                 style: AppThemes.frontStyle14().copyWith(
                                 color: timerDone
                                 ? (isHovered ? AppThemes.blueHoverColor : AppThemes.infoShade2)
                                     : AppThemes.color8,
                                 ),
                                   )
                                 );
                               }
                               )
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
    );
  }

  void getOtpFieldValueSet() {
      OTPFieldData.mainAxisAlignment=MainAxisAlignment.center;
    /// for fill
    OTPFieldData.activeFillColor=AppThemes.color3;
    OTPFieldData.inactiveFillColor=AppThemes.color3;
    OTPFieldData.selectedFillColor =AppThemes.color3;
    /// for border
    OTPFieldData.selectedColor = AppThemes.color5;//Theme.of(CustomNavigationHelper.rootNavigatorKey.currentState!.context).secondaryHeaderColor;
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
    OTPFieldData.errorBorderColor = AppThemes.errorColor;
    OTPFieldData.errorTextColor = AppThemes.errorColor;
  }

  @override
  void dispose() {
    timerProvider.value = 0;
    _timer?.cancel();
    super.dispose();
  }

}

