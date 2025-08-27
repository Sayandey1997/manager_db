// import 'dart:io';
// import 'package:cached_network_image/cached_network_image.dart';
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
// import 'package:website_builder/common/helper/navigation_helper.dart';
// import 'package:website_builder/core/common/common_functions.dart';
// import 'package:website_builder/core/common/constants/api_constants.dart';
// import 'package:website_builder/core/common/constants/constants.dart';
// import 'package:website_builder/core/network_connectivity/connectivity_bloc.dart';
// import 'package:website_builder/core/network_connectivity/connectivity_state.dart';
// import 'package:website_builder/core/r_widgets/q_otp/otp_Widget.dart';
// import 'package:website_builder/core/r_widgets/r_button.dart';
// import 'package:website_builder/core/r_widgets/r_checkBox.dart';
// import 'package:website_builder/core/r_widgets/r_column.dart';
// import 'package:website_builder/core/r_widgets/r_container.dart';
// import 'package:website_builder/core/r_widgets/r_dropdown.dart';
// import 'package:website_builder/core/r_widgets/r_input_text.dart';
// import 'package:website_builder/core/r_widgets/r_row.dart';
// import 'package:website_builder/core/r_widgets/r_svgicon.dart';
// import 'package:website_builder/core/r_widgets/r_tabbar.dart';
// import 'package:website_builder/core/r_widgets/r_text.dart';
// import 'package:website_builder/features/select_template/home_screen_main/view/new_home/new_home_appbar_panel.dart';
// import 'package:website_builder/features/select_template/home_screen_main/view/settings/members.dart';
// import 'package:website_builder/features/select_template/home_screen_main/view/settings/members_widget.dart';
// import 'package:website_builder/features/select_template/settings/bloc/setting_bloc.dart';
// import 'package:website_builder/features/select_template/settings/bloc/setting_event.dart';
// import 'package:website_builder/features/select_template/settings/bloc/setting_state.dart';
// import 'package:website_builder/features/select_template/settings/models/checkbox_group.dart';
// import 'package:website_builder/features/select_template/settings/models/checkbox_item.dart';
// import 'package:website_builder/features/select_template/settings/profile_account.dart';
// import 'package:website_builder/features/select_template/settings/profile_manage_rolls.dart';
// import 'package:website_builder/features/select_template/settings/profile_notifications.dart';
// import 'package:website_builder/features/theme/data.dart';
// import 'package:website_builder/hive_db_provider.dart';
//
// Set<String> selectedRoles = {};
//
// class SettingsWidget extends StatefulWidget {
//   final void Function()? onNewProjectTap;
//   final void Function(String)? onSearch;
//   final String? leftItemClickIndex;
//   final void Function(bool, String?)? onAddMemberTap;
//   final void Function(bool, String?, String?)? onEditMemberRoleTap;
//   const SettingsWidget(
//       {super.key,
//       this.onAddMemberTap,
//       this.onEditMemberRoleTap,
//       this.onNewProjectTap,
//       required this.leftItemClickIndex,
//       this.onSearch});
//
//   @override
//   State<SettingsWidget> createState() => _SettingsWidgetState();
// }
//
// class _SettingsWidgetState extends State<SettingsWidget>
//     with TickerProviderStateMixin {
//   GetSettingBloc? settingBloc;
//   TabController? tabController;
//   int activeIndex = 0;
//   var headers, token, userId, prj, email, password, userName;
//   // final GlobalKey _profileKeyDropDown = GlobalKey();
//   OverlayEntry? _profileOverlayEntry;
//
//   // Account widget variable
//   ValueNotifier<bool> isAddMember = ValueNotifier<bool>(false);
//   static final _formKey = GlobalKey<FormState>();
//   final _createNameFieldKey = GlobalKey<FormFieldState>();
//   final _createEmailFieldKey = GlobalKey<FormFieldState>();
//   final TextEditingController _nameTextController = TextEditingController();
//   final TextEditingController _emailTextController = TextEditingController();
//   bool isNameErrorShow = false;
//   bool isEmailErrorShow = false;
//
//   static final _nameFormKey = GlobalKey<FormState>();
//   static final _emailFormKey = GlobalKey<FormState>();
//   static final _passwordFormKey = GlobalKey<FormState>();
//   final _editNameFieldKey = GlobalKey<FormFieldState>();
//   final _editEmailFieldKey = GlobalKey<FormFieldState>();
//   final _editPasswordFieldKey = GlobalKey<FormFieldState>();
//   final _createConfirmPasswordFieldKey = GlobalKey<FormFieldState>();
//   final TextEditingController _editNameTextController = TextEditingController();
//   final TextEditingController _editEmailTextController =
//       TextEditingController();
//   final TextEditingController _editPasswordTextController =
//       TextEditingController();
//   final TextEditingController _confirmPasswordTextController =
//       TextEditingController();
//   bool isEditNameErrorShow = false;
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
//   // Member widget variable
//   static final _editMemberFormKey = GlobalKey<FormState>();
//   final _editMemberNameFieldKey = GlobalKey<FormFieldState>();
//   final _editMemberEmailFieldKey = GlobalKey<FormFieldState>();
//   final TextEditingController _memberNameTextController =
//       TextEditingController();
//   final TextEditingController _memberMailTextController =
//       TextEditingController();
//   bool isMemberNameErrorShow = false;
//   bool isMemberEmailErrorShow = false;
//   static final _editRoleMemberFormKey = GlobalKey<FormState>();
//   final _editRoleMemberNameFieldKey = GlobalKey<FormFieldState>();
//   final _editRoleMemberEmailFieldKey = GlobalKey<FormFieldState>();
//   final TextEditingController _roleMemberNameTextController =
//       TextEditingController();
//   final TextEditingController _roleMemberMailTextController =
//       TextEditingController();
//   bool isRoleMemberNameErrorShow = false;
//   bool isRoleMemberEmailErrorShow = false;
//   String? editSelectedRole;
//   String? editSelectedStatus;
//   bool isEditMember = false;
//   bool isEditroleMember = false;
//   List<String> stringItems = [
//     "Admin, Product Manager, Website Manager",
//     'Admin',
//     'Product Manager',
//     'Website Manager'
//   ];
//   List<String> statusItem = ['Active', 'Inactive'];
//
//   // Role widget variable
//   bool isEditRole = false;
//   static final _editRoleFormKey = GlobalKey<FormState>();
//   final _editRoleNameFieldKey = GlobalKey<FormFieldState>();
//   final TextEditingController _roleNameTextController = TextEditingController();
//   bool isRoleNameErrorShow = false;
//   final _editRoleDescriptionFieldKey = GlobalKey<FormFieldState>();
//   final TextEditingController _roleDescriptionTextController =
//       TextEditingController();
//   bool isRoleDescriptionErrorShow = false;
//
//   bool isCreateRole = false;
//   static final _createRoleFormKey = GlobalKey<FormState>();
//   final _createRoleNameFieldKey = GlobalKey<FormFieldState>();
//   final TextEditingController _createRoleNameTextController =
//       TextEditingController();
//   bool isCreateRoleNameErrorShow = false;
//   final _createEditRoleDescriptionFieldKey = GlobalKey<FormFieldState>();
//   final TextEditingController _createRoleDescriptionTextController =
//       TextEditingController();
//   bool isCreateRoleDescriptionErrorShow = false;
//
//   List<CheckboxItem> checkboxItems = [
//     CheckboxItem(label: 'Read'),
//     CheckboxItem(label: 'Write'),
//     CheckboxItem(label: 'Create'),
//     CheckboxItem(label: 'Delete'),
//   ];
//   List<CheckboxGroup> checkboxGroups = [
//     CheckboxGroup(
//       title: 'Project Management',
//       items: [
//         CheckboxItem(label: 'Read'),
//         CheckboxItem(label: 'Write'),
//         CheckboxItem(label: 'Create'),
//         CheckboxItem(label: 'Delete'),
//       ],
//     ),
//     CheckboxGroup(
//       title: 'Design Editor',
//       items: [
//         CheckboxItem(label: 'Read'),
//         CheckboxItem(label: 'Write'),
//         CheckboxItem(label: 'Create'),
//         CheckboxItem(label: 'Delete'),
//       ],
//     ),
//     CheckboxGroup(
//       title: 'Assets Library',
//       items: [
//         CheckboxItem(label: 'Read'),
//         CheckboxItem(label: 'Write'),
//         CheckboxItem(label: 'Create'),
//         CheckboxItem(label: 'Delete'),
//       ],
//     ),
//     CheckboxGroup(
//       title: 'Team Collabration',
//       items: [
//         CheckboxItem(label: 'Read'),
//         CheckboxItem(label: 'Write'),
//         CheckboxItem(label: 'Create'),
//         CheckboxItem(label: 'Delete'),
//       ],
//     ),
//   ];
//   List<String> roles = [
//     "Admin",
//     "Member",
//     "Guest",
//     "Website Designer",
//     "CMS Admin"
//   ];
//
//   @override
//   void initState() {
//     settingBloc = BlocProvider.of<GetSettingBloc>(context);
//     tabController =
//         TabController(vsync: this, length: getTemplateTabsTitle().length);
//     retrieveHiveData();
//     editSelectedRole = stringItems[0];
//     editSelectedStatus = statusItem[0];
//     super.initState();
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
//     return Scaffold(
//       /*appBar: NewHomeAppbarPanel(
//         path: "Dashboard > Project Name",
//         appbar_height: 75.0,
//         onNewProjectTap: () {
//           widget.onNewProjectTap!();
//         },
//         leftItemClickIndex: widget.leftItemClickIndex,
//         onSearch: (value) {
//           if (widget.onSearch != null) {
//             widget.onSearch!(value);
//           }
//         },
//       ),*/
//       body: BlocConsumer<ConnectivityBloc, ConnectivityState>(
//         listener: (context, state) {
//           if (state is ConnectivityLoadSuccess) {
//             if (state.isConnected == false) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(
//                   content: RText(
//                       text: "No Network Connection",
//                       color: Colors.white,
//                       style: TextStyleTypography.typoNormalStyle14),
//                   backgroundColor: Colors.red,
//                 ),
//               );
//             }
//           }
//         },
//         builder: (context, state) {
//           if (state is ConnectivityLoadSuccess) {
//             // isNetworkConnected = state.isConnected;
//             if (state.isConnected == true) {
//               return Stack(
//                 children: [
//                   RContainer(
//                     bgColor: AppThemes.getCardColor(),
//                     child: RColumn(
//                       children: [
//                         SizedBox(
//                           height: 30,
//                         ),
//                         Padding(
//                           padding: EdgeInsets.symmetric(
//                               horizontal:
//                                   (MediaQuery.sizeOf(context).width) / (30)),
//                           child: _customTabView(context),
//                         ),
//                         Padding(
//                           padding: EdgeInsets.symmetric(
//                               horizontal:
//                                   (MediaQuery.sizeOf(context).width) / (30)),
//                           child: RContainer(
//                             height: 1.0,
//                             bgColor: AppThemes.getDividerColor(),
//                             marginBottom: 20,
//                           ),
//                         ),
//                         if (activeIndex == 0) ...[
//                           Expanded(
//                             child: SingleChildScrollView(
//                               child: Padding(
//                                 padding: EdgeInsets.symmetric(
//                                     horizontal:
//                                         (MediaQuery.sizeOf(context).width) /
//                                             (30),
//                                     vertical: 16.0),
//                                 child: profileAccountWidget(),
//                               ),
//                             ),
//                           ),
//                         ] else if (activeIndex == 1) ...[
//                           Expanded(
//                             child: SingleChildScrollView(
//                               child: RContainer(
//                                 height: MediaQuery.of(context).size.height,
//                                 width: MediaQuery.of(context).size.width,
//                                 child: Padding(
//                                   padding: const EdgeInsets.only(
//                                       top: 16, bottom: 16, left: 10),
//                                   child: MembersWidget(
//                                     isProfile: true,
//                                     // onAddMemberTap: widget.onAddMemberTap,
//                                     // onEditMemberRoleTap:
//                                     //     widget.onEditMemberRoleTap,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ] else if (activeIndex == 2) ...[
//                           Visibility(
//                             visible: isEditRole,
//                             replacement: Visibility(
//                               visible: isCreateRole,
//                               replacement: Expanded(
//                                 child: SingleChildScrollView(
//                                   child: RContainer(
//                                     child: Padding(
//                                       padding: const EdgeInsets.only(
//                                         top: 16.0,
//                                         bottom: 16.0,
//                                       ),
//                                       child: profileManageRolls(),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               child: Expanded(
//                                 child: SingleChildScrollView(
//                                   child: RContainer(
//                                     child: Padding(
//                                       padding: const EdgeInsets.only(
//                                           top: 16.0,
//                                           bottom: 16.0,
//                                           left: 10,
//                                           right: 10),
//                                       child: createRoleWidget(),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             child: Expanded(
//                               child: SingleChildScrollView(
//                                 child: RContainer(
//                                   child: Padding(
//                                     padding: const EdgeInsets.only(
//                                         top: 16.0,
//                                         bottom: 16.0,
//                                         left: 10,
//                                         right: 10),
//                                     child: editRoleWidget(),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ] else if (activeIndex == 3) ...[
//                           Expanded(
//                             child: SingleChildScrollView(
//                               child: RContainer(
//                                 child: Padding(
//                                   padding: const EdgeInsets.only(
//                                     top: 16.0,
//                                     bottom: 16.0,
//                                     left: 40,
//                                     right: 50,
//                                   ),
//                                   child: ProfileNotifications(),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ]
//                       ],
//                     ),
//                   ),
//                   Visibility(
//                     visible: isEditAccount,
//                     child: Positioned(
//                       top: 0,
//                       right: 0,
//                       child: Container(
//                         color: AppThemes.getCardColor(),
//                         height: MediaQuery.of(context).size.height,
//                         width: 402,
//                         child: SingleChildScrollView(
//                           child: accountWidgetRightPanel(),
//                         ),
//                       ),
//                     ),
//                   ),
//                   Visibility(
//                     visible: isEditMember,
//                     child: Positioned(
//                       top: 0,
//                       bottom: 0,
//                       right: 0,
//                       child: Container(
//                         color: ColorConstants.black11,
//                         height: MediaQuery.of(context).size.height,
//                         width: 402,
//                         child: SingleChildScrollView(
//                           child: memberWidgetRightpanel(),
//                         ),
//                       ),
//                     ),
//                   ),
//                   Visibility(
//                     visible: isEditroleMember,
//                     child: Positioned(
//                       top: 0,
//                       bottom: 0,
//                       right: 0,
//                       child: Container(
//                         color: ColorConstants.black11,
//                         height: MediaQuery.of(context).size.height,
//                         width: 402,
//                         child: SingleChildScrollView(
//                           child: editRolememberWidgetRightpanel(),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               );
//             } else {
//               return const SizedBox();
//             }
//           } else {
//             return const SizedBox();
//           }
//         },
//       ),
//     );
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
//   void _handleTabSelection(TabController? tabController) {
//     setState(() {
//       activeIndex = tabController!.index;
//       isEditAccount = false;
//       isEditMember = false;
//       isEditroleMember = false;
//       isEditRole = false;
//       isCreateRole = false;
//     });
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
//             text: 'Accounts',
//             style: AppThemes.frontStyle14().copyWith(
//               fontWeight: FontWeight.w500,
//               color: activeIndex == 0
//                   ? AppThemes.getIconColor()
//                   : AppThemes.getTabTextColor(),
//             ),
//           ),
//         ),
//       ),
//       Tab(
//         height: 31,
//         child: Padding(
//           padding: const EdgeInsets.only(
//             left: 16,
//             right: 16,
//           ),
//           child: RText(
//             text: 'All Members',
//             style: AppThemes.frontStyle14().copyWith(
//               fontWeight: FontWeight.w500,
//               color: activeIndex == 1
//                   ? AppThemes.getIconColor()
//                   : AppThemes.getTabTextColor(),
//             ),
//           ),
//         ),
//       ),
//       Tab(
//         height: 31,
//         child: Padding(
//           padding: const EdgeInsets.only(
//             left: 16,
//             right: 16,
//           ),
//           child: RText(
//             text: 'Manage Roles',
//             style: AppThemes.frontStyle14().copyWith(
//               fontWeight: FontWeight.w500,
//               color: activeIndex == 2
//                   ? AppThemes.getIconColor()
//                   : AppThemes.getTabTextColor(),
//             ),
//           ),
//         ),
//       ),
//       Tab(
//         height: 31,
//         child: Padding(
//           padding: const EdgeInsets.only(
//             left: 16,
//             right: 16,
//           ),
//           child: RText(
//             text: 'Notifications',
//             style: AppThemes.frontStyle14().copyWith(
//               fontWeight: FontWeight.w500,
//               color: activeIndex == 3
//                   ? AppThemes.getIconColor()
//                   : AppThemes.getTabTextColor(),
//             ),
//           ),
//         ),
//       ),
//     ];
//   }
//
//   Tab getTab(int index, String text) {
//     return Tab(
//       height: 31,
//       child: Padding(
//         padding: const EdgeInsets.only(
//           left: 16,
//           right: 16,
//         ),
//         child: RText(
//           text: 'Accounts',
//           style: AppThemes.frontStyle14().copyWith(
//             fontWeight: FontWeight.w500,
//             color: activeIndex == 0
//                 ? AppThemes.getIconColor()
//                 : AppThemes.getTabTextColor(),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget editRoleWidget() {
//     return SizedBox(
//       child: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 40),
//           child: RColumn(
//             children: [
//               RText(
//                 text: 'Edit Role',
//                 style: TextStyleTypography.typoSemiBoldStyle18,
//                 color: AppThemes.getIconColor(),
//               ),
//               RText(
//                 text: 'Add and manage new role and its permissions.',
//                 style: TextStyleTypography.typoNormalStyle14,
//                 color: AppThemes.getTabTextColor(),
//               ),
//               const SizedBox(
//                 height: 30.0,
//               ),
//               Form(
//                 key: _editRoleFormKey,
//                 child: RColumn(alignment: Alignment.topLeft, children: [
//                   RText(
//                     text: 'Role Name',
//                     style: TextStyleTypography.typoNormalStyle14
//                         .copyWith(fontWeight: FontWeight.w400),
//                     color: AppThemes.getTabTextColor(),
//                   ),
//                   const SizedBox(
//                     height: 4,
//                   ),
//                   RInputText(
//                     key: _editRoleNameFieldKey,
//                     labelText: '',
//                     controller: _roleNameTextController,
//                     isEndContainerShow: true,
//                     horizontalGap: 20,
//                     height: isRoleNameErrorShow ? 64 : 44,
//                     borderWidth: 0,
//                     borderType: BorderType.Default,
//                     width: double.infinity,
//                     textColor: AppThemes.getTabTextColor(),
//                     color: AppThemes.getTabTextColor(),
//                     errorMessage: "Please enter Role Name",
//                     contentPadding: const EdgeInsets.only(
//                         left: 14.0, top: 10.0, right: 14, bottom: 10),
//                     enabled: true,
//                     cursorColor: AppThemes.getTabTextColor(),
//                     bgColor: isRoleNameErrorShow
//                         ? ColorConstants.transparent
//                         : AppThemes.getBackgroundColor(),
//                     hintTextColor: AppThemes.getTabTextColor(),
//                     hintTextString: 'Role Name',
//                     fontSize: 14,
//                     verticalGap: 14,
//                     focusColor: AppThemes.getTabTextColor(),
//                     cornerRadius: 4,
//                     borderColor: AppThemes.getTabTextColor(),
//                     fontWeight: FontWeight.w400,
//                     inputType: InputType.Text,
//                     isDropDownShow: false,
//                     inputTextSuffixShow: false,
//                     isValidationRequired: true,
//                     onEditingComplete: () {},
//                     onValued: (val) {},
//                   ),
//                   const SizedBox(
//                     height: 30,
//                   ),
//                   RText(
//                     text: 'Description',
//                     style: TextStyleTypography.typoNormalStyle14
//                         .copyWith(fontWeight: FontWeight.w400),
//                     color: AppThemes.getTabTextColor(),
//                   ),
//                   const SizedBox(
//                     height: 4,
//                   ),
//                   RInputText(
//                     key: _editRoleDescriptionFieldKey,
//                     labelText: '',
//                     controller: _roleDescriptionTextController,
//                     isEndContainerShow: true,
//                     horizontalGap: 20,
//                     height: isRoleDescriptionErrorShow ? 64 : 44,
//                     borderWidth: 0,
//                     borderType: BorderType.Default,
//                     width: double.infinity,
//                     textColor: AppThemes.getTabTextColor(),
//                     color: AppThemes.getTabTextColor(),
//                     errorMessage: "Please enter Description",
//                     contentPadding: const EdgeInsets.only(
//                         left: 14.0, top: 10.0, right: 14, bottom: 10),
//                     enabled: true,
//                     cursorColor: AppThemes.getTabTextColor(),
//                     bgColor: isRoleNameErrorShow
//                         ? ColorConstants.transparent
//                         : AppThemes.getBackgroundColor(),
//                     hintTextColor: AppThemes.getTabTextColor(),
//                     hintTextString: 'Description',
//                     fontSize: 14,
//                     verticalGap: 14,
//                     focusColor: AppThemes.getTabTextColor(),
//                     cornerRadius: 4,
//                     borderColor: AppThemes.getTabTextColor(),
//                     fontWeight: FontWeight.w400,
//                     inputType: InputType.Text,
//                     isDropDownShow: false,
//                     inputTextSuffixShow: false,
//                     isValidationRequired: true,
//                     onEditingComplete: () {},
//                     onValued: (val) {},
//                   ),
//                   const SizedBox(
//                     height: 40.0,
//                   ),
//                   RText(
//                     text: 'Permissions',
//                     style: TextStyleTypography.typoNormalStyle18
//                         .copyWith(fontWeight: FontWeight.w600),
//                     color: AppThemes.getIconColor(),
//                   ),
//                   ListView.builder(
//                       shrinkWrap: true,
//                       itemCount: checkboxGroups.length,
//                       itemBuilder: (context, groupIndex) {
//                         final group = checkboxGroups[groupIndex];
//                         return Column(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             const SizedBox(
//                               height: 20.0,
//                             ),
//                             RText(
//                               text: group.title,
//                               style: TextStyleTypography.typoNormalStyle14
//                                   .copyWith(fontWeight: FontWeight.w600),
//                               color: AppThemes.getTabTextColor(),
//                             ),
//                             const SizedBox(
//                               height: 20.0,
//                             ),
//                             Row(
//                               children: group.items.map((item) {
//                                 return Row(
//                                   children: [
//                                     _commonCheckBox(
//                                         value: item.value,
//                                         onChanged: (value) {
//                                           setState(() {
//                                             item.value = value ?? false;
//                                           });
//                                         }),
//                                     const SizedBox(width: 10),
//                                     RText(
//                                       text: item.label,
//                                       style:
//                                           TextStyleTypography.typoNormalStyle14,
//                                       color: AppThemes.getTabTextColor(),
//                                     ),
//                                     const SizedBox(width: 150.0),
//                                   ],
//                                 );
//                               }).toList(),
//                             ),
//                             const SizedBox(
//                               height: 20.0,
//                             ),
//                             Divider(
//                               color: AppThemes.getDividerColor(),
//                               height: 1,
//                             ),
//                           ],
//                         );
//                       }),
//                   const SizedBox(
//                     height: 15,
//                   ),
//                   const SizedBox(
//                     height: 20,
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       BlocListener<GetSettingBloc, SettingState>(
//                         listener: (context, state) {
//                           if (state is NameChangeLoadingState) {
//                           } else {}
//
//                           if (state is NameChangeSuccessState) {
//                           } else if (state is NameChangeErrorState) {}
//                         },
//                         child: InkWell(
//                           onTap: () {
//                             if (isFieldInvalid(_editRoleNameFieldKey)) {
//                               setState(() {
//                                 isRoleNameErrorShow = true;
//                               });
//                             }
//                             if (isFieldInvalid(_editRoleDescriptionFieldKey)) {
//                               setState(() {
//                                 isRoleDescriptionErrorShow = true;
//                               });
//                             }
//                             if (_editRoleFormKey.currentState!.validate()) {
//                               setState(() {
//                                 isRoleNameErrorShow = false;
//                                 isRoleDescriptionErrorShow = true;
//                                 isEditRole = false;
//                               });
//                             }
//                           },
//                           child: RContainer(
//                             height: 44,
//                             width: 170,
//                             alignment: Alignment.center,
//                             decoration: BoxDecoration(
//                                 color: ColorConstants.information0,
//                                 borderRadius: BorderRadius.circular(4),
//                                 border: Border.all(
//                                   width: 1,
//                                   color: ColorConstants.information0,
//                                 )),
//                             child: Align(
//                               alignment: Alignment.center,
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   Visibility(
//                                     visible: settingBloc!.nameLoading,
//                                     child: const SizedBox(
//                                       height: 15,
//                                       width: 15,
//                                       child: CircularProgressIndicator(
//                                         color: ColorConstants.white,
//                                         strokeWidth: 1.5,
//                                       ),
//                                     ),
//                                   ),
//                                   Visibility(
//                                     visible: settingBloc!.nameLoading,
//                                     child: const SizedBox(width: 5),
//                                   ),
//                                   RText(
//                                     text: 'Save Changes',
//                                     style: TextStyleTypography.typoNormalStyle14
//                                         .copyWith(
//                                       color: ColorConstants.white,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ]),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget createRoleWidget() {
//     return SizedBox(
//       child: SingleChildScrollView(
//         child: RColumn(
//           children: [
//             Padding(
//               padding: const EdgeInsets.only(
//                 left: 40,
//                 right: 40,
//               ),
//               child: RText(
//                 text: 'Add New Role',
//                 style: TextStyleTypography.typoSemiBoldStyle18,
//                 color: AppThemes.getIconColor(),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(
//                 left: 40,
//                 right: 40,
//               ),
//               child: RText(
//                 text: 'Add and manage new role and its permissions.',
//                 style: TextStyleTypography.typoNormalStyle14,
//                 color: AppThemes.getTabTextColor(),
//               ),
//             ),
//             const SizedBox(
//               height: 30.0,
//             ),
//             Padding(
//               padding: const EdgeInsets.only(
//                 left: 40,
//                 right: 40,
//               ),
//               child: Form(
//                 key: _createRoleFormKey,
//                 child: RColumn(alignment: Alignment.topLeft, children: [
//                   SizedBox(
//                     child: RRow(
//                       children: [
//                         Expanded(
//                           flex: 50,
//                           child: RColumn(
//                             children: [
//                               RText(
//                                 text: 'Role Name',
//                                 style: TextStyleTypography.typoNormalStyle14
//                                     .copyWith(fontWeight: FontWeight.w400),
//                                 color: AppThemes.getTabTextColor(),
//                               ),
//                               const SizedBox(
//                                 height: 10,
//                               ),
//                               RInputText(
//                                 isSetting: true,
//                                 borderColor: Colors.transparent,
//                                 key: _createRoleNameFieldKey,
//                                 labelText: '',
//                                 controller: _createRoleNameTextController,
//                                 isEndContainerShow: true,
//                                 horizontalGap: 20,
//                                 height: isCreateRoleNameErrorShow ? 53 : 33,
//                                 borderWidth: 0,
//                                 borderType: BorderType.Default,
//                                 width: double.infinity,
//                                 textColor: AppThemes.getIconColor(),
//                                 color: AppThemes.getTabTextColor(),
//                                 errorMessage: "Please enter Role Name",
//                                 contentPadding: const EdgeInsets.only(
//                                     left: 14.0,
//                                     top: 10.0,
//                                     right: 14,
//                                     bottom: 10),
//                                 enabled: true,
//                                 cursorColor: AppThemes.getTabTextColor(),
//                                 bgColor: isCreateRoleNameErrorShow
//                                     ? ColorConstants.transparent
//                                     : AppThemes.getBackgroundColor(),
//                                 hintTextColor: AppThemes.getTabTextColor(),
//                                 hintTextString: 'Role Name',
//                                 fontSize: 12,
//                                 verticalGap: 14,
//                                 focusColor: AppThemes.getTabTextColor(),
//                                 cornerRadius: 4,
//                                 fontWeight: FontWeight.w400,
//                                 inputType: InputType.Text,
//                                 isDropDownShow: false,
//                                 inputTextSuffixShow: false,
//                                 isValidationRequired: true,
//                                 onEditingComplete: () {},
//                                 onValued: (val) {},
//                               ),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(
//                           width: 30,
//                         ),
//                         Expanded(
//                           flex: 50,
//                           child: RColumn(
//                             children: [
//                               RText(
//                                 text: 'Description',
//                                 style: TextStyleTypography.typoNormalStyle14
//                                     .copyWith(fontWeight: FontWeight.w400),
//                                 color: AppThemes.getTabTextColor(),
//                               ),
//                               const SizedBox(
//                                 height: 10,
//                               ),
//                               RInputText(
//                                 isSetting: true,
//                                 borderColor: Colors.transparent,
//                                 key: _createEditRoleDescriptionFieldKey,
//                                 labelText: '',
//                                 controller:
//                                     _createRoleDescriptionTextController,
//                                 isEndContainerShow: true,
//                                 horizontalGap: 20,
//                                 height:
//                                     isCreateRoleDescriptionErrorShow ? 53 : 33,
//                                 borderWidth: 0,
//                                 borderType: BorderType.Default,
//                                 width: double.infinity,
//                                 textColor: AppThemes.getIconColor(),
//                                 color: AppThemes.getTabTextColor(),
//                                 errorMessage: "Please enter Description",
//                                 contentPadding: const EdgeInsets.only(
//                                     left: 14.0,
//                                     top: 10.0,
//                                     right: 14,
//                                     bottom: 10),
//                                 enabled: true,
//                                 cursorColor: AppThemes.getTabTextColor(),
//                                 bgColor: isCreateRoleDescriptionErrorShow
//                                     ? ColorConstants.transparent
//                                     : AppThemes.getBackgroundColor(),
//                                 hintTextColor: AppThemes.getTabTextColor(),
//                                 hintTextString: 'Description',
//                                 fontSize: 12,
//                                 verticalGap: 14,
//                                 focusColor: AppThemes.getTabTextColor(),
//                                 cornerRadius: 4,
//                                 fontWeight: FontWeight.w400,
//                                 inputType: InputType.Text,
//                                 isDropDownShow: false,
//                                 inputTextSuffixShow: false,
//                                 isValidationRequired: true,
//                                 onEditingComplete: () {},
//                                 onValued: (val) {},
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   SizedBox(
//                     height: 36.0,
//                   ),
//                   Divider(
//                     color: AppThemes.getDividerColor(),
//                     height: 1,
//                   ),
//                   const SizedBox(
//                     height: 26,
//                   ),
//                   RText(
//                     text: 'Permission',
//                     style: TextStyleTypography.typoNormalStyle18
//                         .copyWith(fontWeight: FontWeight.w600),
//                     color: AppThemes.getIconColor(),
//                   ),
//                   const SizedBox(
//                     height: 11,
//                   ),
//                   Container(
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.all(Radius.circular(4)),
//                       color: AppThemes.getDividerColor(),
//                     ),
//                     height: 45,
//                     child: Padding(
//                       padding: const EdgeInsets.only(
//                         left: 24,
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           Expanded(
//                             flex: 30,
//                             child: RText(
//                                 text: 'Role Name',
//                                 style: TextStyleTypography.typoMediumStyle14
//                                     .copyWith(fontWeight: FontWeight.w400),
//                                 color: Theme.of(context).colorScheme.onPrimary),
//                           ),
//                           Expanded(
//                             flex: 15,
//                             child: RText(
//                                 text: 'View',
//                                 style: TextStyleTypography.typoMediumStyle14
//                                     .copyWith(fontWeight: FontWeight.w400),
//                                 color: Theme.of(context).colorScheme.onPrimary),
//                           ),
//                           Expanded(
//                             flex: 15,
//                             child: RText(
//                                 text: 'Edit',
//                                 style: TextStyleTypography.typoMediumStyle14
//                                     .copyWith(fontWeight: FontWeight.w400),
//                                 color: Theme.of(context).colorScheme.onPrimary),
//                           ),
//                           Expanded(
//                             flex: 15,
//                             child: RText(
//                                 text: 'Create',
//                                 style: TextStyleTypography.typoMediumStyle14
//                                     .copyWith(fontWeight: FontWeight.w400),
//                                 color: Theme.of(context).colorScheme.onPrimary),
//                           ),
//                           Expanded(
//                             flex: 15,
//                             child: RText(
//                                 text: 'Delete',
//                                 style: TextStyleTypography.typoMediumStyle14
//                                     .copyWith(fontWeight: FontWeight.w400),
//                                 color: Theme.of(context).colorScheme.onPrimary),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 5,
//                   ),
//                   ListView.builder(
//                       shrinkWrap: true,
//                       itemCount: 4,
//                       itemBuilder: (context, groupIndex) {
//                         final group = checkboxGroups[groupIndex];
//                         return Padding(
//                           padding: const EdgeInsets.only(bottom: 4.0),
//                           child: Container(
//                             decoration: BoxDecoration(
//                               borderRadius:
//                                   BorderRadius.all(Radius.circular(4)),
//                               color: AppThemes.getBackgroundColor(),
//                             ),
//                             height: 66,
//                             child: Padding(
//                               padding: const EdgeInsets.only(
//                                 left: 24,
//                               ),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   Expanded(
//                                     flex: 30,
//                                     child: RText(
//                                         text: group.title,
//                                         style: TextStyleTypography
//                                             .typoMediumStyle14
//                                             .copyWith(
//                                                 fontWeight: FontWeight.w400),
//                                         color: Theme.of(context)
//                                             .colorScheme
//                                             .onPrimary),
//                                   ),
//                                   Expanded(
//                                     flex: 15,
//                                     child: Row(
//                                       children: [
//                                         _commonCheckBox(
//                                             value: group.items[0].value,
//                                             onChanged: (value) {
//                                               setState(() {
//                                                 group.items[0].value =
//                                                     value ?? false;
//                                               });
//                                             }),
//                                       ],
//                                     ),
//                                   ),
//                                   Expanded(
//                                     flex: 15,
//                                     child: Row(
//                                       children: [
//                                         _commonCheckBox(
//                                             value: group.items[1].value,
//                                             onChanged: (value) {
//                                               setState(() {
//                                                 group.items[1].value =
//                                                     value ?? false;
//                                               });
//                                             }),
//                                       ],
//                                     ),
//                                   ),
//                                   Expanded(
//                                     flex: 15,
//                                     child: Row(
//                                       children: [
//                                         _commonCheckBox(
//                                             value: group.items[2].value,
//                                             onChanged: (value) {
//                                               setState(() {
//                                                 group.items[2].value =
//                                                     value ?? false;
//                                               });
//                                             }),
//                                       ],
//                                     ),
//                                   ),
//                                   Expanded(
//                                     flex: 15,
//                                     child: Row(
//                                       children: [
//                                         _commonCheckBox(
//                                             value: group.items[3].value,
//                                             onChanged: (value) {
//                                               setState(() {
//                                                 group.items[3].value =
//                                                     value ?? false;
//                                               });
//                                             }),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         );
//                       }),
//                   const SizedBox(
//                     height: 25,
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//                       BlocListener<GetSettingBloc, SettingState>(
//                         listener: (context, state) {
//                           if (state is NameChangeLoadingState) {
//                           } else {}
//
//                           if (state is NameChangeSuccessState) {
//                           } else if (state is NameChangeErrorState) {}
//                         },
//                         child: InkWell(
//                           onTap: () {
//                             if (isFieldInvalid(_createRoleNameFieldKey)) {
//                               setState(() {
//                                 isCreateRoleNameErrorShow = true;
//                               });
//                             }
//                             if (isFieldInvalid(
//                                 _createEditRoleDescriptionFieldKey)) {
//                               setState(() {
//                                 isCreateRoleDescriptionErrorShow = true;
//                               });
//                             }
//                             if (_createRoleFormKey.currentState!.validate()) {
//                               setState(() {
//                                 isCreateRoleNameErrorShow = false;
//                                 isCreateRoleDescriptionErrorShow = true;
//                                 isCreateRole = false;
//                               });
//                             }
//                           },
//                           child: RContainer(
//                             height: 31,
//                             width: 113,
//                             alignment: Alignment.center,
//                             decoration: BoxDecoration(
//                                 color: ColorConstants.information0,
//                                 borderRadius: BorderRadius.circular(4),
//                                 border: Border.all(
//                                   width: 1,
//                                   color: ColorConstants.information0,
//                                 )),
//                             child: Align(
//                               alignment: Alignment.center,
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   Visibility(
//                                     visible: settingBloc!.nameLoading,
//                                     child: const SizedBox(
//                                       height: 15,
//                                       width: 15,
//                                       child: CircularProgressIndicator(
//                                         color: ColorConstants.white,
//                                         strokeWidth: 1.5,
//                                       ),
//                                     ),
//                                   ),
//                                   Visibility(
//                                     visible: settingBloc!.nameLoading,
//                                     child: const SizedBox(width: 5),
//                                   ),
//                                   RText(
//                                     text: 'Create Role',
//                                     style: TextStyleTypography.typoNormalStyle12
//                                         .copyWith(
//                                       color: ColorConstants.white,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ]),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget profileManageRolls() {
//     return SizedBox(
//       child: SingleChildScrollView(
//         child: RColumn(
//           children: [
//             Padding(
//               padding: const EdgeInsets.only(
//                 left: 50,
//                 right: 50,
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       RText(
//                         text: 'Manage Roles',
//                         style: TextStyleTypography.typoSemiBoldStyle18,
//                         color: AppThemes.getIconColor(),
//                       ),
//                       RText(
//                         text: 'Update member roles here.',
//                         style: TextStyleTypography.typoNormalStyle14,
//                         color: AppThemes.getTabTextColor(),
//                       ),
//                     ],
//                   ),
//                   _commonButton(
//                       text: "Add New Role",
//                       iconName: "plus",
//                       onTap: () {
//                         setState(() {
//                           isCreateRole = true;
//                         });
//                       }),
//                 ],
//               ),
//             ),
//             const SizedBox(
//               height: 30.0,
//             ),
//             Padding(
//               padding: const EdgeInsets.only(
//                 left: 50,
//                 right: 50,
//               ),
//               child: RContainer(
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.all(Radius.circular(4)),
//                   color: AppThemes.getDividerColor(),
//                 ),
//                 height: 44,
//                 child: Padding(
//                   padding: const EdgeInsets.only(
//                     left: 24,
//                     right: 24,
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Expanded(
//                           flex: 70,
//                           child: RText(
//                             text: 'Role Name',
//                             style: TextStyleTypography.typoNormalStyle14
//                                 .copyWith(fontWeight: FontWeight.w500),
//                             color: Theme.of(context).colorScheme.onPrimary,
//                           )),
//                       Expanded(
//                           flex: 15,
//                           child: RText(
//                             text: 'Users',
//                             style: TextStyleTypography.typoNormalStyle14
//                                 .copyWith(fontWeight: FontWeight.w500),
//                             color: Theme.of(context).colorScheme.onPrimary,
//                           )),
//                       Expanded(
//                           flex: 15,
//                           child: RText(
//                             text: 'Action',
//                             style: TextStyleTypography.typoNormalStyle14
//                                 .copyWith(fontWeight: FontWeight.w500),
//                             color: Theme.of(context).colorScheme.onPrimary,
//                           )),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(
//               height: 5,
//             ),
//             ListView.builder(
//                 shrinkWrap: true,
//                 itemCount: 10,
//                 itemBuilder: (BuildContext context, int index) {
//                   return Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.only(
//                           left: 50,
//                           right: 50,
//                         ),
//                         child: Column(
//                           children: [
//                             Container(
//                               decoration: BoxDecoration(
//                                 borderRadius:
//                                     BorderRadius.all(Radius.circular(4)),
//                                 color: AppThemes.getBackgroundColor(),
//                               ),
//                               child: Padding(
//                                 padding: const EdgeInsets.symmetric(
//                                     vertical: 10.0, horizontal: 24.0),
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   crossAxisAlignment: CrossAxisAlignment.center,
//                                   children: [
//                                     Expanded(
//                                         flex: 70,
//                                         child: Column(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.start,
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             RText(
//                                               text: "Admin (Co-Owner)",
//                                               style: TextStyleTypography
//                                                   .typoNormalStyle14
//                                                   .copyWith(
//                                                       fontWeight:
//                                                           FontWeight.w700),
//                                               color: AppThemes.getIconColor(),
//                                             ),
//                                             RText(
//                                               text:
//                                                   "Has all permissions and can manage other roles.",
//                                               style: TextStyleTypography
//                                                   .typoNormalStyle14
//                                                   .copyWith(
//                                                       fontWeight:
//                                                           FontWeight.w400),
//                                               color:
//                                                   AppThemes.getTabTextColor(),
//                                             ),
//                                           ],
//                                         )),
//                                     Expanded(
//                                       flex: 15,
//                                       child: RText(
//                                           text: "${2 + index}",
//                                           style: TextStyleTypography
//                                               .typoNormalStyle14
//                                               .copyWith(
//                                                   fontWeight: FontWeight.w700),
//                                           color: ColorConstants.quickSilver),
//                                     ),
//                                     Expanded(
//                                         flex: 15,
//                                         child: Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.start,
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             _commonButton(
//                                                 text: "Edit",
//                                                 onTap: () {
//                                                   setState(() {
//                                                     isEditRole = true;
//                                                   });
//                                                 }),
//                                             const SizedBox(
//                                               width: 10.0,
//                                             ),
//                                             _commonButton(
//                                               text: "Delete",
//                                               foregroundColor:
//                                                   ColorConstants.white,
//                                               backgroundColor: ColorConstants
//                                                   .redRemoveButton,
//                                             )
//                                           ],
//                                         )),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                             Divider(
//                               color: AppThemes.getCardColor(),
//                               height: 3,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   );
//                 }),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget profileAccountWidget() {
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
//                     iconName: "pencil",
//                     text: "Edit"),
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
//                           height: 33,
//                           paddingTop: 7,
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
//                                 style: TextStyleTypography.typoNormalStyle12,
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
//                           height: 33,
//                           paddingTop: 7,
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
//                                 style: TextStyleTypography.typoNormalStyle12,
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
//                       ],
//                     ),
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
//   Widget accountWidgetRightPanel() {
//     OTPFieldData.fieldHeight = 44;
//     OTPFieldData.fieldWidth = 44;
//     OTPFieldData.fieldMiddleSpace = 10;
//     OTPFieldData.fieldOuterPadding =
//         const EdgeInsets.symmetric(vertical: 5, horizontal: 5);
//     return Padding(
//       padding: const EdgeInsets.only(
//           left: 35.0, right: 35.0, top: 20.0, bottom: 20.0),
//       child: RColumn(
//         children: [
//           Row(
//             children: [
//               RText(
//                 text: 'Personal info',
//                 style: TextStyleTypography.typoSemiBoldStyle18.copyWith(
//                   color: AppThemes.getIconColor(),
//                 ),
//                 color: AppThemes.getIconColor(),
//               ),
//               const Spacer(),
//               InkWell(
//                 onTap: () {
//                   setState(() {
//                     isEditAccount = false;
//                   });
//                 },
//                 child: RSVGIcon(
//                   imageName: "cross",
//                   imagePath: "svg",
//                   height: 15.0,
//                   width: 15.0,
//                   color: AppThemes.getTabTextColor(),
//                 ),
//               ),
//             ],
//           ),
//           RText(
//             text: 'Update your photo and personal details here.',
//             style: TextStyleTypography.typoNormalStyle14,
//             color: AppThemes.getTabTextColor(),
//           ),
//           // const Divider(
//           //   color: ColorConstants.white,
//           //   height: 1,
//           // ),
//           const SizedBox(
//             height: 15,
//           ),
//           Form(
//             key: _nameFormKey,
//             child: RColumn(alignment: Alignment.topLeft, children: [
//               RText(
//                 text: 'Change Name',
//                 style: TextStyleTypography.typoNormalStyle14,
//                 color: AppThemes.getTabTextColor(),
//               ),
//               const SizedBox(
//                 height: 15,
//               ),
//               RInputText(
//                 key: _editNameFieldKey,
//                 labelText: '',
//                 controller: _editNameTextController,
//                 isEndContainerShow: true,
//                 horizontalGap: 20,
//                 height: isEditNameErrorShow ? 64 : 44,
//                 borderWidth: 1,
//                 borderType: BorderType.Default,
//                 width: double.infinity,
//                 textColor: isEditNameErrorShow
//                     ? ColorConstants.white
//                     : AppThemes.getTabTextColor(),
//                 color: isEditNameErrorShow
//                     ? ColorConstants.white
//                     : AppThemes.getTabTextColor(),
//                 errorMessage: "Please enter Name",
//                 contentPadding: const EdgeInsets.only(
//                     left: 14.0, top: 10.0, right: 14, bottom: 10),
//                 enabled: true,
//                 cursorColor: isEditNameErrorShow
//                     ? ColorConstants.white
//                     : AppThemes.getTabTextColor(),
//                 bgColor: isEditNameErrorShow
//                     ? ColorConstants.transparent
//                     : AppThemes.getBackgroundColor(),
//                 hintTextColor: isEditNameErrorShow
//                     ? ColorConstants.white
//                     : AppThemes.getTabTextColor(),
//                 hintTextString: '',
//                 fontSize: 14,
//                 verticalGap: 14,
//                 focusColor: AppThemes.getTabTextColor(),
//                 cornerRadius: 4,
//                 borderColor: AppThemes.getTabTextColor(),
//                 fontWeight: FontWeight.w400,
//                 inputType: InputType.Text,
//                 isDropDownShow: false,
//                 inputTextSuffixShow: false,
//                 isValidationRequired: true,
//                 onEditingComplete: () {},
//                 onValued: (val) {},
//               ),
//               const SizedBox(
//                 height: 15,
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Expanded(
//                     child: InkWell(
//                       onTap: () {
//                         setState(() {
//                           _editNameTextController.clear();
//                         });
//                       },
//                       child: RContainer(
//                         height: 44,
//                         width: double.infinity,
//                         alignment: Alignment.center,
//                         decoration: BoxDecoration(
//                             color: Theme.of(context).colorScheme.onPrimary,
//                             borderRadius: BorderRadius.circular(4),
//                             border: Border.all(
//                               width: 1,
//                               color: ColorConstants.gray300,
//                             )),
//                         child: Align(
//                           alignment: Alignment.center,
//                           child: RText(
//                             text: 'Cancel',
//                             style:
//                                 TextStyleTypography.typoNormalStyle14.copyWith(
//                               color: AppThemes.getBackgroundColor(),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(
//                     width: 20,
//                   ),
//                   Expanded(
//                     child: BlocConsumer<GetSettingBloc, SettingState>(
//                       listener: (context, state) {
//                         if (state is NameChangeLoadingState) {
//                           settingBloc!.nameLoading = true;
//                         } else {
//                           settingBloc!.nameLoading = false;
//                         }
//
//                         if (state is NameChangeSuccessState) {
//                           HiveDBService().hiveSetString(
//                               "userName", _editNameTextController.text ?? "");
//                           retrieveHiveData();
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             SnackBar(
//                               content: RText(
//                                 text: "Name changed successfully.",
//                                 color: Colors.white,
//                                 style: TextStyleTypography.typoNormalStyle14,
//                               ),
//                               backgroundColor: Colors.green,
//                             ),
//                           );
//                         } else if (state is NameChangeErrorState) {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             SnackBar(
//                               content: RText(
//                                 text: state.message,
//                                 color: Colors.white,
//                                 style: TextStyleTypography.typoNormalStyle14,
//                               ),
//                               backgroundColor: Colors.red,
//                             ),
//                           );
//                         }
//                       },
//                       builder: (BuildContext context, SettingState state) {
//                         return InkWell(
//                           onTap: () {
//                             if (settingBloc!.nameLoading == true) {
//                             } else {
//                               if (isFieldInvalid(_editNameFieldKey)) {
//                                 setState(() {
//                                   isEditNameErrorShow = true;
//                                 });
//                               }
//                               if (_nameFormKey.currentState!.validate()) {
//                                 setState(() {
//                                   isEditNameErrorShow = false;
//                                   settingBloc!.add(EditNameEvent(
//                                       _editNameTextController.text));
//                                 });
//                               }
//                             }
//                           },
//                           child: RContainer(
//                             height: 44,
//                             width: double.infinity,
//                             alignment: Alignment.center,
//                             decoration: BoxDecoration(
//                                 color: ColorConstants.information0,
//                                 borderRadius: BorderRadius.circular(4),
//                                 border: Border.all(
//                                   width: 1,
//                                   color: ColorConstants.information0,
//                                 )),
//                             child: Align(
//                               alignment: Alignment.center,
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   Visibility(
//                                     visible: settingBloc!.nameLoading,
//                                     child: const SizedBox(
//                                       height: 15,
//                                       width: 15,
//                                       child: CircularProgressIndicator(
//                                         color: ColorConstants.white,
//                                         strokeWidth: 1.5,
//                                       ),
//                                     ),
//                                   ),
//                                   Visibility(
//                                     visible: settingBloc!.nameLoading,
//                                     child: const SizedBox(width: 5),
//                                   ),
//                                   RText(
//                                     text: 'Confirm',
//                                     style: TextStyleTypography.typoNormalStyle14
//                                         .copyWith(
//                                       color: ColorConstants.white,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ]),
//           ),
//           const SizedBox(
//             height: 18,
//           ),
//           Form(
//             key: _passwordFormKey,
//             child: RColumn(
//               alignment: Alignment.topLeft,
//               children: [
//                 RText(
//                   text: 'Set Password',
//                   style: TextStyleTypography.typoNormalStyle14,
//                   color: AppThemes.getTabTextColor(),
//                 ),
//                 const SizedBox(
//                   height: 15,
//                 ),
//                 RInputText(
//                   visibilityOnOffSwitch: true,
//                   suffixIconColor: AppThemes.getTabTextColor(),
//                   key: _editPasswordFieldKey,
//                   labelText: '',
//                   controller: _editPasswordTextController,
//                   isEndContainerShow: true,
//                   height: !isEditPasswordErrorShow ? 44 : 64,
//                   borderWidth: 1,
//                   borderType: BorderType.Default,
//                   width: double.infinity,
//                   textColor: isEditPasswordErrorShow
//                       ? ColorConstants.white
//                       : AppThemes.getTabTextColor(),
//                   color: isEditPasswordErrorShow
//                       ? ColorConstants.white
//                       : AppThemes.getTabTextColor(),
//                   errorMessage: "Please enter the password",
//                   contentPadding: const EdgeInsets.only(
//                       left: 14.0, top: 10.0, right: 14, bottom: 10),
//                   enabled: true,
//                   cursorColor: isEditPasswordErrorShow
//                       ? ColorConstants.white
//                       : AppThemes.getTabTextColor(),
//                   bgColor: isEditPasswordErrorShow
//                       ? ColorConstants.transparent
//                       : AppThemes.getBackgroundColor(),
//                   hintTextColor: isEditPasswordErrorShow
//                       ? ColorConstants.white
//                       : AppThemes.getTabTextColor(),
//                   hintTextString: 'Password',
//                   fontSize: 14,
//                   verticalGap: 14,
//                   focusColor: AppThemes.getTabTextColor(),
//                   cornerRadius: 4,
//                   borderColor: AppThemes.getTabTextColor(),
//                   fontWeight: FontWeight.w400,
//                   inputType: InputType.Password,
//                   isDropDownShow: false,
//                   inputTextSuffixShow: false,
//                   isValidationRequired: true,
//                   onEditingComplete: () {},
//                   minLength: 6,
//                   onValued: (val) {},
//                 ),
//                 const SizedBox(
//                   height: 15,
//                 ),
//                 RInputText(
//                   visibilityOnOffSwitch: true,
//                   suffixIconColor: AppThemes.getTabTextColor(),
//                   key: _createConfirmPasswordFieldKey,
//                   labelText: '',
//                   controller: _confirmPasswordTextController,
//                   isEndContainerShow: true,
//                   height: !isConfirmPasswordErrorShow ? 44 : 64,
//                   borderWidth: 1,
//                   borderType: BorderType.Default,
//                   width: double.infinity,
//                   textColor: isConfirmPasswordErrorShow
//                       ? ColorConstants.white
//                       : AppThemes.getTabTextColor(),
//                   color: isConfirmPasswordErrorShow
//                       ? ColorConstants.white
//                       : AppThemes.getTabTextColor(),
//                   errorMessage: "Please enter the Confirm password",
//                   contentPadding: const EdgeInsets.only(
//                       left: 14.0, top: 10.0, right: 14, bottom: 10),
//                   enabled: true,
//                   cursorColor: isConfirmPasswordErrorShow
//                       ? ColorConstants.white
//                       : AppThemes.getTabTextColor(),
//                   bgColor: isConfirmPasswordErrorShow
//                       ? ColorConstants.transparent
//                       : AppThemes.getBackgroundColor(),
//                   hintTextColor: isConfirmPasswordErrorShow
//                       ? ColorConstants.white
//                       : AppThemes.getTabTextColor(),
//                   hintTextString: 'Confirm Password',
//                   fontSize: 14,
//                   verticalGap: 14,
//                   focusColor: AppThemes.getTabTextColor(),
//                   cornerRadius: 4,
//                   borderColor: AppThemes.getTabTextColor(),
//                   fontWeight: FontWeight.w400,
//                   inputType: InputType.Password,
//                   isDropDownShow: false,
//                   inputTextSuffixShow: false,
//                   isValidationRequired: true,
//                   minLength: 6,
//                   onEditingComplete: () {},
//                   onValued: (val) {},
//                 ),
//                 const SizedBox(
//                   height: 15,
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     Expanded(
//                       child: InkWell(
//                         onTap: () {
//                           setState(() {
//                             _editPasswordTextController.clear();
//                             _confirmPasswordTextController.clear();
//                           });
//                         },
//                         child: RContainer(
//                           height: 44,
//                           width: double.infinity,
//                           alignment: Alignment.center,
//                           decoration: BoxDecoration(
//                               color: Theme.of(context).colorScheme.onPrimary,
//                               borderRadius: BorderRadius.circular(4),
//                               border: Border.all(
//                                 width: 1,
//                                 color: ColorConstants.gray300,
//                               )),
//                           child: Align(
//                             alignment: Alignment.center,
//                             child: RText(
//                               text: 'Cancel',
//                               style: TextStyleTypography.typoNormalStyle14
//                                   .copyWith(
//                                 color: AppThemes.getBackgroundColor(),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(
//                       width: 20,
//                     ),
//                     Expanded(
//                       child: BlocConsumer<GetSettingBloc, SettingState>(
//                         listener: (context, state) {
//                           if (state is PasswordChangeLoadingState) {
//                             settingBloc!.passLoading = true;
//                           } else {
//                             settingBloc!.passLoading = false;
//                           }
//
//                           if (state is PasswordChangeSuccessState) {
//                             Future.delayed(const Duration(milliseconds: 100),
//                                 () async {
//                               await HiveDBService().hiveDeleteString('token');
//                               await HiveDBService().clearAll();
//                               CustomNavigationHelper.router
//                                   .go(CustomNavigationHelper.loginPath);
//                             });
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(
//                                 content: RText(
//                                   text: "Password changed successfully.",
//                                   color: Colors.white,
//                                   style: TextStyleTypography.typoNormalStyle14,
//                                 ),
//                                 backgroundColor: Colors.green,
//                               ),
//                             );
//                           } else if (state is PasswordChangeErrorState) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(
//                                 content: RText(
//                                   text: state.message,
//                                   color: Colors.white,
//                                   style: TextStyleTypography.typoNormalStyle14,
//                                 ),
//                                 backgroundColor: Colors.red,
//                               ),
//                             );
//                           }
//                         },
//                         builder: (BuildContext context, SettingState state) {
//                           return InkWell(
//                             onTap: () {
//                               if (settingBloc!.passLoading) return;
//
//                               if (isFieldInvalid(_editPasswordFieldKey)) {
//                                 setState(() {
//                                   isEditPasswordErrorShow = true;
//                                 });
//                               }
//                               if (isFieldInvalid(
//                                   _createConfirmPasswordFieldKey)) {
//                                 setState(() {
//                                   isConfirmPasswordErrorShow = true;
//                                 });
//                               }
//                               if (_passwordFormKey.currentState!.validate()) {
//                                 setState(() {
//                                   isEditPasswordErrorShow = false;
//                                 });
//                                 setState(() {
//                                   isConfirmPasswordErrorShow = false;
//                                 });
//                               }
//                               if (_editPasswordTextController.text ==
//                                       _confirmPasswordTextController.text &&
//                                   _passwordFormKey.currentState!.validate() &&
//                                   _passwordFormKey.currentState!.validate()) {
//                                 settingBloc!.add(EditPasswordEvent(
//                                     _editPasswordTextController.text,
//                                     _confirmPasswordTextController.text));
//                               } else if (_editPasswordTextController.text !=
//                                   _confirmPasswordTextController.text) {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   SnackBar(
//                                     content: RText(
//                                       text:
//                                           "Password and Confirm password not matched.",
//                                       color: Colors.white,
//                                       style:
//                                           TextStyleTypography.typoNormalStyle14,
//                                     ),
//                                     backgroundColor: Colors.red,
//                                   ),
//                                 );
//                               }
//                             },
//                             child: RContainer(
//                               height: 44,
//                               width: double.infinity,
//                               alignment: Alignment.center,
//                               decoration: BoxDecoration(
//                                 color: ColorConstants.information0,
//                                 borderRadius: BorderRadius.circular(4),
//                                 border: Border.all(
//                                     width: 1,
//                                     color: ColorConstants.information0),
//                               ),
//                               child: Align(
//                                 alignment: Alignment.center,
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   crossAxisAlignment: CrossAxisAlignment.center,
//                                   children: [
//                                     if (settingBloc!.passLoading)
//                                       const SizedBox(
//                                         height: 15,
//                                         width: 15,
//                                         child: CircularProgressIndicator(
//                                           color: ColorConstants.white,
//                                           strokeWidth: 1.5,
//                                         ),
//                                       ),
//                                     if (settingBloc!.passLoading)
//                                       const SizedBox(width: 5),
//                                     RText(
//                                       text: 'Confirm',
//                                       style: TextStyleTypography
//                                           .typoNormalStyle14
//                                           .copyWith(
//                                         color: ColorConstants.white,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(
//             height: 18,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget memberWidgetRightpanel() {
//     return Padding(
//       padding: const EdgeInsets.only(
//           left: 35.0, right: 35.0, top: 20.0, bottom: 20.0),
//       child: RColumn(
//         children: [
//           Row(
//             children: [
//               RText(
//                 text: 'Add New Member',
//                 style: TextStyleTypography.typoSemiBoldStyle18,
//                 color: AppThemes.getIconColor(),
//               ),
//               const Spacer(),
//               InkWell(
//                 onTap: () {
//                   isAddMember.value = false;
//                 },
//                 child: RSVGIcon(
//                   imageName: "cross",
//                   imagePath: "svg",
//                   height: 15.0,
//                   width: 15.0,
//                   color: AppThemes.getTabTextColor(),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(
//             height: 15,
//           ),
//           //  Divider(
//           //   color: Theme.of(context).colorScheme.onPrimary,
//           //   height: 1,
//           // ),
//           Form(
//             key: _editMemberFormKey,
//             child: RColumn(alignment: Alignment.topLeft, children: [
//               RText(
//                 text: 'Name',
//                 style: AppThemes.frontStyle14(),
//                 color: AppThemes.getTabTextColor(),
//               ),
//               const SizedBox(
//                 height: 15,
//               ),
//               RInputText(
//                 containerBgColor: AppThemes.getBackgroundColor(),
//                 key: _editMemberNameFieldKey,
//                 labelText: '',
//                 controller: _memberNameTextController,
//                 isEndContainerShow: true,
//                 horizontalGap: 20,
//                 height: isMemberNameErrorShow ? 64 : 44,
//                 borderWidth: 1,
//                 borderType: BorderType.Default,
//                 width: double.infinity,
//                 textColor: isMemberNameErrorShow
//                     ? Theme.of(context).colorScheme.onPrimary
//                     : AppThemes.getTabTextColor(),
//                 color: isMemberNameErrorShow
//                     ? Theme.of(context).colorScheme.onPrimary
//                     : AppThemes.getTabTextColor(),
//                 errorMessage: "Please enter Member Name",
//                 contentPadding: const EdgeInsets.only(
//                     left: 14.0, top: 10.0, right: 14, bottom: 10),
//                 enabled: true,
//                 cursorColor: isMemberNameErrorShow
//                     ? Theme.of(context).colorScheme.onPrimary
//                     : AppThemes.getTabTextColor(),
//                 bgColor: isMemberNameErrorShow
//                     ? ColorConstants.transparent
//                     : AppThemes.getBackgroundColor(),
//                 hintTextColor: isMemberNameErrorShow
//                     ? Theme.of(context).colorScheme.onPrimary
//                     : AppThemes.getTabTextColor(),
//                 hintTextString: 'Enter Full Name',
//                 fontSize: 14,
//                 verticalGap: 14,
//                 focusColor: Colors.white,
//                 cornerRadius: 4,
//                 borderColor: AppThemes.getTabTextColor(),
//                 fontWeight: FontWeight.w400,
//                 inputType: InputType.Text,
//                 isDropDownShow: false,
//                 inputTextSuffixShow: false,
//                 isValidationRequired: true,
//                 onEditingComplete: () {},
//                 onValued: (val) {},
//               ),
//               const SizedBox(
//                 height: 20,
//               ),
//               RText(
//                 text: 'Email',
//                 style: AppThemes.frontStyle14(),
//                 color: AppThemes.getTabTextColor(),
//               ),
//               const SizedBox(
//                 height: 15,
//               ),
//               RInputText(
//                 key: _editMemberEmailFieldKey,
//                 labelText: '',
//                 controller: _memberMailTextController,
//                 isEndContainerShow: true,
//                 prefixIcon: Padding(
//                   padding: EdgeInsets.only(left: 14.0, right: 8.0),
//                   child: RSVGIcon(
//                     color: AppThemes.getTabTextColor(),
//                     imageName: "mail",
//                     imagePath: "svg",
//                     height: 20.0,
//                     width: 20.0,
//                   ),
//                 ),
//                 prefixBoxContraints: const BoxConstraints(
//                   minWidth: 20,
//                   minHeight: 20,
//                 ),
//                 horizontalGap: 20,
//                 height: !isMemberEmailErrorShow ? 44 : 64,
//                 borderWidth: 1,
//                 borderType: BorderType.Default,
//                 width: double.infinity,
//                 textColor: isMemberEmailErrorShow
//                     ? Theme.of(context).colorScheme.onPrimary
//                     : AppThemes.getTabTextColor(),
//                 color: isMemberEmailErrorShow
//                     ? Theme.of(context).colorScheme.onPrimary
//                     : AppThemes.getTabTextColor(),
//                 errorMessage: "Please enter the Email Id",
//                 contentPadding: const EdgeInsets.only(
//                     left: 14.0, top: 10.0, right: 14, bottom: 10),
//                 enabled: true,
//                 cursorColor: isMemberEmailErrorShow
//                     ? Theme.of(context).colorScheme.onPrimary
//                     : AppThemes.getTabTextColor(),
//                 bgColor: isMemberEmailErrorShow
//                     ? ColorConstants.transparent
//                     : AppThemes.getBackgroundColor(),
//                 hintTextColor: isMemberEmailErrorShow
//                     ? Theme.of(context).colorScheme.onPrimary
//                     : AppThemes.getTabTextColor(),
//                 hintTextString: 'olivia@untitledui.com',
//                 fontSize: 14,
//                 verticalGap: 14,
//                 focusColor: Colors.white,
//                 cornerRadius: 4,
//                 borderColor: AppThemes.getTabTextColor(),
//                 fontWeight: FontWeight.w400,
//                 inputType: InputType.Email,
//                 isDropDownShow: false,
//                 inputTextSuffixShow: false,
//                 isValidationRequired: true,
//                 onEditingComplete: () {},
//                 onValued: (val) {},
//               ),
//               const SizedBox(
//                 height: 20,
//               ),
//               RText(
//                 text: 'Role',
//                 style: AppThemes.frontStyle14(),
//                 color: AppThemes.getTabTextColor(),
//               ),
//               const SizedBox(
//                 height: 15,
//               ),
//               InkWell(
//                 onTap: () {
//                   _showCustomPopupMenu(context, roles, top: 352);
//                 },
//                 child: RContainer(
//                   height: 40,
//                   paddingLeft: 10,
//                   paddingRight: 10,
//                   decoration: ShapeDecoration(
//                     color: AppThemes.getBackgroundColor(),
//                     shape: RoundedRectangleBorder(
//                       side: BorderSide(
//                         width: 0.5,
//                         color: AppThemes.getDividerColor(),
//                       ),
//                       borderRadius: BorderRadius.circular(4),
//                     ),
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.only(right: 0.0),
//                     child: Container(
//                         alignment: Alignment.centerLeft,
//                         width: MediaQuery.sizeOf(context).width,
//                         child: RRow(
//                           children: [
//                             Expanded(
//                               flex: 1,
//                               child: RText(
//                                 text: selectedRoles.isEmpty
//                                     ? "Select Role"
//                                     : selectedRoles.join(","),
//                                 color: AppThemes.getTabTextColor(),
//                                 style: AppThemes.frontStyle14()
//                                     .copyWith(color: ColorConstants.gray900),
//                               ),
//                             ),
//                             RSVGIcon(
//                               imageName: "down_arrow",
//                               imagePath: "svg",
//                               height: 23.12,
//                               width: 23.19,
//                               color: AppThemes.getTabTextColor(),
//                             ),
//                           ],
//                         )),
//                   ),
//                 ),
//               ),
//               const SizedBox(
//                 height: 20,
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Expanded(
//                     child: InkWell(
//                       onTap: () {
//                         setState(() {
//                           _memberNameTextController.clear();
//                           _memberMailTextController.clear();
//                         });
//                       },
//                       child: RContainer(
//                         height: 44,
//                         width: double.infinity,
//                         alignment: Alignment.center,
//                         decoration: BoxDecoration(
//                             color: Theme.of(context).colorScheme.onPrimary,
//                             borderRadius: BorderRadius.circular(4),
//                             border: Border.all(
//                               width: 1,
//                               color: ColorConstants.gray300,
//                             )),
//                         child: Align(
//                           alignment: Alignment.center,
//                           child: RText(
//                             text: 'Cancel',
//                             style: AppThemes.frontStyle14().copyWith(
//                               color: AppThemes.getBackgroundColor(),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(
//                     width: 20,
//                   ),
//                   Expanded(
//                     child: RContainer(
//                       height: 44,
//                       width: double.infinity,
//                       alignment: Alignment.center,
//                       decoration: BoxDecoration(
//                           color: ColorConstants.information0,
//                           borderRadius: BorderRadius.circular(4),
//                           border: Border.all(
//                             width: 1,
//                             color: ColorConstants.information0,
//                           )),
//                       child: Align(
//                         alignment: Alignment.center,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             Visibility(
//                               visible: false,
//                               child: SizedBox(
//                                 height: 15,
//                                 width: 15,
//                                 child: CircularProgressIndicator(
//                                   color:
//                                       Theme.of(context).colorScheme.onPrimary,
//                                   strokeWidth: 1.5,
//                                 ),
//                               ),
//                             ),
//                             Visibility(
//                               visible: false,
//                               child: const SizedBox(width: 5),
//                             ),
//                             RText(
//                               text: 'Send Invite',
//                               style: AppThemes.frontStyle14().copyWith(
//                                 color: ColorConstants.white,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ]),
//           ),
//           const SizedBox(
//             height: 18,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget editRolememberWidgetRightpanel() {
//     bool isPopUpOpen = false;
//     return Padding(
//       padding: const EdgeInsets.only(
//           left: 35.0, right: 35.0, top: 20.0, bottom: 20.0),
//       child: RColumn(
//         children: [
//           Row(
//             children: [
//               RText(
//                   text: 'Edit Details',
//                   style: TextStyleTypography.typoSemiBoldStyle18,
//                   color: ColorConstants.white),
//               const Spacer(),
//               InkWell(
//                 onTap: () {
//                   setState(() {
//                     isEditroleMember = false;
//                   });
//                 },
//                 child: const RSVGIcon(
//                   imageName: "cross",
//                   imagePath: "svg",
//                   height: 15.0,
//                   width: 15.0,
//                   color: ColorConstants.white,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(
//             height: 15,
//           ),
//           const Divider(
//             color: ColorConstants.white,
//             height: 1,
//           ),
//           const SizedBox(
//             height: 15,
//           ),
//           Form(
//             key: _editRoleMemberFormKey,
//             child: RColumn(alignment: Alignment.topLeft, children: [
//               RText(
//                   text: 'Name',
//                   style: TextStyleTypography.typoNormalStyle14,
//                   color: ColorConstants.white),
//               const SizedBox(
//                 height: 15,
//               ),
//               RInputText(
//                 key: _editRoleMemberNameFieldKey,
//                 labelText: '',
//                 controller: _roleMemberNameTextController,
//                 isEndContainerShow: true,
//                 horizontalGap: 20,
//                 height: isRoleMemberNameErrorShow ? 64 : 44,
//                 borderWidth: 1,
//                 borderType: BorderType.Default,
//                 width: double.infinity,
//                 textColor: isRoleMemberNameErrorShow
//                     ? ColorConstants.white
//                     : ColorConstants.gray900,
//                 color: isRoleMemberNameErrorShow
//                     ? ColorConstants.white
//                     : ColorConstants.gray900,
//                 errorMessage: "Please enter Member Name",
//                 contentPadding: const EdgeInsets.only(
//                     left: 14.0, top: 10.0, right: 14, bottom: 10),
//                 enabled: true,
//                 cursorColor: isRoleMemberNameErrorShow
//                     ? ColorConstants.white
//                     : ColorConstants.gray900,
//                 bgColor: isRoleMemberNameErrorShow
//                     ? ColorConstants.transparent
//                     : ColorConstants.white,
//                 hintTextColor: isRoleMemberNameErrorShow
//                     ? ColorConstants.white
//                     : ColorConstants.grayCDCDCD,
//                 hintTextString: 'Full Name',
//                 fontSize: 14,
//                 verticalGap: 14,
//                 focusColor: Colors.white,
//                 cornerRadius: 4,
//                 borderColor: ColorConstants.gray300,
//                 fontWeight: FontWeight.w400,
//                 inputType: InputType.Text,
//                 isDropDownShow: false,
//                 inputTextSuffixShow: false,
//                 isValidationRequired: true,
//                 onEditingComplete: () {},
//                 onValued: (val) {},
//               ),
//               const SizedBox(
//                 height: 20,
//               ),
//               RText(
//                   text: 'Email',
//                   style: TextStyleTypography.typoNormalStyle14,
//                   color: ColorConstants.white),
//               const SizedBox(
//                 height: 15,
//               ),
//               RInputText(
//                 key: _editRoleMemberEmailFieldKey,
//                 labelText: '',
//                 controller: _roleMemberMailTextController,
//                 isEndContainerShow: true,
//                 prefixIcon: const Padding(
//                   padding: EdgeInsets.only(left: 14.0, right: 8.0),
//                   child: RSVGIcon(
//                     imageName: "mail",
//                     imagePath: "svg",
//                     height: 20.0,
//                     width: 20.0,
//                   ),
//                 ),
//                 prefixBoxContraints: const BoxConstraints(
//                   minWidth: 20,
//                   minHeight: 20,
//                 ),
//                 suffixIcon: settingBloc!.isOtpVerified
//                     ? const Padding(
//                         padding: EdgeInsets.only(left: 14.0, right: 8.0),
//                         child: RSVGIcon(
//                           imageName: "check-circle",
//                           imagePath: "svg",
//                           height: 20.0,
//                           width: 20.0,
//                         ),
//                       )
//                     : null,
//                 horizontalGap: 20,
//                 height: !isRoleMemberEmailErrorShow ? 44 : 64,
//                 borderWidth: 1,
//                 borderType: BorderType.Default,
//                 width: double.infinity,
//                 textColor: isRoleMemberEmailErrorShow
//                     ? ColorConstants.white
//                     : ColorConstants.gray900,
//                 color: isRoleMemberEmailErrorShow
//                     ? ColorConstants.white
//                     : ColorConstants.gray900,
//                 errorMessage: "Please enter the Email Id",
//                 contentPadding: const EdgeInsets.only(
//                     left: 14.0, top: 10.0, right: 14, bottom: 10),
//                 enabled: true,
//                 cursorColor: isRoleMemberEmailErrorShow
//                     ? ColorConstants.white
//                     : ColorConstants.gray900,
//                 bgColor: isRoleMemberEmailErrorShow
//                     ? ColorConstants.transparent
//                     : ColorConstants.white,
//                 hintTextColor: isRoleMemberEmailErrorShow
//                     ? ColorConstants.white
//                     : ColorConstants.grayCDCDCD,
//                 hintTextString: 'olivia@untitledui.com',
//                 fontSize: 14,
//                 verticalGap: 14,
//                 focusColor: Colors.white,
//                 cornerRadius: 4,
//                 borderColor: ColorConstants.gray300,
//                 fontWeight: FontWeight.w400,
//                 inputType: InputType.Email,
//                 isDropDownShow: false,
//                 inputTextSuffixShow: false,
//                 isValidationRequired: true,
//                 onEditingComplete: () {},
//                 onValued: (val) {},
//               ),
//               const SizedBox(
//                 height: 20,
//               ),
//               RText(
//                   text: 'Status',
//                   style: TextStyleTypography.typoNormalStyle14,
//                   color: ColorConstants.white),
//               const SizedBox(
//                 height: 15,
//               ),
//               RContainer(
//                 decoration: ShapeDecoration(
//                   color: Colors.white,
//                   shape: RoundedRectangleBorder(
//                     side: const BorderSide(
//                       width: 1,
//                       color: ColorConstants.grayD7D7D7,
//                     ),
//                     borderRadius: BorderRadius.circular(4),
//                   ),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.only(right: 8.0),
//                   child: RDropdown(
//                     height: 44,
//                     width: MediaQuery.sizeOf(context).width,
//                     alignment: Alignment.centerLeft,
//                     selectedValue: editSelectedStatus,
//                     items: statusItem,
//                     hint: editSelectedStatus!,
//                     defaultTextColor: ColorConstants.gray900,
//                     showCheckIcon: false,
//                     cornerRadius: 2,
//                     style: TextStyleTypography.typoNormalStyle14
//                         .copyWith(color: ColorConstants.gray900),
//                     expandIcon: RSVGIcon(
//                       imageName: "direction_up",
//                       imagePath: "svg",
//                       width: 20,
//                       height: 20,
//                       color: Theme.of(context).colorScheme.onPrimary,
//                     ),
//                     icon: RSVGIcon(
//                       imageName: "down_arrow",
//                       imagePath: "svg",
//                       width: 20,
//                       height: 20,
//                       color: Theme.of(context).colorScheme.onPrimary,
//                     ),
//                     itemAsString: (item) => item,
//                     onChanged: (value) {
//                       print("editSelectedStatus#### - $value");
//                       setState(() {
//                         editSelectedStatus = value;
//                       });
//                     },
//                   ),
//                 ),
//               ),
//               const SizedBox(
//                 height: 20,
//               ),
//               RText(
//                   text: 'Role',
//                   style: TextStyleTypography.typoNormalStyle14,
//                   color: ColorConstants.white),
//               const SizedBox(
//                 height: 15,
//               ),
//               InkWell(
//                 onTap: () {
//                   _showCustomPopupMenu(context, roles);
//                 },
//                 child: RContainer(
//                   height: 40,
//                   paddingLeft: 10,
//                   paddingRight: 10,
//                   decoration: ShapeDecoration(
//                     color: Colors.white,
//                     shape: RoundedRectangleBorder(
//                       side: const BorderSide(
//                         width: 1,
//                         color: ColorConstants.grayD7D7D7,
//                       ),
//                       borderRadius: BorderRadius.circular(4),
//                     ),
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.only(right: 0.0),
//                     child: Container(
//                         alignment: Alignment.centerLeft,
//                         width: MediaQuery.sizeOf(context).width,
//                         child: RRow(
//                           children: [
//                             Expanded(
//                               flex: 1,
//                               child: RText(
//                                 text: selectedRoles.isEmpty
//                                     ? "Select Role"
//                                     : selectedRoles.join(","),
//                                 color: ColorConstants.gray900,
//                                 style: TextStyleTypography.typoNormalStyle14
//                                     .copyWith(color: ColorConstants.gray900),
//                               ),
//                             ),
//                             const RSVGIcon(
//                               imageName: "down_arrow",
//                               imagePath: "svg",
//                               height: 23.12,
//                               width: 23.19,
//                               color: ColorConstants.black11,
//                             ),
//                           ],
//                         )
//                         // : RText(
//                         // text: widget.hint,
//                         // color: widget.hint == "Filter By"
//                         //     ? Colors.black
//                         //     : widget.defaultTextColor,
//                         // style: widget.style)),
//                         ),
//                   ),
//                 ),
//               ),
//               const SizedBox(
//                 height: 20,
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Expanded(
//                     child: InkWell(
//                       onTap: () {
//                         setState(() {
//                           _roleMemberNameTextController.clear();
//                           _roleMemberMailTextController.clear();
//                         });
//                       },
//                       child: RContainer(
//                         height: 44,
//                         width: double.infinity,
//                         alignment: Alignment.center,
//                         decoration: BoxDecoration(
//                             color: ColorConstants.white,
//                             borderRadius: BorderRadius.circular(4),
//                             border: Border.all(
//                               width: 1,
//                               color: ColorConstants.gray300,
//                             )),
//                         child: Align(
//                           alignment: Alignment.center,
//                           child: RText(
//                             text: 'Cancel',
//                             style:
//                                 TextStyleTypography.typoNormalStyle14.copyWith(
//                               color: ColorConstants.black,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(
//                     width: 20,
//                   ),
//                   Expanded(
//                     child: BlocListener<GetSettingBloc, SettingState>(
//                       listener: (context, state) {
//                         if (state is NameChangeLoadingState) {
//                         } else {}
//
//                         if (state is NameChangeSuccessState) {
//                         } else if (state is NameChangeErrorState) {}
//                       },
//                       child: InkWell(
//                         onTap: () {
//                           if (isFieldInvalid(_editRoleMemberNameFieldKey)) {
//                             setState(() {
//                               isRoleMemberNameErrorShow = true;
//                             });
//                           }
//                           if (isFieldInvalid(_editRoleMemberEmailFieldKey)) {
//                             setState(() {
//                               isRoleMemberEmailErrorShow = true;
//                             });
//                           }
//                           if (_editRoleMemberFormKey.currentState!.validate()) {
//                             setState(() {
//                               isRoleMemberNameErrorShow = false;
//                               isRoleMemberEmailErrorShow = false;
//                             });
//                           }
//                         },
//                         child: RContainer(
//                           height: 44,
//                           width: double.infinity,
//                           alignment: Alignment.center,
//                           decoration: BoxDecoration(
//                               color: ColorConstants.information0,
//                               borderRadius: BorderRadius.circular(4),
//                               border: Border.all(
//                                 width: 1,
//                                 color: ColorConstants.information0,
//                               )),
//                           child: Align(
//                             alignment: Alignment.center,
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 Visibility(
//                                   visible: settingBloc!.nameLoading,
//                                   child: const SizedBox(
//                                     height: 15,
//                                     width: 15,
//                                     child: CircularProgressIndicator(
//                                       color: ColorConstants.white,
//                                       strokeWidth: 1.5,
//                                     ),
//                                   ),
//                                 ),
//                                 Visibility(
//                                   visible: settingBloc!.nameLoading,
//                                   child: const SizedBox(width: 5),
//                                 ),
//                                 RText(
//                                   text: 'Confirm',
//                                   style: TextStyleTypography.typoNormalStyle14
//                                       .copyWith(
//                                     color: ColorConstants.white,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ]),
//           ),
//           const SizedBox(
//             height: 18,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _commonButton(
//       {void Function()? onTap,
//       String? iconName,
//       required String text,
//       Color backgroundColor = ColorConstants.information0,
//       Color foregroundColor = ColorConstants.white}) {
//     return InkWell(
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
//             if (iconName != null) ...[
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
//
//   Widget _commonCheckBox({
//     required bool value,
//     required void Function(bool)? onChanged,
//   }) {
//     return RCheckBox(
//       value: value,
//       onChanged: onChanged,
//       width: 19,
//       height: 19,
//       border: true,
//       selectionColor: ColorConstants.information0,
//       unSelectionBorderColor: AppThemes.getTabTextColor(),
//       selectionTickColor: ColorConstants.white,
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
//   void _showCustomPopupMenu(BuildContext context, List<String> roles,
//       {int top = 455}) {
//     final RenderBox? renderBox = context.findRenderObject() as RenderBox?;
//
//     if (renderBox == null || !renderBox.attached) {
//       print('Error: RenderBox is null or not attached');
//       return;
//     }
//
//     // Calculate offset for the overlay
//     var offset = renderBox.localToGlobal(Offset.zero);
//
//     // Create the overlay entry
//     _profileOverlayEntry = OverlayEntry(
//       builder: (context) => GestureDetector(
//         behavior: HitTestBehavior.translucent,
//         onTap: () {
//           _removeOverlay();
//         },
//         child: Stack(
//           children: [
//             Positioned(
//               right: offset.dx - 180,
//               top: offset.dy + top,
//               child: Material(
//                 color: Colors.transparent,
//                 child: _buildCustomMenu(context, roles),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//
//     // Insert the overlay entry
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (_profileOverlayEntry != null && Overlay.of(context) != null) {
//         Overlay.of(context).insert(_profileOverlayEntry!);
//       }
//     });
//   }
//
//   Widget _buildCustomMenu(BuildContext context, List<String> roles) {
//     List<String> currentSelected = [];
//     currentSelected.addAll(selectedRoles);
//     return Container(
//       width: 330,
//       height: 170.0,
//       constraints: const BoxConstraints(
//         maxHeight: 270.0,
//       ),
//       decoration: BoxDecoration(
//         color: ColorConstants.black5,
//         borderRadius: BorderRadius.circular(8),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Expanded(
//             child: Container(
//               constraints: const BoxConstraints(
//                   //maxHeight: 170.0,
//                   ),
//               child: ListView.builder(
//                 shrinkWrap: true,
//                 physics: const ClampingScrollPhysics(),
//                 itemCount: roles.length,
//                 itemBuilder: (context, index) {
//                   bool? selected;
//                   return Padding(
//                     padding: const EdgeInsets.only(top: 11.5),
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         const SizedBox(width: 20.0),
//                         _commonCheckBox(
//                             value: selected ??
//                                 selectedRoles.contains(roles[index]),
//                             onChanged: (value) {
//                               if (value) {
//                                 currentSelected.add(roles[index]);
//                               } else {
//                                 currentSelected.remove(roles[index]);
//                               }
//                               selected = value;
//                             }),
//                         const SizedBox(width: 8.0),
//                         RText(
//                           text: roles[index],
//                           style: const TextStyle(
//                             fontWeight: FontWeight.w400,
//                             fontSize: 12,
//                             color: Colors.white,
//                           ),
//                         ),
//                         const SizedBox(width: 6.0),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),
//           const SizedBox(
//             height: 5.0,
//           ),
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               RButton(
//                 isExpanded: false,
//                 width: 300,
//                 text: "Save",
//                 onPressed: () {
//                   selectedRoles = {};
//                   selectedRoles.addAll(currentSelected);
//                   _removeOverlay();
//                   setState(() {});
//                 },
//                 bgColor: Colors.blueAccent,
//               ),
//             ],
//           ),
//           const SizedBox(
//             height: 13.0,
//           )
//         ],
//       ),
//     );
//   }
//
//   void _removeOverlay() {
//     if (_profileOverlayEntry != null) {
//       _profileOverlayEntry!.remove();
//       _profileOverlayEntry = null;
//     }
//   }
//
//   /// Get from gallery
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
// }
