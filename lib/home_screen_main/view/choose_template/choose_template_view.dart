// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:website_builder/common/helper/navigation_helper.dart';
// import 'package:website_builder/common/mouse_scroll_behaviour.dart';
// import 'package:website_builder/core/common/constants/api_constants.dart';
// import 'package:website_builder/core/common/constants/constants.dart';
// import 'package:website_builder/core/q_editor/preview/viewer_page.dart';
// import 'package:website_builder/core/r_widgets/r_container.dart';
// import 'package:website_builder/core/r_widgets/r_dropdown.dart';
// import 'package:website_builder/core/r_widgets/r_popupmenubutton.dart';
// import 'package:website_builder/core/r_widgets/r_svgicon.dart';
// import 'package:website_builder/core/r_widgets/r_tabbar.dart';
// import 'package:website_builder/core/r_widgets/r_text.dart';
// import 'package:website_builder/features/editor/bloc/editor_view_bloc/bloc.dart';
// import 'package:website_builder/features/editor/bloc/editor_view_bloc/event.dart';
// import 'package:website_builder/features/editor/view/left_sidebar/create_section/model/popup_list.dart';
// import 'package:website_builder/features/editor/view/left_sidebar/pages/bloc/page_settings_bloc.dart';
// import 'package:website_builder/features/select_template/home_screen_main/view/choose_template/choose_project_card.dart';
// import 'package:website_builder/features/select_template/home_screen_main/view/create_project/bloc/projectBloc.dart';
// import 'package:website_builder/features/select_template/models/get_project_response.dart';
// import 'package:website_builder/features/select_template/template/all_template_view.dart';
// import 'package:website_builder/features/theme/data.dart';
// import 'package:website_builder/hive_db_provider.dart';
// import 'package:website_builder/main.dart';
//
// class ChooseTemplateView extends StatefulWidget {
//   final List<Project>? project;
//   final void Function()? onNewProjectTap;
//   final void Function(String menuName, Project project)? onMenuTapped;
//
//   const ChooseTemplateView(
//       {super.key, this.project, this.onNewProjectTap, this.onMenuTapped});
//
//   @override
//   State<ChooseTemplateView> createState() => _ChooseTemplateViewState();
// }
//
// class _ChooseTemplateViewState extends State<ChooseTemplateView>
//     with TickerProviderStateMixin {
//   var controller = TextEditingController();
//   var pageSettingsBloc;
//   var flag = 0;
//   List<String> filterList = ["All", "Free", "Premium"];
//   int activeIndex = 0;
//   TabController? tabController;
//   ScrollController tabBarController2 = ScrollController();
//   bool chooseTabView = true;
//
//   @override
//   void initState() {
//     super.initState();
//     tabController =
//         TabController(vsync: this, length: getTemplateTabsTitle().length);
//     pageSettingsBloc = BlocProvider.of<PageSettingsBloc>(context);
//   }
//
//   @override
//   void dispose() {
//     tabController?.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     tabController?.addListener(
//       () {
//         _handleTabSelection(tabController);
//       },
//     );
//     widgetNodes = null;
//     context.read<EditorViewBloc>().add(UpdateEditorViewEvent(
//           selectedChildOption: '1920x1080',
//           selectedParentOption: 'Desktop',
//         ));
//
//     final int rowItemCount = 3;
//
//     final GetProjectBloc projectBloc = BlocProvider.of<GetProjectBloc>(context);
//     final double cardWidth = rowItemCount == 3
//         ? (MediaQuery.sizeOf(context).width -260 ) / 3.58
//         : rowItemCount == 2
//             ? (MediaQuery.sizeOf(context).width - 260) / 2.3
//             : (MediaQuery.sizeOf(context).width - 260) / 1.2;
//     final double cardHeight = cardWidth / 1.11;
//
//     return SingleChildScrollView(
//       child: Container(
//         decoration: BoxDecoration(
//         ),
//         child: Visibility(
//           visible: widget.project!.isEmpty,
//           replacement: SingleChildScrollView(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Expanded(
//                       child: Stack(
//                         children: [
//                           Column(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               _customTabView(context),
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     child: Container(
//                                       height: 1,
//                                       decoration: BoxDecoration(
//                                           color: AppThemes.getDividerColor()),
//                                     ),
//                                   ),
//                                 ],
//                               )
//                             ],
//                           ),
//                           Positioned(
//                             right: 0,
//                             top: 0,
//                             child: ScrollConfiguration(
//                               behavior: MyCustomScrollBehavior(),
//                               child: SingleChildScrollView(
//                                 controller: tabBarController2,
//                                 scrollDirection: Axis.horizontal,
//                                 child: Row(
//                                   children: [
//                                     RDropdown(
//                                       isDashboard: true,
//                                       activeColor: Colors.transparent,
//                                       menuItemColor:
//                                           AppThemes.getDividerColor(),
//                                       height: Constants.widgetHeight,
//                                       width: 110,
//                                       itemHeight: 24,
//                                       bgColor: Colors.transparent,
//                                       defaultTextColor:
//                                           AppThemes.getIconColor(),
//                                       hint: "Filter By",
//                                       hintPadding: const EdgeInsets.only(
//                                           left: 14,
//                                           top: 0,
//                                           right: 8,
//                                           bottom: 0),
//                                       style: TextStyleTypography
//                                           .typoSemiBoldStyle14
//                                           .copyWith(
//                                         color: ColorConstants.white,
//                                       ),
//                                       itemTextStyle: TextStyle(fontSize: 12),
//                                       selectedValue: filterList[0],
//                                       items: filterList,
//                                       icon: RSVGIcon(
//                                         imageName: "down_arrow",
//                                         imagePath: "svg",
//                                         height: 24,
//                                         width: 24,
//                                         color: AppThemes.getIconColor(),
//                                       ),
//                                       expandIcon: RSVGIcon(
//                                         imageName: "direction_up",
//                                         imagePath: "svg",
//                                         height: 24,
//                                         width: 24,
//                                         color: AppThemes.getIconColor(),
//                                       ),
//                                       itemAsString: (item) => item,
//                                       onChanged: (value) {},
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(
//                   height: 24.0,
//                 ),
//                 if (activeIndex == 0) ...[
//                   SizedBox(
//                     child: GridView.builder(
//                       shrinkWrap: true,
//                       itemCount: widget.project!.length,
//                       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                         crossAxisCount: rowItemCount,
//                         crossAxisSpacing: 30,
//                         mainAxisSpacing: 30,
//                         childAspectRatio: 1.12,
//                       ),
//                       itemBuilder: (context, index) => ChooseProjectCard(
//                         projectCardWidth: cardWidth,
//                         projectCardHeight: cardHeight,
//                         project: widget.project![index],
//                         index: index,
//                         projectList: widget.project!,
//                         projectBloc: projectBloc,
//                         popUpMenuButton: _buildPopupMenuButton(
//                             context,
//                             widget.project![index],
//                             index,
//                             projectBloc,
//                             widget.onMenuTapped),
//                       ),
//                     ),
//                   ),
//                 ] else if (chooseTabView && activeIndex == 1) ...[
//                   const AllTemplatesView(isRecentlyViewPage: true)
//                 ] else if (chooseTabView && activeIndex == 2) ...[
//                   const AllTemplatesView(
//                     isRecentlyViewPage: false,
//                   )
//                 ] else if (chooseTabView
//                     ? activeIndex == 3
//                     : activeIndex == 1) ...[
//                   SizedBox(
//                     child: GridView.builder(
//                       shrinkWrap: true,
//                       itemCount: widget.project!.length,
//                       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                         crossAxisCount: rowItemCount,
//                         crossAxisSpacing: 30,
//                         mainAxisSpacing: 30,
//                         childAspectRatio: 1.12,
//                       ),
//                       itemBuilder: (context, index) => ChooseProjectCard(
//                         projectCardWidth: cardWidth,
//                         projectCardHeight: cardHeight,
//                         project: widget.project![index],
//                         index: index,
//                         projectList: widget.project!,
//                         projectBloc: projectBloc,
//                         popUpMenuButton: _buildPopupMenuButton(
//                             context,
//                             widget.project![index],
//                             index,
//                             projectBloc,
//                             widget.onMenuTapped),
//                       ),
//                     ),
//                   ),
//                 ]
//               ],
//             ),
//           ),
//           child: SingleChildScrollView(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Expanded(
//                       child: Stack(
//                         children: [
//                           Column(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               _customTabView(context),
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     child: Container(
//                                       height: 1,
//                                       decoration: BoxDecoration(
//                                           color: AppThemes.getDividerColor()),
//                                     ),
//                                   ),
//                                 ],
//                               )
//                             ],
//                           ),
//                           Positioned(
//                             right: 0,
//                             top: 0,
//                             child: ScrollConfiguration(
//                               behavior: MyCustomScrollBehavior(),
//                               child: SingleChildScrollView(
//                                 controller: tabBarController2,
//                                 scrollDirection: Axis.horizontal,
//                                 child: Row(
//                                   children: [
//                                     RDropdown(
//                                       isDashboard: true,
//                                       activeColor: Colors.transparent,
//                                       menuItemColor:
//                                           AppThemes.getDividerColor(),
//                                       height: Constants.widgetHeight,
//                                       width: 110,
//                                       itemHeight: 24,
//                                       bgColor: Colors.transparent,
//                                       defaultTextColor:
//                                           AppThemes.getIconColor(),
//                                       hint: "Filter By",
//                                       hintPadding: const EdgeInsets.only(
//                                           left: 14,
//                                           top: 0,
//                                           right: 8,
//                                           bottom: 0),
//                                       style: TextStyleTypography
//                                           .typoSemiBoldStyle14
//                                           .copyWith(
//                                         color: ColorConstants.white,
//                                       ),
//                                       itemTextStyle: TextStyle(fontSize: 12),
//                                       selectedValue: filterList[0],
//                                       items: filterList,
//                                       icon: RSVGIcon(
//                                         imageName: "down_arrow",
//                                         imagePath: "svg",
//                                         height: 24,
//                                         width: 24,
//                                         color: AppThemes.getIconColor(),
//                                       ),
//                                       expandIcon: RSVGIcon(
//                                         imageName: "direction_up",
//                                         imagePath: "svg",
//                                         height: 24,
//                                         width: 24,
//                                         color: AppThemes.getIconColor(),
//                                       ),
//                                       itemAsString: (item) => item,
//                                       onChanged: (value) {},
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(
//                   height: 24.0,
//                 ),
//                 if (activeIndex == 0) ...[
//                   SizedBox(
//                     child: GridView.builder(
//                       shrinkWrap: true,
//                       itemCount: widget.project!.length,
//                       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                         crossAxisCount: rowItemCount,
//                         crossAxisSpacing: 30,
//                         mainAxisSpacing: 30,
//                         childAspectRatio: 1.12,
//                       ),
//                       itemBuilder: (context, index) => ChooseProjectCard(
//                         projectCardWidth: cardWidth,
//                         projectCardHeight: cardHeight,
//                         project: widget.project![index],
//                         index: index,
//                         projectList: widget.project!,
//                         projectBloc: projectBloc,
//                         popUpMenuButton: _buildPopupMenuButton(
//                             context,
//                             widget.project![index],
//                             index,
//                             projectBloc,
//                             widget.onMenuTapped),
//                       ),
//                     ),
//                   ),
//                 ] else if (chooseTabView && activeIndex == 1) ...[
//                   const AllTemplatesView(isRecentlyViewPage: true)
//                 ] else if (chooseTabView && activeIndex == 2) ...[
//                   const AllTemplatesView(
//                     isRecentlyViewPage: false,
//                   )
//                 ] else if (chooseTabView
//                     ? activeIndex == 3
//                     : activeIndex == 1) ...[
//                   const AllTemplatesView(
//                     isRecentlyViewPage: true,
//                   )
//                 ]
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   void _handleTabSelection(TabController? tabController) {
//     setState(() {
//       activeIndex = tabController!.index;
//     });
//   }
//
//   Widget _customTabView(BuildContext context) {
//     return DefaultTabController(
//       length: tabController!.length,
//       child: RTab(
//         listTabs: getTemplateTabsTitle(),
//         tabController: tabController,
//         scrollable: true,
//         tabAlignment: TabAlignment.start,
//         labelColor: ColorConstants.black4,
//         unselectedLabelColor: ColorConstants.black22,
//         indicator: BoxDecoration(
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(4),
//             topRight: Radius.circular(4),
//           ),
//           color: AppThemes.getDividerColor(),
//         ),
//       ),
//     );
//   }
//
//   List<Tab> getTemplateTabsTitle() {
//     return <Tab>[
//       Tab(
//         height: 31,
//         child: Padding(
//           padding: const EdgeInsets.only(
//             left: 16,
//             right: 16,
//           ),
//           child: RText(
//             text: 'All',
//             style: AppThemes.frontStyle14().copyWith(
//               fontWeight: FontWeight.w500,
//                 color: activeIndex == 0
//                     ? AppThemes.getIconColor()
//                   : AppThemes.getTabTextColor(),
//             ),
//           ),
//         ),
//       ),
//       if (chooseTabView) ...[
//         Tab(
//           height: 31,
//           child: Padding(
//             padding: const EdgeInsets.only(
//               left: 16,
//               right: 16,
//             ),
//             child: RText(
//               text: 'Ecommerce',
//               style: AppThemes.frontStyle14().copyWith(
//                 fontWeight: FontWeight.w500,
//                   color: activeIndex == 1
//                       ? AppThemes.getIconColor()
//                     : AppThemes.getTabTextColor(),
//               ),
//             ),
//           ),
//         ),
//         Tab(
//           height: 31,
//           child: Padding(
//             padding: const EdgeInsets.only(
//               left: 16,
//               right: 16,
//             ),
//             child: RText(
//               text: 'Real Estate',
//               style: AppThemes.frontStyle14().copyWith(
//                 fontWeight: FontWeight.w500,
//                   color: activeIndex == 2
//                       ? AppThemes.getIconColor()
//                     : AppThemes.getTabTextColor(),
//               ),
//             ),
//           ),
//         ),
//       ],
//       Tab(
//         height: 31,
//         child: Padding(
//           padding: const EdgeInsets.only(
//             left: 16,
//             right: 16,
//           ),
//           child: RText(
//             text: 'Medical',
//             style: AppThemes.frontStyle14().copyWith(
//               fontWeight: FontWeight.w500,
//                 color: activeIndex == 3
//                 // color: activeIndex == 1
//                     ? AppThemes.getIconColor()
//                   : AppThemes.getTabTextColor(),
//             ),
//           ),
//         ),
//       ),
//     ];
//   }
//
//   Widget _buildPopupMenuButton(
//       BuildContext context,
//       Project project,
//       int index,
//       GetProjectBloc projectBloc,
//       void Function(String menuName, Project project)? onMenuTapped) {
//     final int rowItemCount = 3;
//
//     final GetProjectBloc projectBloc = BlocProvider.of<GetProjectBloc>(context);
//     final double cardWidth = rowItemCount == 3
//         ? (MediaQuery.sizeOf(context).width - 260) / 3.58
//         : rowItemCount == 2
//             ? (MediaQuery.sizeOf(context).width - 260) / 2.3
//             : (MediaQuery.sizeOf(context).width - 260) / 1.2;
//     return RPopupMenuButton(
//       backgroundColor: AppThemes.getDividerColor(),
//       tooltip: "",
//       clipBehavior: Clip.none,
//       child: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: RSVGIcon(
//           color: AppThemes.getTabTextColor(),
//           imageName: 'horizontal_menu',
//           imagePath: 'svg',
//           width: (cardWidth) / (12.5),
//           height: (cardWidth) / (50),
//         ),
//       ),
//       onTap: [
//         // for (int i = 0; i <= NewProjectPopupList.popupList.length; i++)
//         //   () async {
//         //     if (i == 0) {
//         //       await onMyDesignTemplateClick(project, context);
//         //       onMenuTapped!(NewProjectPopupList.popupList[0]["name"], project);
//         //     } else if (i == 1) {
//         //       onMenuTapped!(NewProjectPopupList.popupList[1]["name"], project);
//         //     } else if (i == 2) {
//         //       onMenuTapped!(NewProjectPopupList.popupList[2]["name"], project);
//         //     } else if (i == 3) {
//         //       onMenuTapped!(NewProjectPopupList.popupList[3]["name"], project);
//         //     } else if (i == 4) {
//         //       onMenuTapped!(NewProjectPopupList.popupList[4]["name"], project);
//         //     } else if (i == 5) {
//         //       onMenuTapped!(NewProjectPopupList.popupList[5]["name"], project);
//         //     } else if (i == 6) {
//         //       onMenuTapped!(NewProjectPopupList.popupList[6]["name"], project);
//         //     } else if (i == 7) {
//         //       showDialog(
//         //         context: context,
//         //         builder: (BuildContext context) {
//         //           return CustomPopup(
//         //             controller: controller..text = project.cmsProjectName!,
//         //             onTap: (value) {
//         //               projectBloc.add(EditItemEvent(
//         //                   project.cmsProjectId!, controller.text, index));
//         //             },
//         //           );
//         //         },
//         //       );
//         //     } else if (i == 8) {
//         //       pageSettingsBloc.add(FetchPageSettingsDataEvent(
//         //           "0", project.cmsProjectId.toString()));
//         //       Future.delayed(const Duration(milliseconds: 50)).then((value) {
//         //         openPageSettings(context, true, project.cmsProjectId, "0");
//         //       });
//         //     } else if (i == 9) {
//         //       showDialog(
//         //         context: context,
//         //         builder: (BuildContext context) {
//         //           return TrashCustomPopup(
//         //             onCancelTap: () {
//         //               CustomNavigationHelper.router.pop();
//         //             },
//         //             onDeleteTap: () {
//         //               CustomNavigationHelper.router.pop();
//         //               projectBloc.add(
//         //                   DeleteItemEvent(project.cmsProjectId!, index, "d"));
//         //             },
//         //           );
//         //         },
//         //       );
//         //     }
//         //   },
//       ],
//       children: [
//         for (int i = 0; i < NewProjectPopupList.popupList.length; i++) ...[
//           RContainer(
//             paddingLeft: 15.0,
//             paddingTop: 5.0,
//             paddingRight: 15.0,
//             child: Row(
//               children: [
//                 RText(
//                   maxLines: 1,
//                   text: NewProjectPopupList.popupList[i]["name"],
//                   style: AppThemes.frontStyle12().copyWith(
//                     color: Theme.of(context).colorScheme.onPrimary,
//                   ),
//                 ),
//               ],
//             ),
//           )
//         ],
//       ],
//     );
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
//
//     // BlocProvider
//     //     .of<QNodeBloc>(context)
//     //     .state
//     //     .widgetNodeCanvasList = [];
//     // BlocProvider
//     //     .of<QNodeBloc>(context)
//     //     .state
//     //     .selectedNode = null;
//   }
// }
// // Future<void> onMyDesignTemplateClick(
// //     Project project, BuildContext context) async {
// //   var token = await HiveDBService().hiveGetString("token");
// //   var usrId = await HiveDBService().hiveGetString("userId");
// //   var userConfig = await HiveDBService().hiveGetString("config");
// //   Map<String, String> myMap = {};
// //   myMap['content-type'] = 'application/json';
// //   myMap['uuid'] = '';
// //   myMap['appname'] = 'cms';
// //   myMap['scheme'] = 'https';
// //   myMap['token'] = '$token';
// //   myMap['userId'] = '$usrId';
// //   myMap['prj'] = project.cmsProjectId.toString();
// //   myMap['config'] = staticConfig; // '$userConfig';
// //   ApiHeaders.headers = myMap;
// //   await HiveDBService().hiveSetObject("headers", ApiHeaders.headers);
// //   await HiveDBService().hiveSetString("prj", project.cmsProjectId.toString());
// //   await HiveDBService()
// //       .hiveSetString(HiveConstants.projectId, project.cmsProjectId.toString());
// //   await HiveDBService()
// //       .hiveSetString(HiveConstants.pageId, project.defaultPage.toString());
// //   await HiveDBService().hiveSetString(
// //       HiveConstants.pageName, project.defaultPageName.toString());
// //   await HiveDBService().hiveSetString(
// //       HiveConstants.projectName, project.cmsProjectName.toString());
// //   ApiConstants.projectId =
// //       (await HiveDBService().hiveGetString(HiveConstants.projectId))!;
// //   ApiConstants.projectName =
// //       (await HiveDBService().hiveGetString(HiveConstants.projectName)) ?? "";
// //   ApiConstants.pageName =
// //       (await HiveDBService().hiveGetString(HiveConstants.pageName)) ?? "";
//
// //   await HiveDBService()
// //       .hiveSetString(HiveConstants.pageId, project.defaultPage.toString());
// //   ApiConstants.pageId =
// //       (await HiveDBService().hiveGetString(HiveConstants.pageId)) ??
// //           project.defaultPage.toString();
// //   //print("ApiConstants::: ${ApiConstants.pageId}");
// //   CustomNavigationHelper.router.push(
// //       '${CustomNavigationHelper.editorViewPath}/${ApiConstants.projectId}/${ApiConstants.pageId}',
// //       extra: {'id': ApiConstants.projectId, 'pageId': ApiConstants.pageId});
//
//   // BlocProvider
//   //     .of<QNodeBloc>(context)
//   //     .state
//   //     .widgetNodeCanvasList = [];
//   // BlocProvider
//   //     .of<QNodeBloc>(context)
//   //     .state
//   //     .selectedNode = null;
// // }
//
// ///End
