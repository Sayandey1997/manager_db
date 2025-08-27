// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:website_builder/common/helper/navigation_helper.dart';
// import 'package:website_builder/core/common/common_functions.dart';
// import 'package:website_builder/core/common/constants/api_constants.dart';
// import 'package:website_builder/core/common/constants/constants.dart';
// import 'package:website_builder/core/q_editor/preview/viewer_page_app_bar.dart';
// import 'package:website_builder/core/r_widgets/r_button.dart';
// import 'package:website_builder/core/r_widgets/r_column.dart';
// import 'package:website_builder/core/r_widgets/r_container.dart';
// import 'package:website_builder/core/r_widgets/r_image.dart';
// import 'package:website_builder/core/r_widgets/r_row.dart';
// import 'package:website_builder/core/r_widgets/r_svgicon.dart';
// import 'package:website_builder/core/r_widgets/r_text.dart';
// import 'package:website_builder/features/editor/view/new_editor_appbar/new_editor_appbar.dart';
// import 'package:website_builder/features/select_template/home_screen_main/view/create_project/bloc/projectBloc.dart';
// import 'package:website_builder/features/select_template/home_screen_main/view/main_boards/svg_icon_container.dart';
// import 'package:website_builder/features/select_template/hover_builder.dart';
// import 'package:website_builder/features/select_template/models/get_project_response.dart';
// import 'package:website_builder/features/theme/data.dart';
// import 'package:website_builder/hive_db_provider.dart';
// import 'package:website_builder/main.dart';
//
// class ChooseProjectCard extends StatefulWidget {
//   final Project project;
//   final int index;
//   final List<Project> projectList;
//   final GetProjectBloc projectBloc;
//   final Widget popUpMenuButton;
//   final Function()? onTap;
//   final void Function(String menuName, Project project)? onMenuTapped;
//   final bool canEdit;
//   final double projectCardWidth;
//   final double projectCardHeight;
//   final bool isPreview;
//   final void Function(String?, String?)? onDeviceMenuTapped;
//
//   const ChooseProjectCard({
//     super.key,
//     required this.project,
//     required this.index,
//     required this.projectList,
//     required this.projectBloc,
//     required this.popUpMenuButton,
//     this.canEdit = true,
//     this.onTap,
//     this.onMenuTapped,
//     this.onDeviceMenuTapped,
//     required this.projectCardWidth,
//     required this.projectCardHeight,
//     this.isPreview = false,
//   });
//
//   @override
//   State<ChooseProjectCard> createState() => _ChooseProjectCardState();
// }
//
// class _ChooseProjectCardState extends State<ChooseProjectCard> {
//   OverlayEntry? _overlayEntry;
//
//   void _onSelected(String? mainOption, String? subOption) {
//     mainOptions = mainOption;
//     subOptions = subOption;
//     widget.onMenuTapped!(mainOptions!, subOptions as Project);
//     setState(() {
//       selectedParentOption = mainOptions ?? "";
//       selectedChildOption = subOption ?? "";
//     });
//     if (subOption != null) {
//       _overlayEntry?.remove();
//       _overlayEntry = null;
//     }
//   }
//   @override
//   Widget build(BuildContext context) {
//     final int rowItemCount = (MediaQuery.sizeOf(context).width - 260) < 550
//         ? 1
//         : (MediaQuery.sizeOf(context).width - 260) < 850
//             ? 2
//             : 3;
//
//     final double cardWidth = rowItemCount == 3
//         ? (MediaQuery.sizeOf(context).width - 260) / 3.58
//         : rowItemCount == 2
//             ? (MediaQuery.sizeOf(context).width - 260) / 2.3
//             : (MediaQuery.sizeOf(context).width - 260) / 1.2;
//     // final double cardHeight = cardWidth / 1.1;
//     return HoverBuilder(
//       builder: (isHover) {
//         return GestureDetector(
//           onTap: widget.onTap,
//           child: RContainer(
//             borderRadius: 4.0,
//             borderWidth: 4.0,
//             decoration: isHover
//                 ? ShapeDecoration(
//                     shape: RoundedRectangleBorder(
//                       side: const BorderSide(
//                         color: ColorConstants.blue,
//                         width: 2.0,
//                       ),
//                       borderRadius: BorderRadius.circular(4),
//                     ),
//                   )
//                 : ShapeDecoration(
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(4),
//                       side: BorderSide(
//                         color: AppThemes.getCardColor(),
//                         width: 2.0,
//                       ),
//                     ),
//                   ),
//             child: RContainer(
//               decoration: isHover
//                   ? ShapeDecoration(
//                       color: AppThemes.getBackgroundColor(),
//                       shape: RoundedRectangleBorder(
//                         side: const BorderSide(
//                           color: ColorConstants.white,
//                           width: 1.0,
//                         ),
//                         borderRadius: BorderRadius.circular(2),
//                       ),
//                     )
//                   : ShapeDecoration(
//                       color: AppThemes.getBackgroundColor(),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(4),
//                         side: BorderSide(
//                           color: AppThemes.getDividerColor(),
//                           width: 1,
//                         ),
//                       ),
//                     ),
//               child: Stack(
//                 children: [
//                   RContainer(
//                     width: double.infinity,
//                     height: double.infinity,
//                     paddingLeft: 20,
//                     paddingRight: 20,
//                     paddingTop: 10,
//                     paddingBottom: 5,
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Padding(
//                                   padding: EdgeInsets.only(top: 2.0),
//                                   child: RSVGIcon(
//                                     width: (cardWidth) / (30) < 7
//                                         ? 7
//                                         : (cardWidth) / (30),
//                                     imageName: "share",
//                                     imagePath: "svg",
//                                     color: AppThemes.getShadowColor(),
//                                   ),
//                                 ),
//                                 RText(
//                                   color: AppThemes.getShadowColor(),
//                                   alignment: Alignment.centerLeft,
//                                   text: " Share",
//                                   fontSize: (cardWidth) / (30) < 7
//                                       ? 7
//                                       : (cardWidth) / (30),
//                                   style: TextStyleTypography.typoNormalStyle12,
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                         SizedBox(
//                           height: (cardWidth) / (55),
//                         ),
//                         Expanded(
//                           flex: 11,
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               Expanded(
//                                 child: GestureDetector(
//                                   onTap: () {},
//                                   child: RContainer(
//                                     bgColor: AppThemes.getCardColor(),
//                                     borderRadius: 4,
//                                     child: ClipRRect(
//                                       borderRadius: BorderRadius.circular(4),
//                                       child: isHover
//                                           ? Stack(
//                                               children: [
//                                                 CachedNetworkImage(
//                                                   imageUrl: widget.project
//                                                           .defaultPagePreviewImage ??
//                                                       "",
//                                                   fit: BoxFit.cover,
//                                                   width: double.infinity,
//                                                   height: double.infinity,
//                                                   alignment:
//                                                       Alignment.topCenter,
//                                                   placeholder: (context, url) =>
//                                                       const Center(
//                                                     child:
//                                                         CircularProgressIndicator(),
//                                                   ),
//                                                   errorWidget:
//                                                       (context, url, error) =>
//                                                           Container(),
//                                                 ),
//                                                 Positioned.fill(
//                                                   child: GestureDetector(
//                                                     onTap: () {
//                                                       Navigator.of(context)
//                                                           .pop();
//                                                     },
//                                                     child: Container(
//                                                       color: Colors.black
//                                                           .withOpacity(0.5),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 Column(
//                                                   mainAxisAlignment:
//                                                       MainAxisAlignment.center,
//                                                   children: [
//                                                     Row(
//                                                       mainAxisAlignment:
//                                                           MainAxisAlignment
//                                                               .center,
//                                                       children: [
//                                                         RButton(
//                                                           onPressed: () {
//                                                             _showDialogView(
//                                                                 context);
//                                                           },
//                                                           text:
//                                                               "Preview Template",
//                                                           textStyle: AppThemes
//                                                                   .frontStyle12()
//                                                               .copyWith(
//                                                                   color:
//                                                                       ColorConstants
//                                                                           .white,
//                                                                   fontWeight:
//                                                                       FontWeight
//                                                                           .w400),
//                                                           height: 44,
//                                                           width: 165,
//                                                           bgColor:
//                                                               ColorConstants
//                                                                   .information0,
//                                                           color:
//                                                               Theme.of(context)
//                                                                   .colorScheme
//                                                                   .onPrimary,
//                                                           borderRadius: 4,
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ],
//                                             )
//                                           : CachedNetworkImage(
//                                               imageUrl: widget.project
//                                                       .defaultPagePreviewImage ??
//                                                   "",
//                                               fit: BoxFit.cover,
//                                               width: double.infinity,
//                                               height: double.infinity,
//                                               alignment: Alignment.topCenter,
//                                               placeholder: (context, url) =>
//                                                   const Center(
//                                                 child:
//                                                     CircularProgressIndicator(),
//                                               ),
//                                               errorWidget:
//                                                   (context, url, error) =>
//                                                       Container(),
//                                             ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         SizedBox(
//                           height: (cardWidth) / (42),
//                         ),
//                         Expanded(
//                           flex: 2,
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               Expanded(
//                                 flex: 5,
//                                 child: Column(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Align(
//                                       child: SizedBox(
//                                         width: (cardWidth) / 2,
//                                         child: RText(
//                                           text: widget.project.cmsProjectName ??
//                                               "",
//                                           maxLines: 1,
//                                           overflow: TextOverflow.ellipsis,
//                                           style: TextStyleTypography
//                                               .typoNormalStyle16
//                                               .copyWith(
//                                             color: AppThemes.getIconColor(),
//                                             // fontSize: 15,
//                                             fontSize: (cardWidth) / (27) < 7
//                                                 ? 7
//                                                 : (cardWidth) / (27),
//                                             fontWeight: FontWeight.w600,
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                     // RText(
//                                     //   alignment: Alignment.centerLeft,
//                                     //   text: _getModifiedDate(project),
//                                     //   style: TextStyleTypography
//                                     //       .typoNormalStyle12
//                                     //       .copyWith(
//                                     //     color: AppThemes.getShadowColor(),
//                                     //     // fontSize: 12,
//                                     //     fontSize: (cardWidth) / (30) < 7
//                                     //         ? 7
//                                     //         : (cardWidth) / (30),
//                                     //   ),
//                                     // ),
//                                   ],
//                                 ),
//                               ),
//                               Spacer(),
//                               Column(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   Row(
//                                     spacing: (cardWidth) / (52),
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.center,
//                                     children: [
//                                       SvgIconContainer(
//                                         imageName: "android",
//                                         imagePath: "svg",
//                                         height: (cardWidth) / (42) < 5
//                                             ? 5
//                                             : (cardWidth) / (42),
//                                         width: (cardWidth) / (42) < 5
//                                             ? 5
//                                             : (cardWidth) / (42),
//                                       ),
//                                       SvgIconContainer(
//                                         imageName: "ios",
//                                         imagePath: "svg",
//                                         height: (cardWidth) / (27) < 8
//                                             ? 8
//                                             : (cardWidth) / (27),
//                                         width: (cardWidth) / (27) < 8
//                                             ? 8
//                                             : (cardWidth) / (27),
//                                       ),
//                                       SvgIconContainer(
//                                         imageName: "ios_2",
//                                         imagePath: "svg",
//                                         height: (cardWidth) / (33) < 7
//                                             ? 7
//                                             : (cardWidth) / (33),
//                                         width: (cardWidth) / (33) < 7
//                                             ? 7
//                                             : (cardWidth) / (33),
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Positioned(
//                     right: 13,
//                     top: 7,
//                     child: widget.popUpMenuButton,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   _showDialogView(BuildContext context) {
//     return showDialog(
//       context: context, // useSafeArea: false,
//       builder: (context) {
//         return Dialog(
//           elevation: 16,
//           insetPadding: EdgeInsets.only(
//             top: 0,
//             bottom: 0,
//             // left: MediaQuery.of(context).size.width / 8,
//             // right: MediaQuery.of(context).size.width / 8,
//           ),
//           child: RContainer(
//             borderRadius: 0,
//             height: MediaQuery.of(context).size.height,
//             width: MediaQuery.of(context).size.width,
//             child: RColumn(
//               children: [
//                 RContainer(
//                   paddingRight: 24,
//                   borderRadius: 0,
//                   decoration: BoxDecoration(
//                     color: AppThemes.getBackgroundColor(),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Color(0x3F000000),
//                         blurRadius: 12,
//                         offset: Offset(0, 5),
//                         spreadRadius: 0,
//                       ),
//                     ],
//                   ),
//                   child: RRow(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.only(
//                             left: 14.0, bottom: 8.0, top: 7.0),
//                         child: AppThemes.getBackgroundColor() ==
//                                 ColorConstants.black0
//                             ? RSVGIcon(
//                                 imageName: "kuick_logo",
//                                 imagePath: "svg",
//                                 height: 60,
//                                 width: 117.70,
//                                 removeImageColor: true,
//                                 // color: AppThemes.getShadowColor(),
//                               )
//                             : RSVGIcon(
//                                 imageName: "kuick_logo_light",
//                                 imagePath: "svg",
//                                 height: 60,
//                                 width: 117.70,
//                                 removeImageColor: true,
//                                 // color: AppThemes.getShadowColor(),
//                               ),
//                       ),
//                       // RText(
//                       //   text: project.cmsProjectName!,
//                       //   style: TextStyleTypography.heading16.copyWith(
//                       //     color: AppThemes.getIconColor(),
//                       //   ),
//                       // ),
//                       SizedBox(
//                         width: 130,
//                         height: 31,
//                         child: DeviceListUI(
//                           selectedDevice:
//                               (selectedParentOption ?? "Desktop").toLowerCase(),
//                           onDesktopClick: () {
//                             _onSelected("Desktop", "1366x768");
//                           },
//                           onTabletClick: () {
//                             _onSelected("Tablet", "601x962");
//                           },
//                           onMobileClick: () {
//                             _onSelected("Mobile", "360x800");
//                           },
//                         ),
//                       ),
//                       Row(
//                         children: [
//                           Container(
//                             height: 31,
//                             decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(4),
//                                 border: Border.all(
//                                     color: AppThemes.getTabTextColor(),
//                                     width: 1)),
//                             child: RButton(
//                               onPressed: () {
//                                 Navigator.of(context).pop();
//                               },
//                               text: "Back",
//                               textStyle: AppThemes.frontStyle12().copyWith(
//                                   color: AppThemes.getIconColor(),
//                                   fontWeight: FontWeight.w400),
//                               width: 60,
//                               bgColor: AppThemes.getBackgroundColor(),
//                               color: Theme.of(context).colorScheme.onPrimary,
//                               borderRadius: 4,
//                             ),
//                           ),
//                           const SizedBox(
//                             width: 10,
//                           ),
//                           RButton(
//                             borderRadius: 4,
//                             width: 138,
//                             height: 31,
//                             text: 'Use This Template',
//                             textStyle:
//                                 TextStyleTypography.typoMediumStyle12.copyWith(
//                               color: Theme.of(context).colorScheme.onPrimary,
//                             ),
//                             bgColor: ColorConstants.information0,
//                             color: Theme.of(context).colorScheme.onPrimary,
//                             innerpaddingTop: 8.0,
//                             innerpaddingBottom: 8.0,
//                             alignment: Alignment.center,
//                             onPressed: () {
//                               // CustomNavigationHelper.router.pop();
//                               // CustomNavigationHelper.router
//                               //     .push(CustomNavigationHelper.editorViewPath);
//                               widget.canEdit
//                                   ? onMyDesignTemplateClick(
//                                       widget.project, context)
//                                   : null;
//                             },
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 Expanded(
//                   child: SingleChildScrollView(
//                     scrollDirection: Axis.vertical,
//                     child: Stack(
//                       children: [
//                         RImageNetwork(
//                           url:
//                               "https://filecdn.dinetest.com/files/6183526/web/data/template.png",
//                           width: MediaQuery.of(context).size.width,
//                           color: Colors.transparent,
//                         ),
//                         Container(
//                           color: Color(0x33D4D4D4),
//                           height: MediaQuery.of(context).size.height,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   String _getModifiedDate(Project project) {
//     try {
//       if (!checkEmpty(project.modified)) {
//         DateTime date = DateTime.parse(project.modified!);
//         // List of month abbreviations
//         const List<String> months = [
//           "Jan",
//           "Feb",
//           "Mar",
//           "Apr",
//           "May",
//           "Jun",
//           "Jul",
//           "Aug",
//           "Sep",
//           "Oct",
//           "Nov",
//           "Dec"
//         ];
//         String formattedDate =
//             "${months[date.month - 1]} ${date.day.toString().padLeft(2, '0')}, ${date.year}, "
//             "${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}";
//         return "$formattedDate";
//       } else {
//         return "";
//       }
//     } catch (e) {
//       // debugPrint("_getModifiedDate::: Error: $e");
//       return "";
//     }
//   }
//
//   Future<void> onMyDesignTemplateClick(
//       Project project, BuildContext context) async {
//     var token = await HiveDBService().hiveGetString("token");
//     var usrId = await HiveDBService().hiveGetString("userId");
//     // var userConfig = await HiveDBService().hiveGetString("config");
//     Map<String, String> myMap = {};
//     myMap['content-type'] = 'application/json';
//     myMap['uuid'] = '';
//     myMap['appname'] = 'cms';
//     myMap['scheme'] = 'https';
//     myMap['token'] = '$token';
//     myMap['userId'] = '$usrId';
//     myMap['prj'] = project.cmsProjectId.toString();
//     myMap['config'] = staticConfig; // '$userConfig';
//     ApiHeaders.headers = myMap;
//     await HiveDBService().hiveSetObject("headers", ApiHeaders.headers);
//     await HiveDBService().hiveSetString("prj", project.cmsProjectId.toString());
//     await HiveDBService().hiveSetString(
//         HiveConstants.projectId, project.cmsProjectId.toString());
//     await HiveDBService()
//         .hiveSetString(HiveConstants.pageId, project.defaultPage.toString());
//     await HiveDBService().hiveSetString(
//         HiveConstants.pageName, project.defaultPageName.toString());
//     await HiveDBService().hiveSetString(
//         HiveConstants.projectName, project.cmsProjectName.toString());
//     ApiConstants.projectId =
//         (await HiveDBService().hiveGetString(HiveConstants.projectId))!;
//     ApiConstants.projectName =
//         (await HiveDBService().hiveGetString(HiveConstants.projectName)) ?? "";
//     ApiConstants.pageName =
//         (await HiveDBService().hiveGetString(HiveConstants.pageName)) ?? "";
//
//     await HiveDBService()
//         .hiveSetString(HiveConstants.pageId, project.defaultPage.toString());
//     ApiConstants.pageId =
//         (await HiveDBService().hiveGetString(HiveConstants.pageId)) ??
//             project.defaultPage.toString();
//     Constants.storedFormIds = [];
//     Constants.isCameBackFromPreviewSection = false;
//     //print("ApiConstants::: ${ApiConstants.pageId}");
//     CustomNavigationHelper.router.go(
//         '${CustomNavigationHelper.editorViewPath}/${ApiConstants.projectId}/${ApiConstants.pageId}',
//         extra: {'id': ApiConstants.projectId, 'pageId': ApiConstants.pageId});
//   }
// }
