import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_bloc.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_state.dart';
import 'package:kuick_diagram/project_dashboard/diagram_dashboard_appbar.dart';
import 'package:kuick_diagram/project_dashboard/diagram_dashboard_left_panel.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/connection_creation/create_new_connection.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/model/connection_model.dart';
import 'package:kuick_diagram/project_dashboard/main_boards/project_dashboard.dart';
import 'package:kuick_diagram/r_widget/r_common_popup_text_field.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/workspace/bloc/work_space_bloc.dart';
import 'package:kuick_diagram/workspace/bloc/work_space_event.dart';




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
  ValueNotifier<ConnectionData> connectionData = ValueNotifier<ConnectionData>(const ConnectionData());
  ValueNotifier<bool> isEditRoles = ValueNotifier<bool>(false);
  ValueNotifier<bool> isAddMember = ValueNotifier<bool>(false);
  OverlayEntry? _profileOverlayEntry;


  bool isMemberNameErrorShow = false;
  bool isMemberEmailErrorShow = false;
  bool isRoleMemberNameErrorShow = false;
  bool isRoleMemberEmailErrorShow = false;
  bool isEditMember = false;
  bool isEditroleMember = false;
  List<String> stringItems = ["Admin, Product Manager, Website Manager",'Admin', 'Product Manager', 'Website Manager'];
  List<String> statusItem = ['Active', 'Inactive'];
  List<String> roles = ['Admin', 'Product Manager', 'Website Manager', "Website Designer", "CMS Editor", "CMS Admin"];


  double appbarSize = 75.0;

  @override
  void initState() {
    var workSpaceBloc = BlocProvider.of<WorkSpaceBloc>(context);
    /*workSpaceBloc.add(OnWorkSpaceEvent(
      userDetails: {"email": "asd@yopmail.com", "password": "123456","isRemember":true},
      params: {
        "inputData": {
          "username": "asd@yopmail.com",
          "password": "123456"
        }
      }
    ));*/
    super.initState();
  }
  @override
  void dispose() {
    _profileOverlayEntry?.remove();
    _removeOverlay();
    super.dispose();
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
              // isNetworkConnected = state.isConnected;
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
                            bgColor: Theme.of(context).scaffoldBackgroundColor,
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
                                onLogoutTapped: () async {
                                  doLogout(context, "Are you sure?", "1");
                                },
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
        )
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
        child: ValueListenableBuilder2<String, ConnectionData>(
          first: leftItemName,
          second: connectionData,
          builder: (context, leftItemsName, connection, child) {
            print("leftItemsName:::${leftItemsName}");
            return  AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              switchInCurve: Curves.easeInOut,
              switchOutCurve: Curves.easeInOut,
              child: Builder(
                key: ValueKey(leftItemsName), // Ensure proper animation when switching
                builder: (context) {
                  if (leftItemsName == 'My Diagrams') {
                    return ProjectDashboard(
                      createProjectValue: createProjectValue,
                      onNewProjectTap: onNewProjectTap,
                      onMenuTapped: (value) async {
                        leftItemName.value=value;
                      },
                      leftItemClickIndex: leftItemsName,
                      onSearch: (value){},
                      onNewConnectionTap: (){
                        print("onNewConnectionTap::");
                        leftItemName.value="New Connection";
                      },
                      onEditConnectionTap: (connection){
                        leftItemName.value="Edit Connection";
                        connectionData.value=connection;
                      },
                    );
                  }
                  if (leftItemsName == 'New Connection') {
                    return CreateNewConnection(
                      type:"create",
                      onPageRemoveTap: (){
                        leftItemName.value="My Diagrams";
                      },
                    );
                  }
                  if (leftItemsName == 'Edit Connection') {
                    return CreateNewConnection(
                      type:"edit",
                      connectionData: connection,
                      onPageRemoveTap: (){
                        leftItemName.value="My Diagrams";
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
}



