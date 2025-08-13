// import 'dart:io';
//
// import 'package:desktop_drop/desktop_drop.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_easyloading/flutter_easyloading.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:website_builder/core/common/constants/api_constants.dart';
// import 'package:website_builder/core/common/constants/constants.dart';
// import 'package:website_builder/core/r_widgets/r_column.dart';
// import 'package:website_builder/core/r_widgets/r_container.dart';
// import 'package:website_builder/core/r_widgets/r_row.dart';
// import 'package:website_builder/core/r_widgets/r_svgicon.dart';
// import 'package:website_builder/core/r_widgets/r_text.dart';
// import 'package:website_builder/features/select_template/home_screen_main/view/settings/members.dart';
// import 'package:website_builder/features/select_template/settings/bloc/setting_bloc.dart';
// import 'package:website_builder/features/select_template/settings/bloc/setting_event.dart';
// import 'package:website_builder/features/select_template/settings/bloc/setting_state.dart';
// import 'package:website_builder/features/theme/data.dart';
// import 'package:website_builder/hive_db_provider.dart';
//
// class ProfileAccount extends StatefulWidget {
//   const ProfileAccount({super.key});
//
//   @override
//   State<ProfileAccount> createState() => _ProfileAccountState();
// }
//
// class _ProfileAccountState extends State<ProfileAccount> {
//   GetSettingBloc? settingBloc;
//   var headers, token, userId, prj, email, password, userName;
//
//   ValueNotifier<bool> isAddMember = ValueNotifier<bool>(false);
//   final TextEditingController _nameTextController = TextEditingController();
//   final TextEditingController _emailTextController = TextEditingController();
//   bool isNameErrorShow = false;
//   bool isEmailErrorShow = false;
//   final TextEditingController _editNameTextController = TextEditingController();bool isEditNameErrorShow = false;
//   bool isEditEmailErrorShow = false;
//   bool isEditPasswordErrorShow = false;
//   bool isConfirmPasswordErrorShow = false;
//   String otpValue = "0";
//   bool isEditAccount = false;
//   XFile? imageFile;
//   String? imageName;
//   double? imageHeight;
//   double? imageWidth;
//   double? fileSize;
//   String? fileUnit;
//   bool _dragging = false;
//   bool isUploadClick = true;
//   String? keyImageUrl;
//
//   @override
//   void initState() {
//     retrieveHiveData();
//     super.initState();
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       child: SingleChildScrollView(
//         child: RColumn(
//           children: [
//             Row(
//               children: [
//                 RColumn(
//                   children: [
//                     RText(
//                       text: 'Personal info',
//                       style: TextStyleTypography.typoSemiBoldStyle18.copyWith(
//                         color: AppThemes.getIconColor(),
//                       ),
//                     ),
//                     RText(
//                       text: 'Update your photo and personal details here.',
//                       style: TextStyleTypography.typoNormalStyle14,
//                       color: AppThemes.getTabTextColor(),
//                     ),
//                   ],
//                 ),
//                 const Spacer(),
//                 _commonButton(
//                     onTap: () {
//                       setState(() {
//                         retrieveHiveData();
//                         isEditAccount = true;
//                       });
//                     },
//                     iconName: "pencil", text: "Edit"
//                 ),
//               ],
//             ),
//             const SizedBox(
//               height: 45,
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 RColumn(
//                   children: [
//                     ClipOval(
//                       child: keyImageUrl == null || keyImageUrl == ""
//                           ? userName == null || userName == ""
//                               ? Image.network(
//                                   Constants.imagePlaceHolder,
//                                   width: 64.0,
//                                   height: 64.0,
//                                   fit: BoxFit.cover,
//                                 )
//                               : RContainer(
//                                   width: 64.0,
//                                   height: 64.0,
//                                   bgColor: ColorConstants.primaryColor1,
//                                   child: Center(
//                                       child: RText(
//                                           style: TextStyleTypography
//                                               .typoBoldStyle18,
//                                           color: ColorConstants.white,
//                                           text:
//                                               userName == null || userName == ""
//                                                   ? ""
//                                                   : userName[0])),
//                                 )
//                           : Image.network(
//                               "${Urls.IMAGE_URL}$keyImageUrl",
//                               width: 64.0,
//                               height: 64.0,
//                               fit: BoxFit.cover,
//                             ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(
//                   width: 15,
//                 ),
//                 RColumn(
//                   children: [
//                     RText(
//                       text: 'Your photo',
//                       style: TextStyleTypography.typoMediumStyle14,
//                       color: AppThemes.getIconColor(),
//                     ),
//                     RText(
//                       text: 'PNG, JPG or GIF (max. 800x400px)',
//                       style: TextStyleTypography.typoNormalStyle12,
//                       color: AppThemes.getShadowColor(),
//                     ),
//                   ],
//                 ),
//                 Spacer(),
//                 BlocConsumer<GetSettingBloc, SettingState>(
//                   listener: (context, state) {
//                     if (state is ProfileImageLoadingState) {
//                       EasyLoading.show();
//                       isUploadClick = false;
//                     } else {
//                       EasyLoading.dismiss();
//                       isUploadClick = true;
//                     }
//
//                     if (state is ProfileImageSuccessState) {
//                       HiveDBService()
//                           .hiveSetString("profileImage", state.imageUrl);
//                       retrieveHiveData();
//
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(
//                           content: RText(
//                             text: "Image uploaded successfully.",
//                             color: Colors.white,
//                             style: TextStyleTypography.typoNormalStyle14,
//                           ),
//                           backgroundColor: Colors.green,
//                         ),
//                       );
//                     } else if (state is ProfileImageErrorState) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(
//                           content: RText(
//                             text: state.message,
//                             color: Colors.white,
//                             style: TextStyleTypography.typoNormalStyle14,
//                           ),
//                           backgroundColor: Colors.red,
//                         ),
//                       );
//                     }
//                   },
//                   builder: (BuildContext context, SettingState state) {
//                     return DropTarget(
//                       onDragDone: (detail) {
//                         if (detail.files.isNotEmpty) {
//                           try {
//                             if (!mounted) return;
//                             settingBloc!.add(
//                                 EditProfileImageEventForDrop(detail.files));
//                           } catch (e) {
//                             debugPrint("********uploadFilesSelect $e******** ");
//                           }
//                         }
//                       },
//                       onDragEntered: (detail) {
//                         setState(() {
//                           _dragging = true;
//                         });
//                       },
//                       onDragExited: (detail) {
//                         setState(() {
//                           _dragging = false;
//                         });
//                       },
//                       child: RContainer(
//                         height: 33,
//                         width: 177,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.all(Radius.circular(4)),
//                           color: Color(0xFF6B6B6B),
//                           // color: AppThemes.getDividerColor(),
//                         ),
//                         child: RColumn(
//                           paddingTop: 10,
//                           children: [
//                             Align(
//                               alignment: Alignment.bottomCenter,
//                               child: RichText(
//                                 text: TextSpan(
//                                   children: <TextSpan>[
//                                     TextSpan(
//                                       text: 'Upload new picture',
//                                       style: AppThemes.frontStyle12().copyWith(
//                                         fontWeight: FontWeight.w500,
//                                         color: Color(0xFFE6E6E6),
//                                         // color: AppThemes.getIconColor(),
//                                       ),
//                                       recognizer: TapGestureRecognizer()
//                                         ..onTap = () async {
//                                           if (isUploadClick) {
//                                             (!kIsWeb && Platform.isIOS)
//                                                 ? _showActionSheet(context)
//                                                 : _pickFiles();
//                                           }
//                                         },
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//                 const SizedBox(
//                   width: 6,
//                 ),
//                 commonButton(
//                   text: "Delete",
//                   height: 33,
//                   width: 73,
//                   borderColor: AppThemes.getDividerColor(),
//                   hasBorder: false,
//                   foregroundColor: ColorConstants.white,
//                   backgroundColor: ColorConstants.redRemoveButton,
//                 ),
//               ],
//             ),
//             const SizedBox(
//               height: 41,
//             ),
//             Divider(
//               color: AppThemes.getDividerColor(),
//               height: 1,
//             ),
//             const SizedBox(
//               height: 41,
//             ),
//             SizedBox(
//               width: MediaQuery.of(context).size.width,
//               child: RRow(
//                 children: [
//                   Expanded(
//                     flex: 50,
//                     child: RColumn(
//                       children: [
//                         RText(
//                           text: 'Name',
//                           style: TextStyleTypography.typoMediumStyle14,
//                           color: AppThemes.getTabTextColor(),
//                         ),
//                         const SizedBox(
//                           height: 10,
//                         ),
//                         RContainer(
//                           paddingTop: 10,
//                           paddingBottom: 10,
//                           paddingLeft: 14,
//                           paddingRight: 14,
//                           decoration: BoxDecoration(
//                             color: AppThemes.getBackgroundColor(),
//                             borderRadius: BorderRadius.circular(4),
//                           ),
//                           child: Row(
//                             children: [
//                               RText(
//                                 text: _nameTextController.text,
//                                 style: TextStyleTypography.typoNormalStyle14,
//                                 color: AppThemes.getIconColor(),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(
//                     width: 20,
//                   ),
//                   Expanded(
//                     flex: 50,
//                     child: RColumn(
//                       children: [
//                         RText(
//                           text: 'Email address',
//                           style: TextStyleTypography.typoMediumStyle14,
//                           color: AppThemes.getTabTextColor(),
//                         ),
//                         const SizedBox(
//                           height: 10,
//                         ),
//                         RContainer(
//                           paddingTop: 10,
//                           paddingBottom: 10,
//                           paddingLeft: 14,
//                           paddingRight: 14,
//                           decoration: BoxDecoration(
//                             color: AppThemes.getBackgroundColor(),
//                             borderRadius: BorderRadius.circular(4),
//                           ),
//                           child: Row(
//                             children: [
//                               RText(
//                                 text: 'olivia@untitledui.com',
//                                 // text: _emailTextController.text,
//                                 style: TextStyleTypography.typoNormalStyle14,
//                                 color: AppThemes.getIconColor(),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(
//               height: 41,
//             ),
//             SizedBox(
//               width: MediaQuery.of(context).size.width,
//               child: RRow(
//                 children: [
//                   Expanded(
//                     flex: 50,
//                     child: RColumn(
//                       children: [
//                         RColumn(
//                           children: [
//                             RText(
//                               text: 'Password',
//                               style: TextStyleTypography.typoMediumStyle14,
//                               color: AppThemes.getIconColor(),
//                             ),
//                             SizedBox(
//                               width: 220,
//                               child: RText(
//                                 text:
//                                     'Set a unique password to protect your account!',
//                                 style: TextStyleTypography.typoNormalStyle12,
//                                 color: AppThemes.getShadowColor(),
//                               ),
//                             ),
//                           ],
//                         ),
//                         SizedBox(
//                           height: 26,
//                         ),
//                         RContainer(
//                           height: 44.0,
//                           width: 360.0,
//                           decoration: BoxDecoration(
//                             color: AppThemes.getCardColor(),
//                             borderRadius: BorderRadius.circular(4),
//                             border: Border.all(
//                               width: 1,
//                               color: AppThemes.getShadowColor(),
//                             ),
//                           ),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               RText(
//                                 text: 'Set Password',
//                                 style: TextStyleTypography.typoNormalStyle14,
//                                 color: AppThemes.getIconColor(),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(
//                     width: 20,
//                   ),
//                   Expanded(
//                     flex: 50,
//                     child: RColumn(
//                       children: [
//                         RColumn(
//                           children: [
//                             RText(
//                               text: 'Account Linked',
//                               style: TextStyleTypography.typoMediumStyle14,
//                               color: AppThemes.getIconColor(),
//                             ),
//                             SizedBox(
//                               width: 280,
//                               child: RText(
//                                 text:
//                                     'Your account is linked to Google. You can log into CMS Designer with Google.',
//                                 style: TextStyleTypography.typoNormalStyle12,
//                                 color: AppThemes.getShadowColor(),
//                               ),
//                             ),
//                           ],
//                         ),
//                         SizedBox(
//                           height: 26,
//                         ),
//                         RContainer(
//                           height: 44.0,
//                           width: 360.0,
//                           decoration: BoxDecoration(
//                             color: AppThemes.getCardColor(),
//                             borderRadius: BorderRadius.circular(4),
//                             border: Border.all(
//                               width: 1,
//                               color: AppThemes.getShadowColor(),
//                             ),
//                           ),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               Align(
//                                 alignment: Alignment.center,
//                                 child: RSVGIcon(
//                                   imageName: "google_icon",
//                                   imagePath: "svg",
//                                   height: 24.0,
//                                   width: 24.0,
//                                   removeImageColor: true,
//                                 ),
//                               ),
//                               const SizedBox(
//                                 width: 5,
//                               ),
//                               RText(
//                                 text: 'Google',
//                                 style: TextStyleTypography.typoNormalStyle14,
//                                 color: AppThemes.getIconColor(),
//                               ),
//                             ],
//                           ),
//                         ),
//               ],
//             ),
//
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   void _pickFiles() async {
//     //_resetState();
//     try {
//       List<PlatformFile>? _paths = (await FilePicker.platform.pickFiles(
//         type: FileType.any,
//         allowMultiple: false,
//       ))
//           ?.files;
//
//       if (_paths != null) {
//         if (!mounted) return;
//         if (_paths.length > 0) {
//           settingBloc!.add(EditProfileImageEvent(_paths));
//         }
//       }
//     } on PlatformException catch (e) {
//       //debugPrint('Unsupported operation' + e.toString());
//     } catch (e) {
//       //debugPrint(e.toString());
//     }
//   }
//
//   getMediaFromGallery() async {
//     try {
//       List<XFile> _paths = [];
//       final ImagePicker picker = ImagePicker();
//       final XFile? media = await picker.pickMedia(
//         maxWidth: 1800,
//         maxHeight: 1800,
//         imageQuality: 100,
//         requestFullMetadata: true,
//       );
//
//       if (media != null) {
//         if (!mounted) return;
//         if (media.path.isNotEmpty) {
//           XFile mediaFile = XFile(media!.path);
//           _paths.add(mediaFile);
//         }
//
//         if (_paths != null) {
//           if (!mounted) return;
//           if (_paths.length > 0) {
//             settingBloc!.add(EditProfileImageEventForIOS(_paths));
//           }
//         }
//       }
//     } catch (e) {
//       debugPrint(e.toString());
//     }
//   }
//
//   Future<void> _showActionSheet(BuildContext context) async {
//     print("_showActionSheet");
//     await showCupertinoModalPopup<void>(
//       context: context,
//       builder: (BuildContext context) => CupertinoActionSheet(
//         //title: const Text('Title'),
//         //message: const Text('Message'),
//         actions: <CupertinoActionSheetAction>[
//           CupertinoActionSheetAction(
//             /// This parameter indicates the action would be a default
//             //isDefaultAction: true,
//             onPressed: () {
//               getMediaFromGallery();
//               //   Navigator.pop(context);
//             },
//             child: const Text('Photo & Video Library'),
//           ),
//           CupertinoActionSheetAction(
//             onPressed: () {
//               _pickFiles();
//               //  Navigator.pop(context);
//             },
//             child: const Text('Document'),
//           ),
//           CupertinoActionSheetAction(
//             isDestructiveAction: true,
//             onPressed: () {
//               Navigator.pop(context);
//             },
//             child: const Text('Cancel'),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Future<void> retrieveHiveData() async {
//     headers = await HiveDBService().hiveGetObject("headers");
//     token = await HiveDBService().hiveGetString("token");
//     userId = await HiveDBService().hiveGetString("userId");
//     userName = await HiveDBService().hiveGetString("userName");
//     prj = await HiveDBService().hiveGetString("prj");
//     email = await HiveDBService().hiveGetString("email");
//     password = await HiveDBService().hiveGetString("password");
//     keyImageUrl = await HiveDBService().hiveGetString("profileImage");
//     _nameTextController.text = userName ?? "";
//     _emailTextController.text = email;
//     _editNameTextController.text = userName ?? "";
//
//     // print("Headers: $headers");
//     // print("Token: $token");
//     // print("User ID: $userId");
//     // print("Project: $prj");
//     // print("Email: $email");
//     // print("Password: $password");
//     setState(() {});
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
//           borderRadius: BorderRadius.circular(8),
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