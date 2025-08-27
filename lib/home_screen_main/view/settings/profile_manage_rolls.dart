// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:website_builder/core/common/common_functions.dart';
// import 'package:website_builder/core/common/constants/constants.dart';
// import 'package:website_builder/core/r_widgets/r_checkBox.dart';
// import 'package:website_builder/core/r_widgets/r_column.dart';
// import 'package:website_builder/core/r_widgets/r_container.dart';
// import 'package:website_builder/core/r_widgets/r_input_text.dart';
// import 'package:website_builder/core/r_widgets/r_row.dart';
// import 'package:website_builder/core/r_widgets/r_svgicon.dart';
// import 'package:website_builder/core/r_widgets/r_text.dart';
// import 'package:website_builder/features/select_template/settings/bloc/setting_bloc.dart';
// import 'package:website_builder/features/select_template/settings/bloc/setting_state.dart';
// import 'package:website_builder/features/select_template/settings/models/checkbox_group.dart';
// import 'package:website_builder/features/select_template/settings/models/checkbox_item.dart';
// import 'package:website_builder/features/theme/data.dart';
//
// class ProfileManageRolls extends StatefulWidget {
//   const ProfileManageRolls({super.key});
//
//   @override
//   State<ProfileManageRolls> createState() => _ProfileManageRollsState();
// }
//
// class _ProfileManageRollsState extends State<ProfileManageRolls> {
//   GetSettingBloc? settingBloc;
//   bool isEditRole = false;
//   static final _editRoleFormKey = GlobalKey<FormState>();
//   final _editRoleNameFieldKey = GlobalKey<FormFieldState>();
//   final TextEditingController _roleNameTextController = TextEditingController();
//   bool isRoleNameErrorShow = false;
//   final _editRoleDescriptionFieldKey = GlobalKey<FormFieldState>();
//   final TextEditingController _roleDescriptionTextController = TextEditingController();
//   bool isRoleDescriptionErrorShow = false;
//
//   bool isCreateRole = false;
//   static final _createRoleFormKey = GlobalKey<FormState>();
//   final _createRoleNameFieldKey = GlobalKey<FormFieldState>();
//   final TextEditingController _createRoleNameTextController = TextEditingController();
//   bool isCreateRoleNameErrorShow = false;
//   final _createEditRoleDescriptionFieldKey = GlobalKey<FormFieldState>();
//   final TextEditingController _createRoleDescriptionTextController = TextEditingController();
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
//
//   ];
//   List<String> roles = ["Admin", "Member", "Guest","Website Designer","CMS Admin"];
//
//   @override
//   Widget build(BuildContext context) {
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
//                   _commonButton(text: "Add New Role",iconName: "plus",onTap: () {
//                     setState(() {
//                       isCreateRole=true;
//                     });
//                   } ),
//                 ],
//               ),
//             ),
//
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
//   Widget _commonCheckBox({required bool value,required  void Function(bool)? onChanged,}){
//     return RCheckBox(
//       value: value,
//       onChanged:onChanged,
//       width: 24,
//       height: 24,
//       border: true,
//       selectionColor: AppThemes.getTabTextColor(),
//       unSelectionBorderColor: AppThemes.getTabTextColor(),
//       selectionTickColor: AppThemes.getPrimaryColor(),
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
//
// }