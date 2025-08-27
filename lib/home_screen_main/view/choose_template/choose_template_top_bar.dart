// import 'dart:io';
// import 'package:desktop_drop/desktop_drop.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_easyloading/flutter_easyloading.dart';
// import 'package:flutter_locales/flutter_locales.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:website_builder/common/mouse_scroll_behaviour.dart';
// import 'package:website_builder/core/common/commonwidget/theme_switch.dart';
// import 'package:website_builder/core/common/constants/constants.dart';
// import 'package:website_builder/core/r_widgets/r_button.dart';
// import 'package:website_builder/core/r_widgets/r_container.dart';
// import 'package:website_builder/core/r_widgets/r_dropdown.dart';
// import 'package:website_builder/core/r_widgets/r_input_text.dart';
// import 'package:website_builder/core/r_widgets/r_row.dart';
// import 'package:website_builder/core/r_widgets/r_svgicon.dart';
// import 'package:website_builder/core/r_widgets/r_text.dart';
// import 'package:website_builder/features/select_template/home_screen_main/view/notifications/notification.dart';
// import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_bloc.dart';
// import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_event.dart';
// import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_project_bloc/workspace_state.dart';
// import 'package:website_builder/features/select_template/home_screen_main/view/workspace/workspace_widgets/workspace_project_item.dart';
// import 'package:website_builder/features/select_template/settings/bloc/setting_bloc.dart';
// import 'package:website_builder/features/select_template/settings/bloc/setting_event.dart';
// import 'package:website_builder/features/select_template/settings/bloc/setting_state.dart';
// import 'package:website_builder/features/theme/bloc/bloc.dart';
// import 'package:website_builder/features/theme/bloc/event.dart';
// import 'package:website_builder/features/theme/data.dart';
// import 'package:website_builder/hive_db_provider.dart';
//
//
// class ChooseTemplateTopBar extends StatefulWidget implements PreferredSizeWidget {
//   final String path;
//   final TextStyle style;
//   final Color text_color;
//   final double appbar_height;
//
//   final void Function()? onNewProjectTap;
//   final void Function(String)? onSearch;
//   final void Function(String)? onSiteSearch;
//
//   const ChooseTemplateTopBar({
//     super.key,
//     required this.path,
//     required this.style,
//     required this.text_color,
//     required this.appbar_height,
//     this.onNewProjectTap,
//     this.onSearch,
//     this.onSiteSearch,
//   });
//
//   @override
//   State<ChooseTemplateTopBar> createState() => _ChooseTemplateTopBarState();
//
//   @override
//   Size get preferredSize => const Size.fromHeight(66);
// }
//
// class _ChooseTemplateTopBarState extends State<ChooseTemplateTopBar> {
//   List<WorkspaceProjectItem> filteredPosts = [];
//
//   ScrollController appBarController1 = ScrollController();
//   ScrollController appBarController2 = ScrollController();
//   TextEditingController searchController = TextEditingController();
//
//   late ValueNotifier<bool> isSearchVisible;
//   final FocusNode _searchNode = FocusNode();
//   final FocusNode _siteSearchNode = FocusNode();
//   TextEditingController siteSearchController = TextEditingController();
//   late ValueNotifier<bool> isSiteSearchVisible;
//
//   final _createFieldKey = GlobalKey<FormFieldState>();
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _controller = TextEditingController();
//   bool isError = false;
//   GetSettingBloc? settingBloc;
//   bool isUploadClick = true;
//   var headers, token, userId, prj, email, password, userName;
//   bool _dragging = false;
//   String? keyImageUrl;
//   final TextEditingController _nameTextController = TextEditingController();
//   final TextEditingController _emailTextController = TextEditingController();
//   final TextEditingController _editNameTextController = TextEditingController();
//   final workspaceType = [
//     'Personal',
//     'Business',
//     'Enterprise',
//     'Agency',
//     'Other'
//   ];
//   String returnType = 'Personal';
//
//   @override
//   void initState() {
//     isSearchVisible = ValueNotifier(false);
//     isSiteSearchVisible = ValueNotifier(true);
//     // inviteMemberBloc = BlocProvider.of<InviteMemberBloc>(context);
//     // inviteMemberBloc?.add(InviteMemberFetchDataEvent("1"));
//     searchController.addListener(() {
//       if (widget.onSearch != null) {
//         widget.onSearch!(searchController.text);
//       }
//     });
//     siteSearchController.addListener(() {
//       if (widget.onSiteSearch != null) {
//         widget.onSiteSearch!(siteSearchController.text);
//       }
//     });
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       shadowColor: AppThemes.getShadowColor(),
//       color: AppThemes.getBackgroundColor(),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: [
//           Expanded(
//             flex: 6,
//             child: SizedBox(
//               height: 60.0,
//               child: Align(
//                 alignment: Alignment.centerRight,
//                 child: ScrollConfiguration(
//                   behavior: MyCustomScrollBehavior(),
//                   child: SingleChildScrollView(
//                     scrollDirection: Axis.horizontal,
//                     child: Row(
//                       children: [
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(4),
//                           child: ValueListenableBuilder<bool>(
//                               valueListenable: isSearchVisible,
//                               builder: (context, isVisible, child) {
//                                 return RRow(
//                                   children: [
//                                     AnimatedSize(
//                                       duration:
//                                           const Duration(milliseconds: 300),
//                                       child: isVisible
//                                           ? RInputText(
//                                               focusNode: _searchNode,
//                                               labelText: '',
//                                               controller: searchController,
//                                               suffixBoxContraints:
//                                                   const BoxConstraints(
//                                                 minWidth: 24,
//                                                 minHeight: 24,
//                                               ),
//                                               isEndContainerShow: true,
//                                               height: Constants.widgetHeight,
//                                               width: 256,
//                                               textColor: Theme.of(context)
//                                                   .colorScheme
//                                                   .onPrimary,
//                                               color: Theme.of(context)
//                                                   .colorScheme
//                                                   .onPrimary,
//                                               contentPadding:
//                                                   const EdgeInsets.only(
//                                                       left: 14.0,
//                                                       top: 4.0,
//                                                       right: 14,
//                                                       bottom: 4),
//                                               enabled: true,
//                                               cursorColor: Theme.of(context)
//                                                   .colorScheme
//                                                   .onPrimary,
//                                               bgColor: AppThemes.getCardColor(),
//                                               hintTextColor:
//                                                   Theme.of(context).hintColor,
//                                               fontSize: 12,
//                                               verticalGap: 14,
//                                               cornerRadius: 0,
//                                               hintTextString: Locales.string(
//                                                   context, "Search"),
//                                               borderWidth: 0,
//                                               borderColor:
//                                                   AppThemes.getDividerColor(),
//                                               focusColor:
//                                                   AppThemes.getCardColor(),
//                                               fontWeight: FontWeight.w400,
//                                               inputType: InputType.Text,
//                                               isDropDownShow: false,
//                                               inputTextSuffixShow: false,
//                                               onChange:
//                                                   (val) {},
//                                             )
//                                           : const SizedBox(
//                                               height: 32,
//                                             ),
//                                     ),
//                                     GestureDetector(
//                                       onTap: () {
//                                         isSearchVisible.value =
//                                             !isSearchVisible.value;
//                                         searchController.clear();
//                                         _searchNode.requestFocus();
//                                       },
//                                       child: RContainer(
//                                         width: 36,
//                                         height: 31,
//                                         bgColor: AppThemes.getCardColor(),
//                                         borderRadius: 0,
//                                         padding: isSearchVisible.value ? 10 : 8,
//                                         child: RSVGIcon(
//                                           // imageName: "icon_search",
//                                           imageName: isSearchVisible.value
//                                               ? "cross"
//                                               : "icon_search",
//                                           // imagePath: "icon",
//                                           imagePath: isSearchVisible.value
//                                               ? "svg"
//                                               : "icon",
//
//                                           height: 26.0,
//                                           width: 26.0,
//                                           color: AppThemes.getTextIconColor(),
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 );
//                               }),
//                         ),
//                         const SizedBox(
//                           width: 10.0,
//                         ),
//                         GestureDetector(
//                           onTap: () {
//                             showDialog(
//                               context: context,
//                               builder: (BuildContext context) {
//                                 return Stack(
//                                   children: [
//                                     Positioned.fill(
//                                       child: GestureDetector(
//                                         onTap: () {
//                                           Navigator.of(context).pop();
//                                         },
//                                         child: Container(
//                                           color: Colors.black.withOpacity(0.0),
//                                         ),
//                                       ),
//                                     ),
//                                     Positioned(
//                                       top: 35,
//                                       right: 150,
//                                       child: NotificationsPopup(),
//                                     ),
//                                   ],
//                                 );
//                               },
//                             );
//                           },
//                           child: Stack(
//                             children: [
//                               RContainer(
//                                 width: 36,
//                                 height: 31,
//                                 bgColor: AppThemes.getCardColor(),
//                                 borderRadius: 4.0,
//                                 padding: 6,
//                                 child: RSVGIcon(
//                                   imageName: "icon_notification",
//                                   imagePath: "icon",
//                                   height: 17.0,
//                                   width: 17.0,
//                                 ),
//                               ),
//                               Positioned(
//                                 right: 6,
//                                 top: -2,
//                                 child: RContainer(
//                                   padding: 4,
//                                   decoration: const BoxDecoration(
//                                     shape: BoxShape.circle,
//                                     color: ColorConstants.information0,
//                                   ),
//                                   child: RText(
//                                     text: '2',
//                                     style: AppThemes.frontStyle12().copyWith(
//                                         color: ColorConstants.white,
//                                         fontSize: 10),
//                                   ),
//                                 ),
//                               )
//                             ],
//                           ),
//                         ),
//                         const SizedBox(
//                           width: 10.0,
//                         ),
//                         ThemeSwitch(
//                           onToggle: (isOn) {
//                             context.read<ThemeBloc>().add(ToggleThemeEvent());
//                           },
//                           isOn: context.read<ThemeBloc>().state.themeData ==
//                               AppThemes.darkTheme,
//                         ),
//                         const SizedBox(
//                           width: 10.0,
//                         ),
//                         RButton(
//                           onPressed: () {
//                             widget.onNewProjectTap!();
//                           },
//                           text: "New Project",
//                           textStyle: AppThemes.frontStyle12().copyWith(
//                               color: ColorConstants.white,
//                               fontWeight: FontWeight.w400),
//                           height: 40,
//                           width: 114,
//                           bgColor: ColorConstants.information0,
//                           color: Theme.of(context).colorScheme.onPrimary,
//                           borderRadius: 4,
//                         ),
//                         const SizedBox(
//                           width: 24.0,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   void handleSiteSearch(BuildContext context, String value) {
//     context.read<WorkspaceBloc>().add(SearchSitesEvent(value));
//   }
//
//   workSpaceSite() {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return Stack(
//           children: [
//             Positioned.fill(
//               child: GestureDetector(
//                 onTap: () {
//                   Navigator.of(context).pop();
//                 },
//                 child: Container(
//                   color: Colors.black.withOpacity(0.0),
//                 ),
//               ),
//             ),
//             Positioned(
//               top: 60,
//               left: 270,
//               child: Container(
//                 padding: EdgeInsets.symmetric(horizontal: 21, vertical: 25),
//                 height: 323,
//                 width: 376,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(4),
//                   color: AppThemes.getCardColor(),
//                 ),
//                 child: BlocBuilder<WorkspaceBloc, WorkspaceState>(
//                   builder: (context, state) {
//                     if (state.isLoading) {
//                       return const Center(child: CircularProgressIndicator());
//                     } else if (!state.isLoading) {
//                       return Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(4),
//                             child: ValueListenableBuilder<bool>(
//                                 valueListenable: isSiteSearchVisible,
//                                 builder: (context, isVisible, child) {
//                                   return RRow(
//                                     children: [
//                                       AnimatedSize(
//                                         duration:
//                                             const Duration(milliseconds: 300),
//                                         child: isVisible
//                                             ? Container(
//                                                 height: 40,
//                                                 decoration: BoxDecoration(
//                                                   border: Border.all(
//                                                     color: AppThemes
//                                                         .getTabTextColor(),
//                                                     width: 1,
//                                                   ),
//                                                   borderRadius:
//                                                       BorderRadius.circular(4),
//                                                   color:
//                                                       AppThemes.getCardColor(),
//                                                 ),
//                                                 child: ClipRRect(
//                                                   borderRadius:
//                                                       BorderRadius.circular(4),
//                                                   child: RInputText(
//                                                     isSetting: true,
//                                                     focusNode: _siteSearchNode,
//                                                     labelText: '',
//                                                     controller:
//                                                         siteSearchController,
//                                                     suffixBoxContraints:
//                                                         const BoxConstraints(
//                                                       minWidth: 24,
//                                                       minHeight: 31,
//                                                     ),
//                                                     isEndContainerShow: true,
//                                                     height: 31,
//                                                     width: 323,
//                                                     textColor: Theme.of(context)
//                                                         .colorScheme
//                                                         .onPrimary,
//                                                     color: Theme.of(context)
//                                                         .colorScheme
//                                                         .onPrimary,
//                                                     contentPadding:
//                                                         const EdgeInsets.only(
//                                                             left: 14.0,
//                                                             top: 14.0,
//                                                             right: 14,
//                                                             bottom: 14),
//                                                     enabled: true,
//                                                     cursorColor:
//                                                         Theme.of(context)
//                                                             .colorScheme
//                                                             .onPrimary,
//                                                     bgColor: AppThemes
//                                                         .getCardColor(),
//                                                     hintTextColor: AppThemes
//                                                         .getTabTextColor(),
//                                                     fontSize: 14,
//                                                     verticalGap: 14,
//                                                     cornerRadius: 0,
//                                                     hintTextString:
//                                                         "Search site names...",
//                                                     borderWidth: 0,
//                                                     borderColor: ColorConstants
//                                                         .transparent,
//                                                     focusColor: AppThemes
//                                                         .getCardColor(),
//                                                     fontWeight: FontWeight.w400,
//                                                     inputType: InputType.Text,
//                                                     isDropDownShow: false,
//                                                     inputTextSuffixShow: false,
//                                                     onChange: (val) {},
//                                                     suffixIcon: Padding(
//                                                       padding: const EdgeInsets
//                                                           .symmetric(
//                                                           horizontal: 8.0),
//                                                       child: GestureDetector(
//                                                         onTap: () {
//                                                           setState(() {
//                                                             if (widget
//                                                                     .onSiteSearch !=
//                                                                 null) {
//                                                               widget.onSiteSearch!(
//                                                                   siteSearchController
//                                                                       .text);
//                                                             } else {
//                                                               handleSiteSearch(
//                                                                   context,
//                                                                   siteSearchController
//                                                                       .text);
//                                                             }
//                                                           });
//                                                         },
//                                                         child: RSVGIcon(
//                                                           imageName: 'search',
//                                                           imagePath: 'svg',
//                                                           color: AppThemes
//                                                               .getTabTextColor(),
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                               )
//                                             : const SizedBox(
//                                                 height: 32,
//                                               ),
//                                       ),
//                                     ],
//                                   );
//                                 }),
//                           ),
//                           SizedBox(
//                             height: 24,
//                           ),
//                           Row(
//                             spacing: 22,
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               SizedBox(
//                                 width: 208,
//                                 height: 128,
//                                 child:
//                                     BlocBuilder<WorkspaceBloc, WorkspaceState>(
//                                   builder: (context, state) {
//                                     if (state.isLoading) {
//                                       return const Center(
//                                           child: CircularProgressIndicator());
//                                     } else if (!state.isLoading) {
//                                       return ListView.separated(
//                                         scrollDirection: Axis.horizontal,
//                                         itemCount:
//                                             state.searchList.length,
//                                         itemBuilder: (context, index) {
//                                           return workSpaceProjectItem(
//                                             state.searchList[index].name,
//                                             state.searchList[index].isLast,
//                                           );
//                                         },
//                                         separatorBuilder: (context, index) =>
//                                             const SizedBox(width: 22),
//                                       );
//                                     }
//                                     // else if (state is WorkspaceError) {
//                                     //   return Center(child: Text(state.message));
//                                     // }
//                                     return const Center(
//                                         child: Text(
//                                             "No workspace projects available"));
//                                   },
//                                 ),
//                               ),
//                               workSpaceProjectItem('Create new site', true),
//                             ],
//                           ),
//                           SizedBox(
//                             height: 24,
//                           ),
//                           Divider(
//                             color: AppThemes.getDividerColor(),
//                           ),
//                           SizedBox(
//                             height: 18,
//                           ),
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               GestureDetector(
//                                 onTap: () {
//                                   Navigator.of(context).pop();
//                                 },
//                                 child: Text(
//                                   'Go to all sites',
//                                   style: TextStyle(
//                                     decoration: TextDecoration.underline,
//                                     decorationColor: Color(0xFF77B4F7),
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w400,
//                                     color: Color(0xFF77B4F7),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           )
//                         ],
//                       );
//                     }
//                     // else if (state is WorkspaceError) {
//                     //   return Center(child: Text(state.message));
//                     // }
//                     return const Center(
//                         child: Text("No workspace projects available"));
//                   },
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   workSpaceList() {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return Stack(
//           children: [
//             Positioned.fill(
//               child: GestureDetector(
//                 onTap: () {
//                   Navigator.of(context).pop();
//                 },
//                 child: Container(
//                   color: Colors.black.withOpacity(0.0),
//                 ),
//               ),
//             ),
//             Positioned(
//               top: 60,
//               left: 270,
//               child: Stack(
//                 children: [
//                   Container(
//                     padding: EdgeInsets.symmetric(horizontal: 21, vertical: 21),
//                     height: 236,
//                     width: 310,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(4),
//                       color: AppThemes.getCardColor(),
//                     ),
//                     child: SingleChildScrollView(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         spacing: 10,
//                         children: [
//                           Row(
//                             children: [
//                               Container(
//                                 height: 41,
//                                 width: 42,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(4),
//                                   color: ColorConstants.information0,
//                                 ),
//                                 child: Align(
//                                   alignment: Alignment.center,
//                                   child: Text(
//                                     'JD',
//                                     style: TextStyle(
//                                       color: ColorConstants.white,
//                                       fontWeight: FontWeight.w600,
//                                       fontSize: 14,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(
//                                 width: 12,
//                               ),
//                               Text(
//                                 'John Doe',
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w400,
//                                   color: AppThemes.getIconColor(),
//                                 ),
//                               ),
//                               SizedBox(
//                                 width: 5,
//                               ),
//                               CircleAvatar(
//                                 backgroundColor: ColorConstants.success10,
//                                 radius: 8.5,
//                                 child: CircleAvatar(
//                                   backgroundColor: ColorConstants.success10,
//                                   radius: 5,
//                                   child: RSVGIcon(
//                                     imageName: 'checkmark_2',
//                                     imagePath: 'svg',
//                                     height: 12,
//                                     width: 12,
//                                     color: ColorConstants.white,
//                                   ),
//                                 ),
//                               ),
//                               Spacer(),
//                               GestureDetector(
//                                 onTap: () {
//                                   Navigator.of(context).pop();
//                                 },
//                                 child: RSVGIcon(
//                                   imageName: 'settings',
//                                   imagePath: 'svg',
//                                   height: 18,
//                                   width: 18,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Divider(
//                             color: AppThemes.getDividerColor(),
//                           ),
//                           Row(
//                             children: [
//                               Container(
//                                 height: 41,
//                                 width: 42,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(4),
//                                   color: ColorConstants.information0,
//                                 ),
//                                 child: Align(
//                                   alignment: Alignment.center,
//                                   child: Text(
//                                     'JD',
//                                     style: TextStyle(
//                                       color: ColorConstants.white,
//                                       fontWeight: FontWeight.w600,
//                                       fontSize: 14,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(
//                                 width: 12,
//                               ),
//                               Text(
//                                 'John Doe',
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w400,
//                                   color: AppThemes.getIconColor(),
//                                 ),
//                               ),
//                               SizedBox(
//                                 width: 5,
//                               ),
//                               CircleAvatar(
//                                 backgroundColor: ColorConstants.success10,
//                                 radius: 8.5,
//                                 child: CircleAvatar(
//                                   backgroundColor: ColorConstants.success10,
//                                   radius: 5,
//                                   child: RSVGIcon(
//                                     imageName: 'checkmark_2',
//                                     imagePath: 'svg',
//                                     height: 12,
//                                     width: 12,
//                                     color: ColorConstants.white,
//                                   ),
//                                 ),
//                               ),
//                               Spacer(),
//                               GestureDetector(
//                                 onTap: () {
//                                   Navigator.of(context).pop();
//                                 },
//                                 child: RSVGIcon(
//                                   imageName: 'settings',
//                                   imagePath: 'svg',
//                                   height: 18,
//                                   width: 18,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Divider(
//                             color: AppThemes.getDividerColor(),
//                           ),
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'Have another agency?',
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w400,
//                                   color: AppThemes.getShadowColor(),
//                                 ),
//                               ),
//                               GestureDetector(
//                                 onTap: () {
//                                   Navigator.of(context).pop();
//                                   workSpace();
//                                 },
//                                 child: Text(
//                                   'Create workspace',
//                                   style: TextStyle(
//                                     decoration: TextDecoration.underline,
//                                     decorationColor: Color(0xFF77B4F7),
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w400,
//                                     color: Color(0xFF77B4F7),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           )
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   workSpace() {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return Stack(
//           children: [
//             Positioned.fill(
//               child: GestureDetector(
//                 onTap: () {
//                   Navigator.of(context).pop();
//                 },
//                 child: Container(
//                   color: Colors.black.withOpacity(0.0),
//                 ),
//               ),
//             ),
//             Align(
//               child: Stack(
//                 children: [
//                   Container(
//                     padding: EdgeInsets.symmetric(horizontal: 50, vertical: 40),
//                     height: 780,
//                     width: 460,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(4),
//                       color: AppThemes.getCardColor(),
//                     ),
//                     child: SingleChildScrollView(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'Set up your Workspace',
//                             style: TextStyle(
//                               fontSize: 24,
//                               fontWeight: FontWeight.w600,
//                               color: AppThemes.getIconColor(),
//                             ),
//                           ),
//                           SizedBox(
//                             child: Text(
//                               'The workspace allows you to manage all your sites and projects in one place using the same Kuick Studio account.',
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.w400,
//                                 color: AppThemes.getShadowColor(),
//                               ),
//                             ),
//                           ),
//                           SizedBox(
//                             height: 30,
//                           ),
//                           Text(
//                             'Workspace Name*',
//                             style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w400,
//                               color: AppThemes.getIconColor(),
//                             ),
//                           ),
//                           SizedBox(
//                             height: 11,
//                           ),
//                           Form(
//                             key: _formKey,
//                             child: RInputText(
//                               bgColor: AppThemes.getBackgroundColor(),
//                               key: _createFieldKey,
//                               controller: _controller,
//                               // isValidationRequired: widget.isValidationRequired,
//                               borderWidth: 1,
//                               borderColor: AppThemes.getDividerColor(),
//                               hintTextString: 'Enter Workspace Name',
//                               hintStyle: TextStyle(
//                                 fontSize: 12,
//                                 color: AppThemes.getShadowColor(),
//                               ),
//                               contentPadding: const EdgeInsets.only(
//                                   left: 12.0, top: 4.0, right: 12),
//                               cursorColor: ColorConstants.white11,
//                               errorMessage: 'Please enter the workspace name',
//                               fontSize: 14,
//                               focusColor: ColorConstants.white,
//                               inputType: InputType.Text,
//                               cornerRadius: 4,
//                               height: isError ? 44 + 20 : 44,
//                               width: 546,
//                               // customErrorMessage: 'Please enter the project name',
//                               // validator: widget.validate,
//                               isSetting: true,
//                               containerBgColor: AppThemes.getCardColor(),
//                               labelText: '',
//                               isEndContainerShow: true,
//                               horizontalGap: 20,
//                               borderType: BorderType.Default,
//                               textColor: AppThemes.getIconColor(),
//                               color: AppThemes.getTabTextColor(),
//                               enabled: true,
//                               hintTextColor: AppThemes.getTabTextColor(),
//                               verticalGap: 14,
//                               fontWeight: FontWeight.w400,
//                               isDropDownShow: false,
//                               inputTextSuffixShow: false,
//                               onEditingComplete: () {},
//                               onValued: (val) {},
//                             ),
//                           ),
//                           SizedBox(
//                             height: isError ? 30 - 20 : 30,
//                           ),
//                           Text(
//                             'Workspace Type*',
//                             style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w400,
//                               color: AppThemes.getIconColor(),
//                             ),
//                           ),
//                           SizedBox(
//                             height: 11,
//                           ),
//                           Container(
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(4),
//                               border: Border.all(
//                                 color: AppThemes.getDividerColor(),
//                               ),
//                               color: AppThemes.getBackgroundColor(),
//                             ),
//                             child: RDropdown<String>(
//                               // isSelectedEnable: true,
//                               isDashboard: true,
//                               height: 44,
//                               // height: isError2 ? 64 : 44,
//                               width: 360,
//                               bgColor: AppThemes.getBackgroundColor(),
//                               menuItemColor: AppThemes.getCardColor(),
//                               defaultTextColor: AppThemes.getTabTextColor(),
//                               borderColor: AppThemes.getCardColor(),
//                               isRightContent: false,
//                               rightText: "",
//                               showCheckIcon: true,
//                               items: workspaceType,
//                               selectedValue: returnType,
//                               cornerRadius: 2,
//                               iconWidth: 17.0,
//                               hintPadding: const EdgeInsets.only(left: 14),
//                               activeColor:
//                                   Theme.of(context).scaffoldBackgroundColor,
//                               themeColor: AppThemes.getCardColor(),
//                               padding: const EdgeInsets.only(left: 14.0),
//                               itemAsString: (item) => item,
//                               alignment: Alignment.centerLeft,
//                               style: AppThemes.frontStyle14(
//                                   color: AppThemes.getTabTextColor()),
//                               // hint: findSelectedApi(selectedNode?.onLoad?['destination']??"", apisData.postmanApis?.apis??[])?.name??"Select Page",
//                               hint: "Select Type",
//                               expandIcon: RSVGIcon(
//                                 imageName: "direction_up",
//                                 imagePath: "svg",
//                                 width: 20,
//                                 height: 20,
//                                 color: Theme.of(context).colorScheme.onPrimary,
//                               ),
//                               icon: RSVGIcon(
//                                 imageName: "down_arrow",
//                                 imagePath: "svg",
//                                 width: 20,
//                                 height: 20,
//                                 color: Theme.of(context).colorScheme.onPrimary,
//                               ),
//                               marginRight: 12,
//                               onChanged: (value) {
//                                 setState(() {
//                                   returnType = value;
//                                 });
//                               },
//                             ),
//                           ),
//                           SizedBox(
//                             height: isError ? 30 - 20 : 30,
//                           ),
//                           Text(
//                             'Site URL Prefix*',
//                             style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w400,
//                               color: AppThemes.getIconColor(),
//                             ),
//                           ),
//                           SizedBox(
//                             height: 11,
//                           ),
//                           Form(
//                             // key: _formKey,
//                             child: RInputText(
//                               bgColor: AppThemes.getBackgroundColor(),
//                               // key: _createFieldKey,
//                               // controller: _controller,
//                               // isValidationRequired: widget.isValidationRequired,
//                               borderWidth: 1,
//                               borderColor: AppThemes.getDividerColor(),
//                               hintTextString: 'acmecorporation2025',
//                               hintStyle: TextStyle(
//                                 fontSize: 12,
//                                 color: Color(0xFF1874DA),
//                               ),
//                               contentPadding: const EdgeInsets.only(
//                                   left: 12.0, top: 4.0, right: 12),
//                               cursorColor: ColorConstants.white11,
//                               errorMessage: 'Please enter the workspace name',
//                               fontSize: 14,
//                               focusColor: ColorConstants.white,
//                               inputType: InputType.Text,
//                               cornerRadius: 4,
//                               height: isError ? 44 + 20 : 44,
//                               width: 546,
//                               // customErrorMessage: 'Please enter the project name',
//                               // validator: widget.validate,
//                               isSetting: true,
//                               containerBgColor: AppThemes.getCardColor(),
//                               labelText: '',
//                               isEndContainerShow: true,
//                               horizontalGap: 20,
//                               borderType: BorderType.Default,
//                               textColor: Color(0xFF1874DA),
//                               color: AppThemes.getTabTextColor(),
//                               enabled: true,
//                               hintTextColor: AppThemes.getTabTextColor(),
//                               verticalGap: 14,
//                               fontWeight: FontWeight.w400,
//                               isDropDownShow: false,
//                               inputTextSuffixShow: false,
//                               onEditingComplete: () {},
//                               onValued: (val) {},
//                             ),
//                           ),
//                           SizedBox(
//                             height: 16,
//                           ),
//                           Text(
//                             'Preview',
//                             style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w400,
//                               color: AppThemes.getIconColor(),
//                             ),
//                           ),
//                           SizedBox(
//                             height: 11,
//                           ),
//                           Container(
//                             padding: EdgeInsets.all(10),
//                             height: 44,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(4),
//                               color: AppThemes.getDividerColor(),
//                             ),
//                             child: Row(
//                               children: [
//                                 Text(
//                                   'https://',
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w400,
//                                     color: AppThemes.getShadowColor(),
//                                   ),
//                                 ),
//                                 Text(
//                                   'acmecorporation2025',
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w400,
//                                     color: AppThemes.getIconColor(),
//                                   ),
//                                 ),
//                                 Text(
//                                   '.kuickstudio.com',
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w400,
//                                     color: AppThemes.getShadowColor(),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           SizedBox(
//                             height: isError ? 30 - 20 : 30,
//                           ),
//                           BlocConsumer<GetSettingBloc, SettingState>(
//                             listener: (context, state) {
//                               if (state is ProfileImageLoadingState) {
//                                 EasyLoading.show();
//                                 isUploadClick = false;
//                               } else {
//                                 EasyLoading.dismiss();
//                                 isUploadClick = true;
//                               }
//
//                               if (state is ProfileImageSuccessState) {
//                                 HiveDBService().hiveSetString(
//                                     "profileImage", state.imageUrl);
//                                 retrieveHiveData();
//
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   SnackBar(
//                                     content: RText(
//                                       text: "Image uploaded successfully.",
//                                       color: Colors.white,
//                                       style:
//                                           TextStyleTypography.typoNormalStyle14,
//                                     ),
//                                     backgroundColor: Colors.green,
//                                   ),
//                                 );
//                               } else if (state is ProfileImageErrorState) {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   SnackBar(
//                                     content: RText(
//                                       text: state.message,
//                                       color: Colors.white,
//                                       style:
//                                           TextStyleTypography.typoNormalStyle14,
//                                     ),
//                                     backgroundColor: Colors.red,
//                                   ),
//                                 );
//                               }
//                             },
//                             builder: (BuildContext context, SettingState state) {
//                               return DropTarget(
//                                 onDragDone: (detail) {
//                                   if (detail.files.isNotEmpty) {
//                                     try {
//                                       if (!mounted) return;
//                                       settingBloc!.add(
//                                           EditProfileImageEventForDrop(
//                                               detail.files));
//                                     } catch (e) {
//                                       debugPrint(
//                                           "********uploadFilesSelect $e******** ");
//                                     }
//                                   }
//                                 },
//                                 onDragEntered: (detail) {
//                                   setState(() {
//                                     _dragging = true;
//                                   });
//                                 },
//                                 onDragExited: (detail) {
//                                   setState(() {
//                                     _dragging = false;
//                                   });
//                                 },
//                                 child: RContainer(
//                                   height: 78,
//                                   width: 305,
//                                   child: Row(
//                                     spacing: 12,
//                                     mainAxisAlignment: MainAxisAlignment.start,
//                                     children: [
//                                       GestureDetector(
//                                         onTap: () async {
//                                           if (isUploadClick) {
//                                             (!kIsWeb && Platform.isIOS)
//                                                 ? _showActionSheet(context)
//                                                 : _pickFiles();
//                                           }
//                                         },
//                                         child: SizedBox(
//                                           height: 78,
//                                           width: 78,
//                                           child: Center(
//                                             child: RSVGIcon(
//                                               removeImageColor: true,
//                                               imageName:
//                                                   AppThemes.getIconColor() !=
//                                                           Color(0xFFFFFFFF)
//                                                       ? "upload_photo_light"
//                                                       : "upload_photo",
//                                               imagePath: "SVG",
//                                               height: 78.0,
//                                               width: 78.0,
//                                               color: AppThemes.getIconColor(),
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                       Align(
//                                         child: Container(
//                                           padding: EdgeInsets.only(top: 12),
//                                           child: Column(
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.start,
//                                             spacing: 5,
//                                             children: [
//                                               RichText(
//                                                 text: TextSpan(
//                                                   children: <TextSpan>[
//                                                     TextSpan(
//                                                       text: 'Upload ',
//                                                       style:
//                                                           AppThemes.frontStyle14()
//                                                               .copyWith(
//                                                         fontWeight:
//                                                             FontWeight.w500,
//                                                         color: ColorConstants
//                                                             .information0,
//                                                       ),
//                                                       recognizer:
//                                                           TapGestureRecognizer()
//                                                             ..onTap = () async {
//                                                               if (isUploadClick) {
//                                                                 (!kIsWeb &&
//                                                                         Platform
//                                                                             .isIOS)
//                                                                     ? _showActionSheet(
//                                                                         context)
//                                                                     : _pickFiles();
//                                                               }
//                                                             },
//                                                     ),
//                                                     TextSpan(
//                                                       text: 'or',
//                                                       style:
//                                                           AppThemes.frontStyle14()
//                                                               .copyWith(
//                                                         fontWeight:
//                                                             FontWeight.w500,
//                                                         color: AppThemes
//                                                             .getIconColor(),
//                                                       ),
//                                                     ),
//                                                     TextSpan(
//                                                       text: ' Drag ',
//                                                       style:
//                                                           AppThemes.frontStyle14()
//                                                               .copyWith(
//                                                         fontWeight:
//                                                             FontWeight.w500,
//                                                         color: ColorConstants
//                                                             .information0,
//                                                       ),
//                                                     ),
//                                                     TextSpan(
//                                                       text: 'Your Image Here',
//                                                       style:
//                                                           AppThemes.frontStyle14()
//                                                               .copyWith(
//                                                         fontWeight:
//                                                             FontWeight.w500,
//                                                         color: AppThemes
//                                                             .getIconColor(),
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                               RichText(
//                                                 text: TextSpan(
//                                                   children: <TextSpan>[
//                                                     TextSpan(
//                                                       text: '100 x 100 px min',
//                                                       style:
//                                                           AppThemes.frontStyle12()
//                                                               .copyWith(
//                                                         fontWeight:
//                                                             FontWeight.w500,
//                                                         color: AppThemes
//                                                             .getShadowColor(),
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                               RichText(
//                                                 text: TextSpan(
//                                                   children: <TextSpan>[
//                                                     TextSpan(
//                                                       text:
//                                                           'Allowed file type: jpeg, png, svg',
//                                                       style:
//                                                           AppThemes.frontStyle12()
//                                                               .copyWith(
//                                                         fontWeight:
//                                                             FontWeight.w500,
//                                                         color: AppThemes
//                                                             .getShadowColor(),
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               );
//                             },
//                           ),
//                           SizedBox(
//                             height: isError ? 30 - 20 : 30,
//                           ),
//                           GestureDetector(
//                             onTap: () {
//                             },
//                             child: GestureDetector(
//                               onTap: () {
//                                 Navigator.of(context).pop();
//                                 widget.onNewProjectTap!();
//                               },
//                               child: Container(
//                                 padding: EdgeInsets.all(12),
//                                 height: 44,
//                                 width: 360,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(4),
//                                   color: ColorConstants.information0,
//                                 ),
//                                 child: Center(
//                                   child: Text(
//                                     'Create Workspace',
//                                     style: TextStyle(
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w400,
//                                       color: ColorConstants.white,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     top: 20,
//                     right: 20,
//                     child: GestureDetector(
//                       onTap: () {
//                         Navigator.of(context).pop();
//                       },
//                       child: RSVGIcon(
//                         imageName: 'cross',
//                         imagePath: 'svg',
//                         height: 12,
//                         width: 12,
//                         color: AppThemes.getIconColor(),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         );
//         // return RCommonPopupTextField(
//         //   isValidationRequired: true,
//         //   title: 'Create New Project',
//         //   labelText: 'Enter Project Name',
//         //   hintText: 'Test Project',
//         //   errorText: 'Please enter the project name',
//         //   projectText: 'Create Project',
//         //   onTap: (value) {
//         //     //  doCreateProject(value!,context);
//         //     createProjectValue = value.text;
//         //     onTabCreateProject = 1;
//         //     projectBloc?.add(
//         //       AddItemEvent(createProjectValue),
//         //     );
//         //   },
//         // );
//       },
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
//     print("Headers: $headers");
//     print("Token: $token");
//     print("User ID: $userId");
//     print("Project: $prj");
//     print("Email: $email");
//     print("Password: $password");
//     setState(() {});
//   }
// }
