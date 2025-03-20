import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/common_all/commonwidget/common_function.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/common_screen/create_project_popup.dart';
import 'package:sql_manager/modules/home/theme/bloc/bloc.dart';
import 'package:sql_manager/modules/home/theme/bloc/event.dart';
import 'package:sql_manager/modules/home/theme/bloc/state.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/modules/network_connectivity/connectivity_bloc.dart';
import 'package:sql_manager/modules/network_connectivity/connectivity_state.dart';
import 'package:sql_manager/modules/project_dashboard/diagram_dashboard_appbar.dart';
import 'package:sql_manager/modules/project_dashboard/diagram_dashboard_left_panel.dart';
import 'package:sql_manager/modules/project_dashboard/main_boards/project_dashboard.dart';
import 'package:sql_manager/r_widget/r_common_popup_text_field.dart';
import 'package:sql_manager/r_widget/r_container.dart';



Set<String> selectedRoles = {};
class DiagramDashboard extends StatefulWidget {

  final void Function(String)? onSearch;
  const DiagramDashboard({super.key, this.onSearch});

  @override
  State<DiagramDashboard> createState() => _DiagramDashboardWidgetState();
}

class _DiagramDashboardWidgetState extends State<DiagramDashboard> with TickerProviderStateMixin {
  var leftTabIndex = 0;
  var isLeftPanelShow = false;
  var isRightPanelShow = false;
  var isCreateSectionShow = false;
  var leftPanelTitles = "";
  var isProperties = true;

  var createProjectValue = "";
  ValueNotifier<int> leftItemClickIndex = ValueNotifier<int>(0);
  ValueNotifier<String> leftItemSection = ValueNotifier<String>("Main Boards");
  ValueNotifier<String> leftItemName = ValueNotifier<String>("My Diagrams");

  ValueNotifier<bool> isEditRoles = ValueNotifier<bool>(false);
  ValueNotifier<bool> isAddMember = ValueNotifier<bool>(false);
  OverlayEntry? _profileOverlayEntry;


  bool isMemberNameErrorShow = false;
  bool isMemberEmailErrorShow = false;
  bool isRoleMemberNameErrorShow = false;
  bool isRoleMemberEmailErrorShow = false;
  String? editSelectedRole;
  String? editSelectedStatus;
  bool isEditMember = false;
  bool isEditroleMember = false;
  List<String> stringItems = ["Admin, Product Manager, Website Manager",'Admin', 'Product Manager', 'Website Manager'];
  List<String> statusItem = ['Active', 'Inactive'];
  List<String> roles = ['Admin', 'Product Manager', 'Website Manager', "Website Designer", "CMS Editor", "CMS Admin"];


  double appbarSize = 75.0;

  @override
  void initState() {
    editSelectedRole = stringItems[0];
    editSelectedStatus= statusItem[0];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: ColorConstants.transparent,
        appBar: DiagramDashboardAppbarPanel(),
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
              if (state.isConnected == true) {
                return RContainer(
                  //bgColor: AppThemes.getCardColor(),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ValueListenableBuilder<String>(
                        valueListenable: leftItemName,
                        builder: (context, leftItemsName, child) {
                          return  RContainer(
                            bgColor: Theme.of(context).backgroundColor,
                            width: 260,
                            decoration: BoxDecoration(
                              border: Border(
                                right: BorderSide(
                                  color: Theme.of(context).dividerColor,
                                  width: 1,
                                ),
                              ),
                            ),
                            child: DiagramDashboardLeftPanel(
                                onLogoutTapped: () async {},
                                onTapped: (index,sectionName, itemName) {
                                  debugPrint('##### $itemName');
                                  leftItemClickIndex.value = index;
                                  leftItemSection.value = sectionName;
                                  leftItemName.value = itemName;
                                },
                                leftItemsName:leftItemName.value
                            ),
                          );
                        },
                      ),

                      ValueListenableBuilder<String>(
                        valueListenable: leftItemName,
                        builder: (context, leftItemsName, child) {
                          return _bodyWidget(leftItemsName, onNewProjectTap);

                        },
                      ),


                    ],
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
      ),
    );
  }

  onNewProjectTap() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return RCommonPopupTextField(
          isValidationRequired: true,
          title: 'Create New Project',
          labelText: 'Enter Project Name',
          hintText: 'Test Project',
          errorText: 'Please enter the project name',
          projectText: 'Create Project',
          onTap: (value) {
            //  doCreateProject(value!,context);
            /*createProjectValue = value.text;
            onTabCreateProject = 1;
            projectBloc?.add(
              AddItemEvent(createProjectValue),
            );*/
          },
        );
      },
    );
  }

  Widget _bodyWidget(String leftItemsName, VoidCallback onNewProjectTap) {
    return Expanded(
        flex: 1,
        child: ValueListenableBuilder<String>(
          valueListenable: leftItemName,
          builder: (context, leftItemsName, child) {

            return  AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              switchInCurve: Curves.easeInOut,
              switchOutCurve: Curves.easeInOut,
              child: Builder(
                key: ValueKey(
                    leftItemsName), // Ensure proper animation when switching
                builder: (context) {
                  if (leftItemsName == 'My Diagrams') {
                    return ProjectDashboard(
                      createProjectValue: createProjectValue,
                      onNewProjectTap: onNewProjectTap,
                      onMenuTapped: (value) async {
                        leftItemName.value=value;
                      },
                      leftItemClickIndex: leftItemsName,
                      onSearch: (value){

                      },
                    );
                  }
                  else if(leftItemsName == 'Shared with Me'){

                    return RContainer(
                      bgColor: Theme.of(context).colorScheme.onSurface,
                      height: double.infinity,
                      width: double.infinity,
                    );
                  }
                  else if(leftItemsName == 'Kuick'){
                    return RContainer(
                      bgColor: Theme.of(context).colorScheme.onSurface,
                      height: double.infinity,
                      width: double.infinity,
                    );
                  }
                  else if(leftItemsName == 'Project Name'){
                    return RContainer(
                      bgColor: Theme.of(context).colorScheme.onSurface,
                      height: double.infinity,
                      width: double.infinity,
                    );
                  }
                  else if(leftItemsName == 'Create new Project'){
                    return RContainer(
                      bgColor: Theme.of(context).colorScheme.onSurface,
                      height: double.infinity,
                      width: double.infinity,
                    );
                  }

                  // else if (leftItemsName == 'Administration') {
                  //   return SettingsWidget(); // Replace with your custom SEO widget
                  // }
                  /*else if (leftItemsName == 'Profile') {
                    return Stack(
                      children: [
                        SettingsWidget(
                          onNewProjectTap: onNewProjectTap,
                          leftItemClickIndex: 'Profile',
                          onAddMemberTap: (addMemberTap, projectId) {
                            isEditRoles.value = false;
                            isAddMember.value = addMemberTap;
                          },
                          onEditMemberRoleTap:
                              (editRoleTap, projectId, roleId) {
                            isAddMember.value = false;
                            isEditRoles.value = editRoleTap;
                          },
                        ),
                        ValueListenableBuilder<bool>(
                          valueListenable: isAddMember,
                          builder: (context, _isAddMember, child) {
                            return Visibility(
                              visible: _isAddMember,
                              child: Positioned(
                                top: 0,
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  color: AppThemes.getCardColor(),
                                  height: MediaQuery.of(context).size.height,
                                  width: 402,
                                  child: SingleChildScrollView(
                                    child: memberWidgetRightpanel(),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        ValueListenableBuilder<bool>(
                          valueListenable: isEditRoles,
                          builder: (context, _isEditRoles, child) {
                            return Visibility(
                              visible: _isEditRoles,
                              child: Positioned(
                                top: 0,
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  color: AppThemes.getCardColor(),
                                  height: MediaQuery.of(context).size.height,
                                  width: 402,
                                  child: SingleChildScrollView(
                                    child: editRolememberWidgetRightpanel(),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ); // Replace with your custom SEO widget
                  }
                  else if (leftItemsName == 'Management') {
                    return Stack(
                      children: [
                        SettingsWidget(
                          onNewProjectTap: onNewProjectTap,
                          leftItemClickIndex: 'Management',
                          onAddMemberTap: (addMemberTap, projectId) {
                            isEditRoles.value = false;
                            isAddMember.value = addMemberTap;
                          },
                          onEditMemberRoleTap:
                              (editRoleTap, projectId, roleId) {
                            isAddMember.value = false;
                            isEditRoles.value = editRoleTap;
                          },
                        ),
                        ValueListenableBuilder<bool>(
                          valueListenable: isAddMember,
                          builder: (context, _isAddMember, child) {
                            return Visibility(
                              visible: _isAddMember,
                              child: Positioned(
                                top: 0,
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  color: AppThemes.getCardColor(),
                                  height: MediaQuery.of(context).size.height,
                                  width: 402,
                                  child: SingleChildScrollView(
                                    child: memberWidgetRightpanel(),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        ValueListenableBuilder<bool>(
                          valueListenable: isEditRoles,
                          builder: (context, _isEditRoles, child) {
                            return Visibility(
                              visible: _isEditRoles,
                              child: Positioned(
                                top: 0,
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  color: AppThemes.getCardColor(),
                                  height: MediaQuery.of(context).size.height,
                                  width: 402,
                                  child: SingleChildScrollView(
                                    child: editRolememberWidgetRightpanel(),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ); // Replace with your custom Man widget
                  }
                  else if (leftItemsName == 'General Setup') {
                    return GeneralSetup(
                      onNewProjectTap: onNewProjectTap,
                      projects: items,
                      leftItemClickIndex: leftItemsName,
                      onOpenQuickStudioTap: () {
                      },
                    );// Replace with your custom Man widget
                  }
                  else if (leftItemsName == 'Project Overview') {
                    return ProjectOverview(
                      onNewProjectTap: onNewProjectTap,
                      projects: items,
                      leftItemClickIndex: leftItemsName,
                      onOpenQuickStudioTap: () {
                      },
                    );// Replace with your custom Man widget
                  }
                  else if (leftItemsName == 'Domain') {
                    return Domain(
                      onNewProjectTap: onNewProjectTap,
                      projects: items,
                      leftItemClickIndex: leftItemsName,
                      onOpenQuickStudioTap: () {

                      },
                    );
                  }
                  else if (leftItemsName == 'SEO') {
                    return SEO(
                      onNewProjectTap: onNewProjectTap,
                      projects: items,
                      leftItemClickIndex: leftItemsName,
                      onOpenQuickStudioTap: () {

                      },
                    );
                  }
                  else if (leftItemsName == 'Analytics') {
                    return Analytics(
                      leftItemClickIndex: leftItemsName,
                      onNewProjectTap: onNewProjectTap,
                    );
                  }
                  else if (leftItemsName == 'Members') {
                    return Stack(
                      children: [
                        Members(
                          onNewProjectTap: onNewProjectTap,
                          projects: items,
                          leftItemClickIndex: leftItemsName,
                          onAddMemberTap: (addMemberTap, projectId) {
                            isEditRoles.value=false;
                            isAddMember.value = addMemberTap;
                          },
                          onEditMemberRoleTap: (editRoleTap, projectId, roleId) {
                            isAddMember.value=false;
                            isEditRoles.value=editRoleTap;
                          },
                        ),
                        ValueListenableBuilder<bool>(
                          valueListenable: isAddMember,
                          builder: (context, _isAddMember, child) {
                            return  Visibility(
                              visible: _isAddMember,
                              child: Positioned(
                                top: 0,
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  color: AppThemes.getCardColor(),
                                  height: MediaQuery.of(context).size.height,
                                  width: 402,
                                  child: SingleChildScrollView(
                                    child: memberWidgetRightpanel(),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        ValueListenableBuilder<bool>(
                          valueListenable: isEditRoles,
                          builder: (context, _isEditRoles, child) {
                            return  Visibility(
                              visible: _isEditRoles,
                              child: Positioned(
                                top: 0,
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  color: AppThemes.getCardColor(),
                                  height: MediaQuery.of(context).size.height,
                                  width: 402,
                                  child: SingleChildScrollView(
                                    child: editRolememberWidgetRightpanel(),
                                  ),
                                ),
                              ),
                            );
                          },
                        )

                      ],
                    );
                  }
                  else if (leftItemsName == 'Create Forms') {
                    return SEO(
                      onNewProjectTap: onNewProjectTap,
                      projects: items,
                      leftItemClickIndex: leftItemsName,
                      onOpenQuickStudioTap: () {

                      },
                    );
                  }
                  else if (leftItemsName == 'Create Menu') {
                    return SEO(
                      onNewProjectTap: onNewProjectTap,
                      projects: items,
                      leftItemClickIndex: leftItemsName,
                      onOpenQuickStudioTap: () {

                      },
                    );
                  }
                  else if (leftItemsName == 'Lorem Ipsum') {
                    return SEO(
                      onNewProjectTap: onNewProjectTap,
                      projects: items,
                      leftItemClickIndex: leftItemsName,
                      onOpenQuickStudioTap: () {

                      },
                    );
                  }*/
                  else{
                    return RContainer(
                      bgColor: Theme.of(context).colorScheme.onSurface,
                      height: double.infinity,
                      width: double.infinity,
                    );
                  }

                },
              ),
            );
          },
        )

    );
  }


  void _removeOverlay() {
    if (_profileOverlayEntry != null) {
      _profileOverlayEntry!.remove();
      _profileOverlayEntry = null;
    }
  }

  @override
  void dispose() {
    _profileOverlayEntry?.remove();
    _removeOverlay();

    super.dispose();
  }
}



