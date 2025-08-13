// import 'package:flutter/material.dart';
// import 'package:website_builder/core/common/common_functions.dart';
// import 'package:website_builder/core/common/constants/constants.dart';
// import 'package:website_builder/core/r_widgets/q_otp/otp_Widget.dart';
// import 'package:website_builder/core/r_widgets/r_checkBox.dart';
// import 'package:website_builder/core/r_widgets/r_column.dart';
// import 'package:website_builder/core/r_widgets/r_container.dart';
// import 'package:website_builder/core/r_widgets/r_input_text.dart';
// import 'package:website_builder/core/r_widgets/r_row.dart';
// import 'package:website_builder/core/r_widgets/r_svgicon.dart';
// import 'package:website_builder/core/r_widgets/r_text.dart';
// import 'package:website_builder/features/theme/data.dart';
//
// class ProfileNotifications extends StatefulWidget {
//   const ProfileNotifications({super.key});
//
//   @override
//   State<ProfileNotifications> createState() => _ProfileNotificationsState();
// }
//
// class _ProfileNotificationsState extends State<ProfileNotifications> {
//   static final _notificationEmailFormKey = GlobalKey<FormState>();
//   final _addEmailFieldKey = GlobalKey<FormFieldState>();
//   final _addMobileFieldKey = GlobalKey<FormFieldState>();
//   final TextEditingController _addEmailTextController = TextEditingController();
//   bool isNotiEmailErrorShow = false;
//   String emailOtpValue = "0";
//   bool emailCheckColumn1 = false;
//   bool emailCheckColumn2 = false;
//   bool emailCheckColumn3 = false;
//
//   bool smsCheckColumn1 = false;
//   bool smsCheckColumn2 = false;
//   bool smsCheckColumn3 = false;
//   bool pushCheckColumn1 = false;
//   bool pushCheckColumn2 = false;
//   bool pushCheckColumn3 = false;
//
//   static final _notificationMobileFormKey = GlobalKey<FormState>();
//   final TextEditingController _addNumberTextController = TextEditingController();
//   bool isnotiMobileErrorShow = false;
//   String mobileOtpValue = "0";
//
//   @override
//   Widget build(BuildContext context) {
//     OTPFieldData.mainAxisAlignment=MainAxisAlignment.start;
//     OTPFieldData.activeFillColor=ColorConstants.white;
//     OTPFieldData.inactiveFillColor=ColorConstants.white;
//     OTPFieldData.disabledColor = ColorConstants.white;
//     OTPFieldData.activeFillColor = ColorConstants.white;
//     OTPFieldData.selectedFillColor = ColorConstants.white;
//     OTPFieldData.inactiveFillColor = ColorConstants.white;
//     OTPFieldData.textColor = ColorConstants.gray900;
//     OTPFieldData.textStyle =TextStyleTypography.typoNormalStyle14;
//     OTPFieldData.borderRadius = BorderRadius.circular(4);
//     OTPFieldData.fieldHeight = 44;
//     OTPFieldData.fieldWidth = 44;
//     OTPFieldData.borderWidth = 1;
//     OTPFieldData.fieldMiddleSpace = 10;
//     OTPFieldData.fieldOuterPadding = const EdgeInsets.symmetric(vertical: 0, horizontal: 0);
//     OTPFieldData.errorBorderColor = ColorConstants.alert;
//     OTPFieldData.errorTextColor = ColorConstants.alert;
//     return SingleChildScrollView(
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10),
//         child: RColumn(
//           children: [
//             RRow(
//               children: [
//                 RColumn(
//                   children: [
//                     RText(
//                       text: 'Notification Settings',
//                       style: TextStyleTypography.typoSemiBoldStyle18,
//                       color: AppThemes.getIconColor(),
//                     ),
//                     RText(
//                       text:
//                           'Select your preferences for receiving notifications via email, SMS, and push notifications.',
//                       style: TextStyleTypography.typoNormalStyle14,
//                       color: AppThemes.getTabTextColor(),
//                     ),
//                   ],
//                 ),
//                 Spacer(),
//                 SizedBox(
//                   width: 114,
//                   height: 31,
//                   child: _commonButton(text: "Save Changes"),
//                 ),
//               ],
//             ),
//             const SizedBox(
//               height: 34,
//             ),
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Expanded(
//                   flex: 50,
//                   child: RColumn(
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           RSVGIcon(
//                             imageName: "email_notification",
//                             imagePath: "svg",
//                             height: 57.0,
//                             width: 57.0,
//                             color: AppThemes.getTabTextColor(),
//                           ),
//                           const SizedBox(
//                             width: 12,
//                           ),
//                           Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const SizedBox(
//                                 height: 8,
//                               ),
//                               RText(
//                                 text: 'Email Notifications',
//                                 style: TextStyleTypography.typoMediumStyle14,
//                                 color: AppThemes.getIconColor(),
//                               ),
//                               RText(
//                                 text: 'olivia@example.com',
//                                 style: TextStyleTypography.typoNormalStyle12
//                                     .copyWith(
//                                   color: AppThemes.getTabTextColor(),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                       const SizedBox(
//                         height: 16,
//                       ),
//                       SizedBox(
//                         width: 109,
//                         height: 31,
//                         child:
//                             _commonButton(text: "Add Email", iconName: "plus"),
//                       ),
//                       const SizedBox(
//                         height: 15,
//                       ),
//                       Visibility(
//                         visible: false,
//                         child: Form(
//                           key: _notificationEmailFormKey,
//                           child: RColumn(
//                             alignment: Alignment.topLeft,
//                             children: [
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     flex: 90,
//                                     child: Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.start,
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.center,
//                                       children: [
//                                         RSVGIcon(
//                                           imageName: "email_notification",
//                                           imagePath: "svg",
//                                           height: 57.0,
//                                           width: 57.0,
//                                           color: AppThemes.getTabTextColor(),
//                                         ),
//                                         const SizedBox(
//                                           width: 8,
//                                         ),
//                                         RText(
//                                           text: 'olivia@example.com',
//                                           style: TextStyleTypography
//                                               .typoNormalStyle14
//                                               .copyWith(
//                                             color: AppThemes.getTabTextColor(),
//                                           ),
//                                         ),
//                                         const SizedBox(
//                                           width: 8,
//                                         ),
//                                         RText(
//                                           text: 'Edit',
//                                           style: TextStyleTypography
//                                               .typoNormalStyle12
//                                               .copyWith(
//                                                   color: ColorConstants
//                                                       .information0,
//                                                   fontWeight: FontWeight.w600),
//                                         ),
//                                         const Spacer(),
//                                         RText(
//                                           text: '00:34',
//                                           style: TextStyleTypography
//                                               .typoNormalStyle16
//                                               .copyWith(
//                                                   color: AppThemes
//                                                       .getTabTextColor(),
//                                                   fontWeight: FontWeight.w600),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   Expanded(flex: 10, child: Container())
//                                 ],
//                               ),
//                               const SizedBox(
//                                 height: 15,
//                               ),
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     flex: 90,
//                                     child: RInputText(
//                                       key: _addEmailFieldKey,
//                                       labelText: '',
//                                       controller: _addEmailTextController,
//                                       isEndContainerShow: true,
//                                       prefixBoxContraints: const BoxConstraints(
//                                         minWidth: 20,
//                                         minHeight: 20,
//                                       ),
//                                       horizontalGap: 20,
//                                       height: !isNotiEmailErrorShow ? 44 : 64,
//                                       borderWidth: 1,
//                                       borderType: BorderType.Default,
//                                       width: double.infinity,
//                                       textColor: AppThemes.getTabTextColor(),
//                                       color: AppThemes.getTabTextColor(),
//                                       errorMessage: "Please enter the Email Id",
//                                       contentPadding: const EdgeInsets.only(
//                                           left: 14.0,
//                                           top: 10.0,
//                                           right: 14,
//                                           bottom: 10),
//                                       enabled: true,
//                                       cursorColor: AppThemes.getTabTextColor(),
//                                       bgColor: isNotiEmailErrorShow
//                                           ? ColorConstants.transparent
//                                           : AppThemes.getBackgroundColor(),
//                                       hintTextColor:
//                                           AppThemes.getTabTextColor(),
//                                       hintTextString: 'example@mail.com',
//                                       fontSize: 14,
//                                       verticalGap: 14,
//                                       focusColor: AppThemes.getTabTextColor(),
//                                       cornerRadius: 4,
//                                       borderColor: AppThemes.getTabTextColor(),
//                                       fontWeight: FontWeight.w400,
//                                       inputType: InputType.Email,
//                                       isDropDownShow: false,
//                                       inputTextSuffixShow: false,
//                                       isValidationRequired: true,
//                                       onEditingComplete: () {},
//                                       onValued: (val) {},
//                                     ),
//                                   ),
//                                   Expanded(flex: 10, child: Container())
//                                 ],
//                               ),
//                               const SizedBox(
//                                 height: 15,
//                               ),
//                               Visibility(
//                                 visible: true,
//                                 child: SizedBox(
//                                   width: 100,
//                                   child: _commonButton(
//                                     text: "Send OTP",
//                                     onTap: () {
//                                       if (isFieldInvalid(_addEmailFieldKey)) {
//                                         setState(() {
//                                           isNotiEmailErrorShow = true;
//                                         });
//                                       }
//                                       if (_notificationEmailFormKey
//                                           .currentState!
//                                           .validate()) {
//                                         setState(() {
//                                           isNotiEmailErrorShow = false;
//                                         });
//                                       }
//                                     },
//                                   ),
//                                 ),
//                               ),
//                               Visibility(
//                                 visible: true,
//                                 child: Column(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     const SizedBox(
//                                       height: 15,
//                                     ),
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.start,
//                                       children: [
//                                         Expanded(
//                                           flex: 90,
//                                           child: Align(
//                                             alignment: Alignment.centerLeft,
//                                             child: ROtpTextField(
//                                               appContext: context,
//                                               onChanged: (value) {},
//                                               onCompleted: (value) {
//                                                 emailOtpValue = value;
//                                               },
//                                               length: 6,
//                                               //isValid: widget.isValid,
//                                             ),
//                                           ),
//                                         ),
//                                         Expanded(flex: 10, child: Container())
//                                       ],
//                                     ),
//                                     const SizedBox(
//                                       height: 10,
//                                     ),
//                                     Row(
//                                       children: [
//                                         Expanded(
//                                           flex: 90,
//                                           child: Row(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.start,
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.start,
//                                             children: [
//                                               RText(
//                                                 text: 'Don’t get the code?',
//                                                 style: TextStyleTypography
//                                                     .typoNormalStyle14
//                                                     .copyWith(
//                                                         color: AppThemes
//                                                             .getIconColor(),
//                                                         fontWeight:
//                                                             FontWeight.w700),
//                                               ),
//                                               const SizedBox(
//                                                 width: 4,
//                                               ),
//                                               RText(
//                                                 text: 'Resend It',
//                                                 style: TextStyleTypography
//                                                     .typoNormalStyle14
//                                                     .copyWith(
//                                                         color: ColorConstants
//                                                             .information0,
//                                                         fontWeight:
//                                                             FontWeight.w600),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                         Expanded(flex: 10, child: Container())
//                                       ],
//                                     ),
//                                     const SizedBox(
//                                       height: 10,
//                                     ),
//                                     SizedBox(
//                                       width: 109,
//                                       child: _commonButton(
//                                           text: "Verify OTP",
//                                           onTap: () {
//                                             setState(() {
//                                               if (emailOtpValue.length == 6) {
//                                                 setState(() {});
//                                               } else {
//                                                 ScaffoldMessenger.of(context)
//                                                     .showSnackBar(
//                                                   SnackBar(
//                                                     content: RText(
//                                                         text:
//                                                             "Please fill the otp field.",
//                                                         color: Colors.white,
//                                                         style: TextStyleTypography
//                                                             .typoNormalStyle14),
//                                                     backgroundColor: Colors.red,
//                                                   ),
//                                                 );
//                                               }
//                                             });
//                                           }),
//                                     ),
//                                   ],
//                                 ),
//                               )
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Expanded(
//                   flex: 50,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                         Row(
//                           children: [
//                             _commonCheckBox(
//                                 value: emailCheckColumn1,
//                                 onChanged: (value) {
//                                   setState(() {
//                                     emailCheckColumn1 = !emailCheckColumn1;
//                                   });
//                                 }),
//                             const SizedBox(
//                               width: 10,
//                             ),
//                             RText(
//                                 text: 'Receive all notifications via email',
//                                 style: TextStyleTypography.typoNormalStyle14,
//                             color: AppThemes.getIconColor(),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(
//                           height: 22,
//                         ),
//                         Row(
//                           children: [
//                             _commonCheckBox(
//                                 value: emailCheckColumn2,
//                                 onChanged: (value) {
//                                   setState(() {
//                                     emailCheckColumn2 = !emailCheckColumn2;
//                                   });
//                                 }),
//                             const SizedBox(
//                               width: 10,
//                             ),
//                             RText(
//                                 text: 'Receive promotions and special offers',
//                                 style: TextStyleTypography.typoNormalStyle14,
//                             color: AppThemes.getIconColor(),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(
//                           height: 22,
//                         ),
//                         Row(
//                           children: [
//                             _commonCheckBox(
//                                 value: emailCheckColumn3,
//                                 onChanged: (value) {
//                                   setState(() {
//                                     emailCheckColumn3 = !emailCheckColumn3;
//                                   });
//                                 }),
//                             const SizedBox(
//                               width: 10,
//                             ),
//                             RText(
//                                 text: 'Receive updates and newsletters',
//                                 style: TextStyleTypography.typoNormalStyle14,
//                             color: AppThemes.getIconColor(),
//                             ),
//                           ],
//                         ),
//                       ],
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(
//               height: 40,
//             ),
//             Divider(
//               color: AppThemes.getDividerColor(),
//               height: 1,
//             ),
//             const SizedBox(
//               height: 40,
//             ),
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Expanded(
//                     flex: 50,
//                     child: RColumn(
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             RSVGIcon(
//                               imageName: "sms_notification",
//                               imagePath: "svg",
//                               height: 57.0,
//                               width: 57.0,
//                               color: AppThemes.getTabTextColor(),
//                             ),
//                             const SizedBox(
//                               width: 12,
//                             ),
//                             Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 const SizedBox(
//                                   height: 8,
//                                 ),
//                                 RText(
//                                   text: 'SMS Notifications',
//                                   style: TextStyleTypography.typoMediumStyle14,
//                                   color: AppThemes.getIconColor(),
//                                 ),
//                                 RText(
//                               text: '+91 12345678901',
//                               style: TextStyleTypography.typoNormalStyle14
//                                   .copyWith(
//                                 color: AppThemes.getTabTextColor(),
//                               ),
//                             ),
//                               ],
//                             ),
//                           ],
//                         ),
//                         const SizedBox(
//                           height: 16,
//                         ),
//                         SizedBox(
//                           width: 116,
//                           height: 31,
//                           child: _commonButton(
//                               text: "Add Mobile", iconName: "plus"),
//                         ),
//                         const SizedBox(
//                           height: 15,
//                         ),
//                         Visibility(
//                           visible: false,
//                           child: Form(
//                             key: _notificationMobileFormKey,
//                             child: RColumn(
//                               alignment: Alignment.topLeft,
//                               children: [
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     Expanded(
//                                       flex: 90,
//                                       child: Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.start,
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           RSVGIcon(
//                                             imageName: "sms_notification",
//                                             imagePath: "svg",
//                                             height: 57.0,
//                                             width: 57.0,
//                                             color: AppThemes.getTabTextColor(),
//                                           ),
//                                           const SizedBox(
//                                             width: 8,
//                                           ),
//                                           RText(
//                                             text: '+91 12345678901',
//                                             style: TextStyleTypography
//                                                 .typoNormalStyle14
//                                                 .copyWith(
//                                               color:
//                                                   AppThemes.getTabTextColor(),
//                                             ),
//                                           ),
//                                           const SizedBox(
//                                             width: 8,
//                                           ),
//                                           RText(
//                                             text: 'Edit',
//                                             style: TextStyleTypography
//                                                 .typoNormalStyle12
//                                                 .copyWith(
//                                                     color: ColorConstants
//                                                         .information0,
//                                                     fontWeight:
//                                                         FontWeight.w600),
//                                           ),
//                                           const Spacer(),
//                                           RText(
//                                             text: '00:34',
//                                             style: TextStyleTypography
//                                                 .typoNormalStyle16
//                                                 .copyWith(
//                                                     color: AppThemes
//                                                         .getTabTextColor(),
//                                                     fontWeight:
//                                                         FontWeight.w600),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                     Expanded(flex: 10, child: Container())
//                                   ],
//                                 ),
//                                 const SizedBox(
//                                   height: 15,
//                                 ),
//                                 Row(
//                                   children: [
//                                     Expanded(
//                                       flex: 90,
//                                       child: RInputText(
//                                         key: _addMobileFieldKey,
//                                         labelText: '',
//                                         controller: _addNumberTextController,
//                                         isEndContainerShow: true,
//                                         horizontalGap: 20,
//                                         height:
//                                             !isnotiMobileErrorShow ? 44 : 64,
//                                         borderWidth: 1,
//                                         borderType: BorderType.Default,
//                                         width: double.infinity,
//                                         textColor: AppThemes.getTabTextColor(),
//                                         color: AppThemes.getTabTextColor(),
//                                         errorMessage:
//                                             "Please enter the mobile number",
//                                         contentPadding: const EdgeInsets.only(
//                                             left: 14.0,
//                                             top: 10.0,
//                                             right: 14,
//                                             bottom: 10),
//                                         enabled: true,
//                                         cursorColor:
//                                             AppThemes.getTabTextColor(),
//                                         bgColor: isnotiMobileErrorShow
//                                             ? ColorConstants.transparent
//                                             : AppThemes.getBackgroundColor(),
//                                         hintTextColor:
//                                             AppThemes.getTabTextColor(),
//                                         hintTextString: '+91 12345678901',
//                                         fontSize: 14,
//                                         verticalGap: 14,
//                                         focusColor: AppThemes.getTabTextColor(),
//                                         cornerRadius: 4,
//                                         borderColor:
//                                             AppThemes.getTabTextColor(),
//                                         fontWeight: FontWeight.w400,
//                                         inputType: InputType.Number,
//                                         isDropDownShow: false,
//                                         inputTextSuffixShow: false,
//                                         isValidationRequired: true,
//                                         onEditingComplete: () {},
//                                         onValued: (val) {},
//                                       ),
//                                     ),
//                                     Expanded(flex: 10, child: Container())
//                                   ],
//                                 ),
//                                 const SizedBox(
//                                   height: 15,
//                                 ),
//                                 Visibility(
//                                   visible: true,
//                                   child: SizedBox(
//                                     width: 109,
//                                     child: _commonButton(
//                                         text: "Send OTP",
//                                         onTap: () {
//                                           if (isFieldInvalid(
//                                               _addMobileFieldKey)) {
//                                             setState(() {
//                                               isnotiMobileErrorShow = true;
//                                             });
//                                           }
//                                           if (_notificationMobileFormKey
//                                               .currentState!
//                                               .validate()) {
//                                             setState(() {
//                                               isnotiMobileErrorShow = false;
//                                             });
//                                           }
//                                         }),
//                                   ),
//                                 ),
//                                 Visibility(
//                                   visible: true,
//                                   child: Column(
//                                     mainAxisAlignment: MainAxisAlignment.start,
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       const SizedBox(
//                                         height: 15,
//                                       ),
//                                       Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.start,
//                                         children: [
//                                           Expanded(
//                                             flex: 90,
//                                             child: Align(
//                                               alignment: Alignment.centerLeft,
//                                               child: ROtpTextField(
//                                                 appContext: context,
//                                                 onChanged: (value) {},
//                                                 onCompleted: (value) {
//                                                   mobileOtpValue = value;
//                                                 },
//                                                 length: 6,
//
//                                                 //isValid: widget.isValid,
//                                               ),
//                                             ),
//                                           ),
//                                           Expanded(flex: 10, child: Container())
//                                         ],
//                                       ),
//                                       const SizedBox(
//                                         height: 10,
//                                       ),
//                                       Row(
//                                         children: [
//                                           Expanded(
//                                             flex: 90,
//                                             child: Row(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment.start,
//                                               crossAxisAlignment:
//                                                   CrossAxisAlignment.start,
//                                               children: [
//                                                 RText(
//                                                   text: 'Don’t get the code?',
//                                                   style: TextStyleTypography
//                                                       .typoNormalStyle14
//                                                       .copyWith(
//                                                           color: AppThemes
//                                                               .getIconColor(),
//                                                           fontWeight:
//                                                               FontWeight.w700),
//                                                 ),
//                                                 const SizedBox(
//                                                   width: 4,
//                                                 ),
//                                                 RText(
//                                                   text: 'Resend It',
//                                                   style: TextStyleTypography
//                                                       .typoNormalStyle14
//                                                       .copyWith(
//                                                           color: ColorConstants
//                                                               .information0,
//                                                           fontWeight:
//                                                               FontWeight.w600),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                           Expanded(flex: 10, child: Container())
//                                         ],
//                                       ),
//                                       const SizedBox(
//                                         height: 10,
//                                       ),
//                                       Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.start,
//                                         children: [
//                                           SizedBox(
//                                             width: 109,
//                                             child: _commonButton(
//                                                 text: "Verify OTP",
//                                                 onTap: () {
//                                                   setState(() {
//                                                     if (mobileOtpValue.length ==
//                                                         6) {
//                                                       setState(() {});
//                                                     } else {
//                                                       ScaffoldMessenger.of(
//                                                               context)
//                                                           .showSnackBar(
//                                                         SnackBar(
//                                                           content: RText(
//                                                               text:
//                                                                   "Please fill the otp field.",
//                                                               color:
//                                                                   Colors.white,
//                                                               style: TextStyleTypography
//                                                                   .typoNormalStyle14),
//                                                           backgroundColor:
//                                                               Colors.red,
//                                                         ),
//                                                       );
//                                                     }
//                                                   });
//                                                 }),
//                                           ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 )
//                               ],
//                             ),
//                           ),
//                         ),
//                       ],
//                     )),
//                 Expanded(
//                   flex: 50,
//                     child: RColumn(
//                     children: [
//                         Row(
//                           children: [
//                             _commonCheckBox(
//                                 value: smsCheckColumn1,
//                                 onChanged: (value) {
//                                   setState(() {
//                                     smsCheckColumn1 = !smsCheckColumn1;
//                                   });
//                                 }),
//                             const SizedBox(
//                               width: 10,
//                             ),
//                             RText(
//                                 text: 'Receive all notifications via SMS',
//                                 style: TextStyleTypography.typoNormalStyle14,
//                             color: AppThemes.getIconColor(),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(
//                           height: 22,
//                         ),
//                         Row(
//                           children: [
//                             _commonCheckBox(
//                                 value: smsCheckColumn2,
//                                 onChanged: (value) {
//                                   setState(() {
//                                     smsCheckColumn2 = !smsCheckColumn2;
//                                   });
//                                 }),
//                             const SizedBox(
//                               width: 10,
//                             ),
//                             RText(
//                                 text: 'Receive promotions and special offers',
//                                 style: TextStyleTypography.typoNormalStyle14,
//                             color: AppThemes.getIconColor(),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(
//                           height: 22,
//                         ),
//                         Row(
//                           children: [
//                             _commonCheckBox(
//                                 value: smsCheckColumn3,
//                                 onChanged: (value) {
//                                   setState(() {
//                                     smsCheckColumn3 = !smsCheckColumn3;
//                                   });
//                                 }),
//                             const SizedBox(
//                               width: 10,
//                             ),
//                             RText(
//                                 text: 'Receive updates and newsletters',
//                                 style: TextStyleTypography.typoNormalStyle14,
//                             color: AppThemes.getIconColor(),
//                             ),
//                           ],
//                         ),
//                       ],
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(
//               height: 40,
//             ),
//             Divider(
//               color: AppThemes.getDividerColor(),
//               height: 1,
//             ),
//             const SizedBox(
//               height: 40,
//             ),
//             Row(
//               children: [
//                 RColumn(
//                   children: [
//                     RText(
//                         text: 'Push Notifications',
//                       style: TextStyleTypography.typoMediumStyle18,
//                       color: AppThemes.getIconColor(),
//                     ),
//                     const SizedBox(
//                       height: 22,
//                     ),
//                     Row(
//                       children: [
//                         _commonCheckBox(
//                             value: pushCheckColumn1,
//                             onChanged: (value) {
//                               setState(() {
//                                 pushCheckColumn1 = !pushCheckColumn1;
//                               });
//                             }),
//                         const SizedBox(
//                           width: 10,
//                         ),
//                         RText(
//                             text:
//                                 'Receive all notifications via push notifications',
//                             style: TextStyleTypography.typoNormalStyle14,
//                           color: AppThemes.getIconColor(),
//                         ),
//                         const SizedBox(
//                           width: 62,
//                         ),
//                         _commonCheckBox(
//                             value: pushCheckColumn2,
//                             onChanged: (value) {
//                               setState(() {
//                                 pushCheckColumn2 = !pushCheckColumn2;
//                               });
//                             }),
//                         const SizedBox(
//                           width: 10,
//                         ),
//                         RText(
//                             text: 'Receive promotions and special offers',
//                             style: TextStyleTypography.typoNormalStyle14,
//                           color: AppThemes.getIconColor(),
//                         ),
//                         const SizedBox(
//                           width: 62,
//                         ),
//                         _commonCheckBox(
//                             value: pushCheckColumn3,
//                             onChanged: (value) {
//                               setState(() {
//                                 pushCheckColumn3 = !pushCheckColumn3;
//                               });
//                             }),
//                         const SizedBox(
//                           width: 10,
//                         ),
//                         RText(
//                             text: 'Receive updates and newsletters',
//                             style: TextStyleTypography.typoNormalStyle14,
//                           color: AppThemes.getIconColor(),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _commonCheckBox({required bool value,required  void Function(bool)? onChanged,}){
//     return RCheckBox(
//       value: value,
//       onChanged:onChanged,
//       width: 19,
//       height: 19,
//       border: true,
//       selectionColor: ColorConstants.blue,
//       unSelectionBorderColor: AppThemes.getTabTextColor(),
//       unSelectionColor: ColorConstants.white,
//       selectionTickColor: ColorConstants.white,
//     );
//   }
//
//   Widget _commonButton({void Function()? onTap,String? iconName,required String text ,Color backgroundColor = ColorConstants.information0,Color foregroundColor=ColorConstants.white}){
//    return InkWell(
//       onTap: onTap,
//       child: RContainer(
//         paddingLeft: 16,
//         paddingRight: 16,
//         paddingTop: 8,
//         paddingBottom: 8,
//         alignment: Alignment.center,
//         decoration: BoxDecoration(
//           color: backgroundColor,
//           borderRadius: BorderRadius.circular(4),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             if(iconName!=null)...[
//               RSVGIcon(
//                 imageName: iconName,
//                 imagePath: "svg",
//                 height: 15.0,
//                 width: 15.0,
//                 color: foregroundColor,
//               ),
//               const SizedBox(
//                 width: 5,
//               ),
//             ],
//             RText(
//               text: text,
//               style: TextStyleTypography.typoNormalStyle12.copyWith(
//                 color: foregroundColor,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }