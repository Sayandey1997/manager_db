
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/common_all/common_function.dart';
import 'package:quick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:quick_diagram/Common/helper/navigation_helper.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/bloc/home_state.dart';
import 'package:quick_diagram/home/common_screen/TableDeletePopup.dart';
import 'package:quick_diagram/home/editor_dashboard/common_view/change_save_popup.dart';
import 'package:quick_diagram/home/editor_dashboard/common_view/rename_table_popup.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/model/tab_index_data.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/new_dashboard.dart';
import 'package:quick_diagram/home/schema_screen/model/dot_pan_end_model.dart';
import 'package:quick_diagram/home/schema_screen/schema_screen.dart';
import 'package:quick_diagram/home/editor_dashboard/browser_view/new_dashboard_common_browser_view.dart';
import 'package:quick_diagram/home/editor_dashboard/structure_view/new_dashboard_structure_view.dart';
import 'package:quick_diagram/home/editor_dashboard/structure_view/structure_column_delete_popup.dart';
import 'package:quick_diagram/home/hive_db_provider.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/model/column_model_class.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_column_model.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_database_model.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_table_model_class.dart';
import 'package:quick_diagram/home/schema_screen/model/node_tap_model.dart';
import 'package:quick_diagram/home/schema_screen/model/position_dot_type_model.dart';
import 'package:quick_diagram/home/schema_screen/model/table_column_height_width_model.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/model/table_model_class.dart';
import 'package:quick_diagram/home/schema_screen/model/table_position_model.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/network_connectivity/connectivity_bloc.dart';
import 'package:quick_diagram/network_connectivity/connectivity_state.dart';
import 'package:quick_diagram/r_widget/r_common_overlay.dart';
import 'package:quick_diagram/r_widget/r_container.dart';
import 'package:quick_diagram/r_widget/r_container_button.dart';
import 'package:quick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import '../../common_view/hex_color.dart';

ValueNotifier<bool> dbNameClick = ValueNotifier<bool>(false);
ValueNotifier<int> selectedItemId = ValueNotifier<int>(-1);
ValueNotifier<double> leftPanelWidth = ValueNotifier<double>(Constants.editorLeftPanelWidth);
class NewDashboardLeftPanel extends StatefulWidget {
  final void Function(double)? onLeftPanelWidthChanged;
  final Function(String?)? onTableMenuItemTapped;
  final Function(String?,Columns)? onTableColumnMenuItemTapped;
  final Function(String)? onTableEditTapped;
  final Function(bool isCreateTable,TableModelClass? node, String tableType, String dbname, String dbId)? onCreateTable;
  final Function(bool isCreateDatabase, String databaseType)? onCreateDatabase;
  TextEditingController? searchController = TextEditingController();
  NewDashboardLeftPanel({super.key,this.onTileTapped,this.onDatabaseNameTapped, this.onCreateTable, this.searchController, this.onTableMenuItemTapped,
    this.onTableColumnMenuItemTapped, this.onTableEditTapped, this.onLeftPanelWidthChanged, this.onCreateDatabase});

  final void Function(bool)? onTileTapped;
  final void Function(bool)? onDatabaseNameTapped;

  @override
  State<NewDashboardLeftPanel> createState() => _NewDashboardLeftPanelState();
}

class _NewDashboardLeftPanelState extends State<NewDashboardLeftPanel> {
  HomeBloc? homeBloc;
  ValueNotifier<List<Database>> filteredDatabasesNotifier = ValueNotifier<List<Database>>([]);
  List<Database> databases = [];
  OverlayEntry? overlayColorTag;
  Offset mouseOffset = Offset.zero;
  Offset tableMenuMouseOffset = Offset.zero;
  Offset colorTagMouseOffset = Offset.zero;
  List<String> tableMenuArray = ['Edit','Rename','Copy', 'Drop'];
  List<String> columnMenuArray = ['Drop', 'Edit'];
  ValueNotifier<bool> isExpanded = ValueNotifier<bool>(true);
  final Map<String, ValueNotifier<bool>> _hoveredMap = {};
  final ValueNotifier<String> _isEditName = ValueNotifier<String>("");
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    homeBloc = BlocProvider.of<HomeBloc>(context);
  }


  @override
  void dispose() {
    if(widget.searchController!=null){
      widget.searchController!.removeListener(_filterSearchResults);  // Clean up listener
      filteredDatabasesNotifier.dispose();
    }
    super.dispose();
  }

  void _filterSearchResults() {
    // Filter the data based on search query
    if (widget.searchController==null || widget.searchController!.text.isEmpty) {
      // If search query is empty, show all items
      filteredDatabasesNotifier.value = List.from(databases);
    } else {
      // Filter the list based on the search query
      filteredDatabasesNotifier.value = databases.where((node) {
        return node.dbName != null && node.dbName!
            .toLowerCase()
            .contains(widget.searchController!.text.toLowerCase());
      }).toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ConnectivityBloc, ConnectivityState>(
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
            return Column(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: RContainer(
                          height: MediaQuery.of(context).size.height,
                          bgColor: AppThemes.canvasBg,
                          child: Column(
                            children: [
                              const SizedBox(
                                height: 23,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 11.0, right: 11.0,),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppThemes.color2,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                                  child: Row(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(left: 12.0, right: 8.0),
                                        child: RSVGIcon(
                                          imageName: "schema_icon",
                                          imagePath: "svg",
                                          height: 16.0,
                                          width: 16.0,
                                          color: AppThemes.color9,
                                        ),
                                      ),
                                      Expanded(
                                        child: Container(
                                          child: RText(
                                            text: "Schema",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              color: AppThemes.color9,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      InkWell(
                                        onTap: () {
                                          isExpanded.value = !isExpanded.value;
                                        },
                                        child: ValueListenableBuilder<bool>(
                                            valueListenable: isExpanded,
                                            builder: (context,currentValue,_) {
                                              return Icon(
                                                currentValue ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                                                color: AppThemes.color9,
                                                size: 24.0, // Custom arrow size
                                              );
                                            }
                                        ),
                                      ),
                                      const SizedBox(width: 8),


                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 6,
                              ),
                              Expanded(
                                child: ValueListenableBuilder<bool>(
                                    valueListenable: isExpanded,
                                    builder: (context,currentValue,_) {
                                      return AnimatedCrossFade(
                                        crossFadeState: currentValue==true ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                                        duration: const Duration(milliseconds: 300),
                                        firstChild: Container(),
                                        secondChild: Container(
                                          constraints: BoxConstraints(
                                            maxHeight: MediaQuery.of(context).size.height * 0.85, // Adjust as needed
                                          ),
                                          child: Column(
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(left:7.0, right:11.0),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Align(
                                                      alignment: Alignment.topLeft,
                                                      child: RContainerButton(
                                                        text: "Add New Database",
                                                        height: 31, // Adjust as needed
                                                        bgColor: ColorConstants.transparent,
                                                        color: ColorConstants.transparent,
                                                        borderRadius: 4.0,
                                                        isIconSvg: true,
                                                        svgIconLeft: RSVGIcon(
                                                          imageName: "plus",
                                                          imagePath: "svg",
                                                          color: Theme.of(context).colorScheme.primaryFixed,
                                                          height: 22,
                                                          width: 22,
                                                        ),
                                                        textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                          fontWeight: FontWeight.w700,
                                                          color: Theme.of(context).colorScheme.primaryFixed,
                                                        ),
                                                        onPressed: () {
                                                          widget.onCreateDatabase!(true,"create");
                                                        },
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              const SizedBox(
                                                height: 8,
                                              ),
                                              BlocBuilder<HomeBloc, HomeState>(
                                                  buildWhen: (previous, current) => previous.databaseList != current.databaseList || previous.isDBLoading != current.isDBLoading,
                                                  builder: (context,state) {
                                                    if (state.isDBLoading!=null && state.isDBLoading == true) {
                                                      return Padding(
                                                          padding: const EdgeInsets.all(8.0),
                                                          child: ListView.builder(
                                                            itemCount: 4,
                                                            shrinkWrap: true,
                                                            itemBuilder: (context, index) {
                                                              return Padding(
                                                                padding: const EdgeInsets.only(left: 22.0, bottom: 8.0),
                                                                child: Shimmer(
                                                                  duration: Duration(seconds: 2),
                                                                  color: Theme.of(context).shadowColor,
                                                                  colorOpacity: 0.3,
                                                                  enabled: true,
                                                                  child: Row(
                                                                    children: [
                                                                      // Icon placeholder
                                                                      Container(
                                                                        width: 14.0,
                                                                        height: 14.0,
                                                                        decoration: BoxDecoration(
                                                                          color: AppThemes.color5,
                                                                          borderRadius: BorderRadius.circular(4),
                                                                        ),
                                                                        child:Center(
                                                                          child: Container(
                                                                            width: 9.0,
                                                                            height: 8.0,
                                                                            decoration: BoxDecoration(
                                                                              color: AppThemes.color4,
                                                                              borderRadius: BorderRadius.circular(4),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      const SizedBox(width: 10),
                                                                      Container(
                                                                        width: 9,
                                                                        height: 10,
                                                                        decoration: BoxDecoration(
                                                                          color: AppThemes.color4,
                                                                          borderRadius: BorderRadius.circular(4),
                                                                        ),
                                                                      ),
                                                                      const SizedBox(width: 10),
                                                                      // Text line placeholder
                                                                      Expanded(
                                                                        child: Container(
                                                                          height: 10.0,
                                                                          decoration: BoxDecoration(
                                                                            color: AppThemes.color4,
                                                                            borderRadius: BorderRadius.circular(4),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      const SizedBox(width: 10),
                                                                      Container(
                                                                        width: 9,
                                                                        height: 10,
                                                                        decoration: BoxDecoration(
                                                                          color: AppThemes.color4,
                                                                          borderRadius: BorderRadius.circular(4),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              );
                                                            },
                                                          )
                                                      );
                                                    }
                                                    else if (state.databaseList!=null && state.databaseList.isNotEmpty) {
                                                      var data = state.databaseList;
                                                      databases = List.from(data);  // Directly assign without fromJson
                                                      filteredDatabasesNotifier.value = List.from(databases);
                                                      if(widget.searchController!=null){
                                                        widget.searchController!.addListener(_filterSearchResults);
                                                      }

                                                      return Expanded(
                                                        child: ScrollConfiguration(
                                                          behavior: MyCustomScrollBehavior(),
                                                          child: SingleChildScrollView(
                                                            scrollDirection: Axis.vertical,
                                                            child: ValueListenableBuilder<List<Database>>(
                                                              valueListenable: filteredDatabasesNotifier,
                                                              builder: (context, filteredDatabases, _) {
                                                                return ListView.builder(
                                                                  padding: EdgeInsets.zero,
                                                                  shrinkWrap: true,
                                                                  itemCount: filteredDatabases.length,
                                                                  itemBuilder: (context, dbIndex) {
                                                                    return  BlocBuilder<HomeBloc, HomeState>(
                                                                        buildWhen: (previous, current) => previous.databaseExpandedNodes != current.databaseExpandedNodes,
                                                                        builder: (context, extendedState) {
                                                                          bool databaseExpanded = extendedState.databaseExpandedNodes[filteredDatabases[dbIndex].id] ?? false;
                                                                          return Padding(
                                                                            padding: const EdgeInsets.only(bottom: 4.0),
                                                                            child: Column(
                                                                              children: [
                                                                                Padding(
                                                                                  padding: const EdgeInsets.only(left:11.0, right:11.0),
                                                                                  child: Row(
                                                                                    children: [
                                                                                      databaseExpanded ?
                                                                                      InkWell(
                                                                                        onTap: () {
                                                                                          context.read<HomeBloc>().add(DatabaseToggleExpansionEvent(filteredDatabases[dbIndex].id!));
                                                                                        },
                                                                                        child: Container(
                                                                                          height: 18,
                                                                                          width: 18,
                                                                                          decoration: BoxDecoration(
                                                                                            color: AppThemes.color5,
                                                                                            borderRadius: BorderRadius.circular(4.0),
                                                                                          ),
                                                                                          child: Padding(
                                                                                            padding: const EdgeInsets.all(4.0),
                                                                                            child: RSVGIcon(
                                                                                              imageName: "minus",
                                                                                              imagePath: "svg",
                                                                                              color: AppThemes.color9,
                                                                                              height: 14,
                                                                                              width: 14,
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      ):
                                                                                      InkWell(
                                                                                        onTap: () {
                                                                                          context.read<HomeBloc>().add(DatabaseToggleExpansionEvent(filteredDatabases[dbIndex].id!));
                                                                                          homeBloc!.add(TablesListEvent(params: {
                                                                                            "inputData": {
                                                                                              "db_name": filteredDatabases[dbIndex].dbName,
                                                                                              "db_id": filteredDatabases[dbIndex].id
                                                                                            }
                                                                                          }));
                                                                                        },
                                                                                        child: Container(
                                                                                          height: 18,
                                                                                          width: 18,
                                                                                          decoration: BoxDecoration(
                                                                                            color: AppThemes.color5,
                                                                                            borderRadius: BorderRadius.circular(4.0),
                                                                                          ),
                                                                                          child: Padding(
                                                                                            padding: const EdgeInsets.all(4.0),
                                                                                            child: RSVGIcon(
                                                                                              imageName: "plus_icon",
                                                                                              imagePath: "svg",
                                                                                              color: AppThemes.color9,
                                                                                              height: 14,
                                                                                              width: 14,
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                      const SizedBox(
                                                                                        width: 2,
                                                                                      ),
                                                                                      RSVGIcon(
                                                                                        imageName: "database_icon",
                                                                                        imagePath: "svg",
                                                                                        height: 26.0,
                                                                                        width: 26.0,
                                                                                        color: AppThemes.color8, // Custom icon color
                                                                                      ),
                                                                                      const SizedBox(
                                                                                        width: 6,
                                                                                      ),
                                                                                      Expanded(
                                                                                        child: InkWell(
                                                                                          onTap: () {
                                                                                            dbNameClick.value=true;
                                                                                            var homeState = context.read<HomeBloc>().state;
                                                                                            Map<String, List<TablePositionModel>> currentPositions = Map.from(homeState.tablePositions);
                                                                                            Map<String, List<TablePositionModel>> initialPositions= initialTablePositions;

                                                                                            List<List<NodeTapModel?>> currentNodeAllTapNotifier = List.from(homeState.nodeTapModelWithRelationPath);
                                                                                            Map<String,List<List<NodeTapModel?>>> initialAllTapNotifier= initialNodeAllTapNotifier;

                                                                                            List<DotPanEndModel?> currentPanEndNotifierState = List.from(homeState.dotPanEndNotifierState);
                                                                                            Map<String,List<DotPanEndModel?>?> initialPanEndNotifierState= initialDotPanEndNotifierState;

                                                                                            final isEqual = areTablePositionsEqual(currentPositions, initialPositions);
                                                                                            final isEqual2 = areNodeAllTapNotifierEqual(currentNodeAllTapNotifier, initialAllTapNotifier);
                                                                                            final isEqual3 = arePanEndNotifierEqual(currentPanEndNotifierState, initialPanEndNotifierState);
                                                                                            if (!isEqual || !isEqual2 || !isEqual3) {
                                                                                              showDialog(
                                                                                              barrierDismissible: false,
                                                                                              context: context,
                                                                                              builder: (BuildContext context) {
                                                                                                return ChangesSaveDialog(
                                                                                                  onCancelTap: () {
                                                                                                    Navigator.pop(context);
                                                                                                    widget.onDatabaseNameTapped!(false);
                                                                                                    homeBloc!.add(DatabaseDetailsEvent(params: {
                                                                                                      "inputData": {
                                                                                                        "db_name": filteredDatabases[dbIndex].dbName,
                                                                                                        "db_id": filteredDatabases[dbIndex].id
                                                                                                      }
                                                                                                    }));
                                                                                                  },
                                                                                                  onOKTap: () {
                                                                                                    Navigator.pop(context);
                                                                                                    schemaDesignSave();
                                                                                                  },
                                                                                                );
                                                                                              },
                                                                                            );
                                                                                            }
                                                                                            else {
                                                                                              widget.onDatabaseNameTapped!(false);
                                                                                              homeBloc!.add(DatabaseDetailsEvent(params: {
                                                                                                "inputData": {
                                                                                                  "db_name": filteredDatabases[dbIndex].dbName,
                                                                                                  "db_id": filteredDatabases[dbIndex].id
                                                                                                }
                                                                                              }));
                                                                                            }


                                                                                          },
                                                                                          child: RText(
                                                                                            text: "${filteredDatabases[dbIndex].dbName}",
                                                                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                                              color: AppThemes.color8, // Custom text color
                                                                                              fontWeight: FontWeight.w500,
                                                                                              fontSize: 14,
                                                                                            ),
                                                                                            overflow: TextOverflow.ellipsis,
                                                                                            maxLines: 1,
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                      databaseExpanded ?
                                                                                      Padding(
                                                                                        padding: const EdgeInsets.only(left:10.0),
                                                                                        child: RContainerButton(
                                                                                          text: "Add Table",
                                                                                          height: 31, // Adjust as needed
                                                                                          bgColor: ColorConstants.transparent,
                                                                                          color: ColorConstants.transparent,
                                                                                          borderRadius: 4.0,
                                                                                          isIconSvg: true,
                                                                                          svgIconLeft: RSVGIcon(
                                                                                            imageName: "plus",
                                                                                            imagePath: "svg",
                                                                                            color: Theme.of(context).colorScheme.primaryFixed,
                                                                                            height: 22,
                                                                                            width: 22,
                                                                                          ),
                                                                                          textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                                                            fontWeight: FontWeight.w700,
                                                                                            color: Theme.of(context).colorScheme.primaryFixed,
                                                                                          ),
                                                                                          onPressed: () {
                                                                                            Constants.dbName = filteredDatabases[dbIndex].dbName ?? "";
                                                                                            Constants.dbId = filteredDatabases[dbIndex].id ?? "";
                                                                                            widget.onCreateTable!(true,null,"create", filteredDatabases[dbIndex].dbName!,filteredDatabases[dbIndex].id!);
                                                                                          },
                                                                                        ),

                                                                                      ):
                                                                                      InkWell(
                                                                                          onTap: () {
                                                                                            Constants.dbName = filteredDatabases[dbIndex].dbName ?? "";
                                                                                            Constants.dbId = filteredDatabases[dbIndex].id ?? "";
                                                                                            homeBloc!.add(TablesListEvent(params: {
                                                                                              "inputData": {
                                                                                                "db_name": filteredDatabases[dbIndex].dbName,
                                                                                                "db_id": filteredDatabases[dbIndex].id
                                                                                              }
                                                                                            }));
                                                                                            context.read<HomeBloc>().add(DatabaseToggleExpansionEvent(filteredDatabases[dbIndex].id!));
                                                                                            widget.onCreateTable!(true,null,"create",filteredDatabases[dbIndex].dbName!,filteredDatabases[dbIndex].id!);
                                                                                          },
                                                                                          child: RSVGIcon(
                                                                                            imageName: "plus",
                                                                                            imagePath: "svg",
                                                                                            color: Theme.of(context).colorScheme.primaryFixed,
                                                                                            height: 20,
                                                                                            width: 20,
                                                                                          )
                                                                                      )
                                                                                    ],
                                                                                  ),
                                                                                ),
                                                                                const SizedBox(
                                                                                  height: 2,
                                                                                ),
                                                                                Padding(
                                                                                  padding: const EdgeInsets.only(left:11.0, right:11.0),
                                                                                  child: Container(
                                                                                      margin: const EdgeInsets.symmetric(vertical: 1.0),
                                                                                      decoration: BoxDecoration(
                                                                                        color:ColorConstants.transparent,
                                                                                        borderRadius: BorderRadius.circular(4),
                                                                                      ),
                                                                                      child: Column(
                                                                                        children: [
                                                                                          databaseExpanded ?Padding(
                                                                                            padding: const EdgeInsets.only(left:12.0),
                                                                                            child: _buildDatabaseExpansionTile(filteredDatabases[dbIndex].dbName,filteredDatabases[dbIndex].id),
                                                                                          ):
                                                                                          Container()
                                                                                          /*AnimatedCrossFade(
                                                                                          firstChild: Container(), // Empty when collapsed
                                                                                          secondChild:  Padding(
                                                                                            padding: const EdgeInsets.only(left:12.0),
                                                                                            child: _buildDatabaseExpansionTile(filteredDatabases[dbIndex].database,filteredDatabases[dbIndex].id),
                                                                                          ),
                                                                                          crossFadeState: databaseExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                                                                                          duration: const Duration(milliseconds: 300), // Custom animation duration
                                                                                        ),*/
                                                                                        ],
                                                                                      )
                                                                                  ),
                                                                                ),



                                                                                /*Padding(
                                                                                padding: const EdgeInsets.only(left:11.0, right:11.0),
                                                                                child: Container(
                                                                                    margin: const EdgeInsets.symmetric(vertical: 2.0),
                                                                                    decoration: BoxDecoration(
                                                                                      color:ColorConstants.transparent,
                                                                                      borderRadius: BorderRadius.circular(4),
                                                                                    ),
                                                                                    child: Column(
                                                                                      children: [
                                                                                        Padding(
                                                                                          padding: const EdgeInsets.only(left:20.0),
                                                                                          child: _buildCustomExpansionTile(filteredDatabases[index], index, filteredDatabases[index],filteredDatabases),
                                                                                        ),
                                                                                      ],
                                                                                    )
                                                                                ),
                                                                              ),*/
                                                                              ],
                                                                            ),
                                                                          );
                                                                        }
                                                                    );
                                                                  },
                                                                );
                                                              },
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                    else {
                                                      return Container();
                                                    }
                                                  }
                                              ),
                                            ],
                                          ),
                                        ),

                                      );
                                    }
                                ),
                              ),

                            ],
                          ),
                        ),
                      ),
                      MouseRegion(
                        cursor: SystemMouseCursors.resizeColumn,
                        child: GestureDetector(
                          onHorizontalDragUpdate: (details) {
                            // Update width while dragging
                            double newWidth = leftPanelWidth.value + details.primaryDelta!;
                            newWidth = newWidth.clamp(300, MediaQuery.sizeOf(context).width/2); // Min 100px, Max width - 100px
                            leftPanelWidth.value = newWidth;
                            widget.onLeftPanelWidthChanged!(leftPanelWidth.value);
                          },
                          child: RContainer(
                            width:1,
                            height: MediaQuery.of(context).size.height,
                            bgColor: Theme.of(context).scaffoldBackgroundColor,
                            decoration: BoxDecoration(
                              border: Border(
                                right: BorderSide(
                                  color: AppThemes.color6,
                                  width: 1,
                                ),
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            );
          } else {
            return const SizedBox();
          }
        } else {
          return const SizedBox();
        }
      },
    );
  }

  Widget _buildDatabaseExpansionTile(String? databaseName, String? databaseId) {
    return BlocBuilder<HomeBloc, HomeState>(
      buildWhen: (previous, current) =>
      previous.tableListMap != current.tableListMap ||
          previous.isTableLoadingMap != current.isTableLoadingMap ||
          previous.expandedNodes != current.expandedNodes,
      builder: (context, states) {
        if (states.isTableLoadingMap[databaseId] == true) {
          return Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.builder(
                itemCount: 4,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(left: 22.0, bottom: 8.0),
                    child: Shimmer(
                      duration: Duration(seconds: 2),
                      color: Theme.of(context).shadowColor,
                      colorOpacity: 0.3,
                      enabled: true,
                      child: Row(
                        children: [
                          // Icon placeholder
                          Container(
                            width: 9,
                            height: 10,
                            decoration: BoxDecoration(
                              color: AppThemes.color5,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(width: 10),
                          // Text line placeholder
                          Expanded(
                            child: Container(
                              height: 10.0,
                              decoration: BoxDecoration(
                                color: AppThemes.color4,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                          // Optional action icons placeholders (if hovered/selected)
                          Row(
                            children: [
                              const SizedBox(width: 10),
                              Container(
                                width: 9,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: AppThemes.color4,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                width: 9,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: AppThemes.color4,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              )
          );
        } else if (states.tableListMap[databaseId] != null &&
            states.tableListMap[databaseId]!.isNotEmpty) {
          return ListView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            itemCount: states.tableListMap[databaseId]!.length,
            itemBuilder: (context, tableIndex) {
              final table = states.tableListMap[databaseId]![tableIndex];
              final table_id = table.id ?? "";
              _hoveredMap.putIfAbsent(table_id, () => ValueNotifier(false));
              final isHoveredNotifier = _hoveredMap[table_id]!;
              final isExpanded = states.expandedNodes[table_id] ?? false;
              print("tablename: ${table.table_name} tableid: ${table.id}  isExpanded: $isExpanded");
              TextEditingController nameController = TextEditingController(text: table.table_name??"");
              return ValueListenableBuilder<bool>(
                valueListenable: isHoveredNotifier,
                builder: (context, isHovered, _) {
                  return BlocBuilder<HomeBloc, HomeState>(
                    buildWhen: (previous, current) =>
                    previous.selectedTable != current.selectedTable,
                    builder: (context, selectedState) {
                      final selectedTableId = selectedState.selectedTable?.id ?? "-1";
                      return Column(
                        children: [
                          InkWell(
                            onTap: () {
                              context.read<HomeBloc>().add(ToggleExpansionEvent(table.id!));
                              if(!isExpanded){
                                Constants.dbName = databaseName ?? "";
                                Constants.dbId = databaseId ?? "";
                                Constants.tableName = table.table_name ?? "";
                                Constants.tableId = table.id ?? "";
                                homeBloc!.add(ColumnsListEvent(params: {
                                  "inputData": {
                                    "db_name": Constants.dbName,
                                    "table_name": table.table_name,
                                    "table_id": table.id,
                                  }
                                }));
                                QueryConstants.queryController.text = "Select * From ${Constants.tableName};";
                                context.read<HomeBloc>().add(SelectNewTableEvent(selectedTable: table),);
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(left: 22.0),
                              child: MouseRegion(
                                onEnter: (_) => isHoveredNotifier.value = true,
                                onExit: (_) => isHoveredNotifier.value = false,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: isHovered || selectedTableId == table.id
                                        ? AppThemes.color2
                                        : ColorConstants.transparent,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 8.0),
                                  child: Row(
                                    children: [
                                      RSVGIcon(
                                        imageName: "tablename_icon",
                                        imagePath: "svg",
                                        height: 26.0,
                                        width: 26.0,
                                        color: AppThemes.color8,
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Row(
                                          children: [
                                            ValueListenableBuilder(
                                                valueListenable: _isEditName,
                                                builder: (context, editValueName, child) {
                                                return Flexible(
                                                  child: Visibility(
                                                    visible: editValueName == table.table_name,
                                                    replacement: InkWell(
                                                      onDoubleTap: () {
                                                        _isEditName.value = table.table_name??"";
                                                      },
                                                      onTap: () {
                                                        Constants.dbName = databaseName ?? "";
                                                        Constants.dbId = databaseId ?? "";
                                                        Constants.tableName = table.table_name ?? "";
                                                        Constants.tableId = table.id ?? "";
                                                        widget.onTileTapped!(true);
                                                        editQueryStatus.value=false;
                                                        Constants.querySectionHeight = ValueNotifier<double>(200);

                                                        homeBloc!.add(
                                                          BrowseDataEvent(params: {
                                                            "inputData": {
                                                              "db_name": Constants.dbName,
                                                              "table_name":
                                                              table.table_name,
                                                              "table_id": table.id,
                                                              "limit": "25",
                                                              "page": "1",
                                                              "custom_query":
                                                              "Select * From ${table.table_name};",
                                                            }
                                                          }),
                                                        );
                                                        QueryConstants.queryController.text = "Select * From ${Constants.tableName};";
                                                        context.read<HomeBloc>().add(SelectNewTableEvent(selectedTable: table),);


                                                        /* homeBloc!.add(ColumnsListEvent(params: {
                                                        "inputData": {
                                                          "db_name": Constants.dbName,
                                                          "table_name": table.tablesInSqlApp,
                                                          "table_id": table.id,
                                                        }
                                                      }));*/


                                                      },
                                                      child: RText(
                                                        text: table.table_name ?? "",
                                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                          color: AppThemes.color8,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 14,
                                                        ),
                                                        overflow: TextOverflow.ellipsis,
                                                      ),
                                                    ),
                                                    child: SizedBox(
                                                      height: 24,
                                                      child: TextFormField(
                                                        onTapOutside: (event) async {
                                                          _isEditName.value = "";
                                                          context.read<HomeBloc>().add(SelectNewTableEvent(selectedTable: table),);
                                                          Future.delayed(const Duration(milliseconds: 0), () {
                                                            homeBloc!.add(RenameTableEvent(params: {
                                                              "inputData": {
                                                                "db_name": Constants.dbName,
                                                                "db_id": Constants.dbId,
                                                                "old_table_name": table.table_name,
                                                                "new_table_name": nameController.text
                                                              }
                                                            }));
                                                          });



                                                        },
                                                        onEditingComplete: () async {
                                                          _isEditName.value = "";
                                                          context.read<HomeBloc>().add(SelectNewTableEvent(selectedTable: table),);
                                                          Future.delayed(const Duration(milliseconds: 0), () {
                                                            homeBloc!.add(RenameTableEvent(params: {
                                                              "inputData": {
                                                                "db_name": Constants.dbName,
                                                                "db_id": Constants.dbId,
                                                                "old_table_name": table.table_name,
                                                                "new_table_name": nameController.text
                                                              }
                                                            }));
                                                          });

                                                        },
                                                        style: AppThemes.frontStyle12().copyWith(color: AppThemes.color9),
                                                        decoration: InputDecoration(
                                                          contentPadding: EdgeInsets.only(left: 10),
                                                          border: OutlineInputBorder(
                                                            borderSide: BorderSide(color:AppThemes.color5),
                                                            borderRadius: BorderRadius.all(Radius.circular(4)),
                                                          ),
                                                          enabledBorder: OutlineInputBorder(
                                                            borderSide: BorderSide(color:AppThemes.color4),
                                                            borderRadius: BorderRadius.all(Radius.circular(4)),
                                                          ),
                                                          focusedBorder: OutlineInputBorder(
                                                            borderSide: BorderSide(color:AppThemes.appBlueColor),
                                                            borderRadius: BorderRadius.all(Radius.circular(4)),
                                                          ),
                                                        ),
                                                        controller: nameController,
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              }
                                            ),
                                            const SizedBox(width: 6),
                                            Padding(
                                              padding: const EdgeInsets.only(top: 4.0),
                                              child: RSVGIcon(
                                                imageName: "dot",
                                                imagePath: "svg",
                                                height: 6.0,
                                                width: 6.0,
                                                color: AppThemes.commonTableColor,
                                              ),
                                            ),
                                            const SizedBox(width: 8.0),
                                          ],
                                        ),
                                      ),
                                      if (isHovered || selectedTableId == table.id)
                                        Row(
                                          children: [
                                            InkWell(
                                              onTap: () {
                                                context.read<HomeBloc>().add(ToggleExpansionEvent(table.id!));
                                                if (!isExpanded) {
                                                  homeBloc!.add(
                                                    ColumnsListEvent(params: {
                                                      "inputData": {
                                                        "db_name": databaseName,
                                                        "table_name": table.table_name,
                                                        "table_id": table.id,
                                                      }
                                                    }),
                                                  );

                                                  QueryConstants.queryController.text = "Select * From ${table.table_name};";
                                                }
                                              },
                                              child: Icon(
                                                isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                                                color: AppThemes.color8,
                                                size: 24.0,
                                              ),
                                            ),
                                            const SizedBox(width: 5.0),
                                            RPopupMenuButton(
                                              tooltip: "",
                                              constraints: BoxConstraints.tightFor(width: 100),
                                              offset: Offset(22, -4),
                                              position:PopupMenuPosition.over,
                                              padding: EdgeInsets.zero,
                                              backgroundColor: AppThemes.color5,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(4.0),
                                                side: BorderSide(
                                                  color: AppThemes.color4, width: 0.8,
                                                ),
                                              ),
                                              children: List.generate(
                                                  tableMenuArray.length,
                                                      (index) {
                                                    return GestureDetector(
                                                      onTap: (){
                                                        print("MenuTapped::${tableMenuArray[index]}");
                                                        if (Navigator.canPop(context)) {
                                                          Navigator.of(context, rootNavigator: true).pop();
                                                        }
                                                        WidgetsBinding.instance.addPostFrameCallback((_) {
                                                          if (!context.mounted) return;
                                                          final item = tableMenuArray[index];
                                                          if (item == "Drop") {
                                                            Constants.dbName = databaseName ?? "";
                                                            Constants.dbId = databaseId ?? "";
                                                            Constants.tableName = table.table_name ?? "";
                                                            Constants.tableId = table.id ?? "";
                                                            QueryConstants.queryController.text = "Select * From $table.table_name;";
                                                            showDialog(
                                                              barrierDismissible: false,
                                                              context: context,
                                                              useRootNavigator: true,
                                                              builder: (dialogContext) {
                                                                return AlertDialog(
                                                                  backgroundColor: Colors.transparent,
                                                                  contentPadding: EdgeInsets.zero,
                                                                  content: BlocListener<HomeBloc, HomeState>(
                                                                    listenWhen: (previous, current) =>
                                                                    (previous.tableDeleteLoading != current.tableDeleteLoading) &&
                                                                        (previous.tableListMap!= current.tableListMap),
                                                                    listener: (ctx, state) {
                                                                      print("state.tableDeleteLoading: ${state.tableDeleteLoading}");
                                                                      if (Navigator.canPop(dialogContext)) {
                                                                        Navigator.of(dialogContext).pop(); // safer pop
                                                                      }
                                                                    },
                                                                    child: TableDeletePopup(
                                                                      onCancelTap: () {
                                                                        if (Navigator.canPop(dialogContext)) {
                                                                          Navigator.of(dialogContext).pop();
                                                                        }
                                                                      },
                                                                      onDeleteTap: () {
                                                                        final homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
                                                                        homeBloc.add(TableDeleteEvent(params: {
                                                                          "inputData": {
                                                                            "db_name": Constants.dbName,
                                                                            "table_name": Constants.tableName,
                                                                            "action_type": "execute"
                                                                          }
                                                                        }));
                                                                      },
                                                                      title: "Drop Table?",
                                                                      message: "Are you sure you want to drop the table?",
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                            );

                                                          }
                                                          else if (item == "Copy") {
                                                            Constants.dbName = databaseName ?? "";
                                                            Constants.dbId = databaseId ?? "";
                                                            Constants.tableName = table.table_name ?? "";
                                                            Constants.tableId = table.id ?? "";
                                                            QueryConstants.queryController.text = "Select * From $table.table_name;";
                                                            homeBloc!.add(CopyTableEvent(
                                                                params: {
                                                                  "inputData": {
                                                                    "db_name": Constants.dbName,
                                                                    "table_name": Constants.tableName,
                                                                  }

                                                                }
                                                            ));
                                                          }
                                                          else if (item == "Edit") {
                                                            Constants.dbName = databaseName ?? "";
                                                            Constants.dbId = databaseId ?? "";
                                                            Constants.tableItem = table.toString();
                                                            Constants.tableName = table.table_name ?? "";
                                                            Constants.tableId = table.id ?? "";
                                                            QueryConstants.queryController.text = "Select * From ${table.table_name};";
                                                            columnModificationType = "structureEdit";
                                                            widget.onTableEditTapped!("structureEdit");
                                                            context.read<HomeBloc>().add(SelectNewTableEvent(selectedTable: table),);
                                                          }
                                                          else if (item == "Rename") {
                                                            Constants.dbName = databaseName ?? "";
                                                            Constants.dbId = databaseId ?? "";
                                                            Constants.tableItem = table.toString();
                                                            Constants.tableName = table.table_name ?? "";
                                                            Constants.tableId = table.id ?? "";
                                                            QueryConstants.queryController.text = "Select * From ${table.table_name};";
                                                            showDialog(
                                                              barrierDismissible: false,
                                                              context: context,
                                                              useRootNavigator: true,
                                                              builder: (dialogContext) {
                                                                return AlertDialog(
                                                                  backgroundColor: Colors.transparent,
                                                                  contentPadding: EdgeInsets.zero,
                                                                  content: BlocListener<HomeBloc, HomeState>(
                                                                    listenWhen: (previous, current) =>
                                                                    previous.renameTableLoading != current.renameTableLoading
                                                                        && (previous.tableListMap != current.tableListMap),
                                                                    listener: (ctx, state) {
                                                                      if (Navigator.canPop(dialogContext)) {
                                                                        activeIndex.value = TabIndexData(0,"");
                                                                        tabController!.animateTo(0);
                                                                        Navigator.of(dialogContext).pop();
                                                                      }
                                                                    },
                                                                    child: RenameTablePopup(
                                                                      onTap: (value) {},
                                                                      tableName: table.table_name ?? "",
                                                                      table: table,
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                            );
                                                          }
                                                        });

                                                      },
                                                      child: Container(
                                                        width: double.infinity,
                                                        padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                                        child: ScrollConfiguration(
                                                          behavior: MyCustomScrollBehavior(),
                                                          child: SingleChildScrollView(
                                                            scrollDirection: Axis.horizontal,
                                                            child: Row(
                                                              children: [
                                                                /*Container(height: 12.0, width: 12.0),
                                                                const SizedBox(width: 8.0),*/
                                                                Text(
                                                                  tableMenuArray[index],
                                                                  style: TextStyle(
                                                                      fontSize: 10,
                                                                      fontWeight: FontWeight.w400,
                                                                      color: AppThemes.color9
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  }),
                                              child: Container(
                                                padding: const EdgeInsets.only(left: 4.0,right: 5.0, top: 4.0, bottom: 4.0),
                                                child: RSVGIcon(
                                                  imageName: "vertical_dot",
                                                  imagePath: "svg",
                                                  height: 14.0,
                                                  width: 5.0,
                                                  color: AppThemes.color8,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          isExpanded ? Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: _buildTableExpansionTile(
                              table.id,
                              table.table_name,
                              table,
                              databaseName,
                              databaseId,
                              isExpanded,
                            ),
                          ) : Container(),
                          /*AnimatedCrossFade(
                            firstChild: Container(),
                            secondChild: Padding(
                              padding: const EdgeInsets.only(left: 20.0),
                              child: _buildTableExpansionTile(
                                table.id,
                                table.tablesInSqlApp,
                                table,
                                databaseName,
                                databaseId,
                                isExpanded,
                              ),
                            ),
                            crossFadeState: isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                            duration: const Duration(milliseconds: 300),
                          ),*/
                        ],
                      );
                    },
                  );
                },
              );
            },
          );
        } else {
          return Container();
        }
      },
    );
  }


  Widget _buildTableExpansionTile(
      String? tableId,
      String? tableName,
      Tables tablesItem,
      String? databaseName,
      String? databaseId,
      bool isExpanded,
      ) {
    return BlocBuilder<HomeBloc, HomeState>(
      buildWhen: (previous, current) =>
      previous.columnListMap != current.columnListMap ||
          previous.isColumnLoadingMap != current.isColumnLoadingMap ||
          previous.selectedRowId != current.selectedRowId,
      builder: (context, states) {
        if (states.isColumnLoadingMap[tableId] == true) {
          return Padding(
            padding: const EdgeInsets.only(top:8.0),
            child: ListView.builder(
              itemCount: 4,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(left: 22.0, bottom: 8.0),
                  child: Shimmer(
                    duration: Duration(seconds: 2),
                    color: Theme.of(context).shadowColor,
                    colorOpacity: 0.3,
                    enabled: true,
                    child: Row(
                      children: [
                        // Icon placeholder
                        Container(
                          width: 9,
                          height: 10,
                          decoration: BoxDecoration(
                            color: Theme.of(context).dividerColor,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        const SizedBox(width: 10),
                        // Text line placeholder
                        Expanded(
                          child: Container(
                            height: 10.0,
                            decoration: BoxDecoration(
                              color: Theme.of(context).dividerColor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                        // Optional action icons placeholders (if hovered/selected)
                        Row(
                          children: [
                            const SizedBox(width: 10),
                            Container(
                              width: 9,
                              height: 10,
                              decoration: BoxDecoration(
                                color: Theme.of(context).dividerColor,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Container(
                              width: 9,
                              height: 10,
                              decoration: BoxDecoration(
                                color: Theme.of(context).dividerColor,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Container(
                              width: 9,
                              height: 10,
                              decoration: BoxDecoration(
                                color: Theme.of(context).dividerColor,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 9,
                              height: 10,
                              decoration: BoxDecoration(
                                color: Theme.of(context).dividerColor,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        }
        else if (states.columnListMap != null && states.columnListMap.isNotEmpty) {
          return ListView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            itemCount: states.columnListMap[tableId]?.length ?? 0,
            itemBuilder: (context, columnIndex) {
              final column = states.columnListMap[tableId]![columnIndex];
              final columnId = column.id ?? "";
              final isSelected = states.selectedRowId == columnId;
              final isPrimaryKey = states.primaryKeyListMap[tableId]?.any((key) => key.id == columnId) ?? false;
              print("isPrimaryKey:: $isPrimaryKey");

              _hoveredMap.putIfAbsent(columnId, () => ValueNotifier(false));
              final isHoveredNotifier = _hoveredMap[columnId]!;

              return StatefulBuilder(
                builder: (context, setState) {
                  return MouseRegion(
                    onEnter: (_) => isHoveredNotifier.value = true,
                    onExit: (_) => isHoveredNotifier.value = false,
                    child: ValueListenableBuilder<bool>(
                      valueListenable: isHoveredNotifier,
                      builder: (context, isHovered, _) {
                        return InkWell(
                          onTap: () {
                            Constants.dbName = databaseName ?? "";
                            Constants.dbId = databaseId ?? "";
                            tableName = tableName ?? "";
                            tableId = tableId ?? "";
                            Constants.tableItem = tablesItem.toString();
                            Constants.columnName = column.name ?? "";
                            Constants.columnItem = column.toString();
                            QueryConstants.queryController.text = "Select * From $tableName;";
                            BlocProvider.of<HomeBloc>(context).add(SelectBothNewColumnAndTable(columnId, tablesItem),);
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(left: 22.0),
                            child: Container(
                              margin: const EdgeInsets.symmetric(vertical: 1.0),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: isHovered || isSelected
                                      ? AppThemes.color2
                                      : ColorConstants.transparent,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 8.0),
                                child: Row(
                                  children: [
                                    RSVGIcon(
                                      imageName: "column_icon",
                                      imagePath: "svg",
                                      height: 25.0,
                                      width: 25.0,
                                      color: AppThemes.color8,
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: RText(
                                        text:
                                        "${column.name} (${column.type ?? "type"})",
                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                          color: AppThemes.color8,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    if (isHovered || isSelected)
                                      Row(
                                        children: [
                                          const SizedBox(width: 5.0),
                                          RSVGIcon(
                                            imageName: "column_id_icon",
                                            imagePath: "svg",
                                            height: 24.0,
                                            width: 24.0,
                                            color: isPrimaryKey ? AppThemes.appBlueColor:AppThemes.color8,
                                          ),
                                          RSVGIcon(
                                            imageName: "star",
                                            imagePath: "svg",
                                            height: 21.0,
                                            width: 21.0,
                                            color: AppThemes.color8,
                                          ),
                                          const SizedBox(width: 5.0),
                                          RSVGIcon(
                                            imageName: "n_image",
                                            imagePath: "svg",
                                            height: 14.0,
                                            width: 14.0,
                                            color: (column.columnNull?.toLowerCase() ?? 'no') == "yes"
                                                ? AppThemes.appBlueColor
                                                : AppThemes.color8,
                                          ),
                                          const SizedBox(width: 8.0),
                                          RPopupMenuButton(
                                            tooltip: "",
                                            constraints: const BoxConstraints.tightFor(width: 100),
                                            offset: Offset(22, -4),
                                            position:PopupMenuPosition.over,
                                            padding: EdgeInsets.zero,
                                            backgroundColor: AppThemes.color5,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(4.0),
                                              side: BorderSide(
                                                color: AppThemes.color4, width: 0.8,
                                              ),
                                            ),
                                            children: List.generate(columnMenuArray.length, (menuIndex) {
                                              return GestureDetector(
                                                onTap: (){
                                                  if (Navigator.canPop(context)) {
                                                    Navigator.of(context, rootNavigator: true).pop();
                                                  }
                                                  WidgetsBinding.instance.addPostFrameCallback((_) {
                                                    if (!context.mounted) return;
                                                    final item = columnMenuArray[menuIndex];
                                                    if (item == "Drop") {
                                                      Constants.dbName = databaseName ?? "";
                                                      Constants.dbId = databaseId ?? "";
                                                      Constants.tableItem = tablesItem.toString();
                                                      Constants.tableName = tableName ?? "";
                                                      Constants.tableId = tableId ?? "";
                                                      Constants.columnName = column.name ?? "";
                                                      Constants.columnId = column.id ?? "";
                                                      Constants.columnItem = column.toString();
                                                      QueryConstants.queryController.text = "Select * From $tableName;";

                                                      List<String> columnNames = [column.name ?? ""];

                                                      // Show the dialog
                                                      showDialog(
                                                        barrierDismissible: false,
                                                        context: context,
                                                        useRootNavigator: true,
                                                        builder: (dialogContext) {
                                                          return AlertDialog(
                                                            backgroundColor: Colors.transparent,
                                                            contentPadding: EdgeInsets.zero,
                                                            content: BlocListener<HomeBloc, HomeState>(
                                                              listenWhen: (previous, current) =>
                                                              (previous.isStructureLoadingMap[Constants.tableId] ?? false) && !(current.isStructureLoadingMap[Constants.tableId] ?? false),
                                                              listener: (ctx, state) {
                                                                removeTapColumnNotifierAndDispatch(Constants.columnId, context);
                                                                removePullColumnNotifierAndDispatch(Constants.columnId, context);
                                                                if (Navigator.canPop(dialogContext)) {
                                                                  Navigator.of(dialogContext).pop();
                                                                }
                                                              },
                                                              child: StructureColumnDeletePopup(
                                                                onCancelTap: () {
                                                                  if (Navigator.canPop(dialogContext)) {
                                                                    Navigator.of(dialogContext).pop();
                                                                  }
                                                                },
                                                                onDeleteTap: () {
                                                                  final homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
                                                                  homeBloc.add(StructureColumnDeleteEvent(params: {
                                                                    "inputData": {
                                                                      "db_name": Constants.dbName,
                                                                      "table_name": Constants.tableName,
                                                                      "table_id": Constants.tableId,
                                                                      "modification_type": "drop",
                                                                      "action_type": "execute",
                                                                      "drop_columns": columnNames
                                                                    }
                                                                  }));
                                                                },
                                                                title: "Drop Column?",
                                                                message: "Are you sure you want to drop this column?",
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      );

                                                    }
                                                    else if (item == "Edit") {
                                                      // Prepare constants
                                                      Constants.dbName = databaseName ?? "";
                                                      Constants.dbId = databaseId ?? "";
                                                      Constants.tableItem = tablesItem.toString();
                                                      Constants.tableName = tableName ?? "";
                                                      Constants.tableId = tableId ?? "";
                                                      Constants.columnName = column.name ?? "";
                                                      Constants.columnItem = column.toString();
                                                      QueryConstants.queryController.text = "Select * From $tableName;";
                                                      columnModificationType = "structureEdit";

                                                      // Access the column data
                                                      final homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
                                                      final homeState = homeBloc.state;
                                                      widget.onTableColumnMenuItemTapped!("structureEdit", column);
                                                    }
                                                  });

                                                },
                                                child: Container(
                                                  width: double.infinity,
                                                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                                  child: ScrollConfiguration(
                                                    behavior: MyCustomScrollBehavior(),
                                                    child: SingleChildScrollView(
                                                      scrollDirection: Axis.horizontal,
                                                      child: Row(
                                                        children: [
                                                          Text(
                                                            columnMenuArray[menuIndex],
                                                            style: TextStyle(
                                                                fontSize: 10,
                                                                fontWeight: FontWeight.w400,
                                                                color: AppThemes.color9
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }),
                                            child: IgnorePointer(
                                              ignoring: true,
                                              child: Container(
                                                padding: const EdgeInsets.only(left: 4.0,right: 5.0, top: 4.0, bottom: 4.0),
                                                child: RSVGIcon(
                                                  imageName: "vertical_dot",
                                                  imagePath: "svg",
                                                  height: 14.0,
                                                  width: 8.0,
                                                  color: AppThemes.color8,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              );
            },
          );
        } else {
          return Container();
        }
      },
    );
  }

  /*Widget _buildCustomExpansionTile(TableModelClass node, int index, TableModelClass parentNode, List<TableModelClass> rawFilterDatabase) {
    return BlocBuilder<HomeBloc,HomeState>(
        buildWhen: (previous, current) =>
        previous.tableHoverNodes != current.tableHoverNodes,
        builder: (context,states) {
          bool isTableHovered = states.tableHoverNodes[int.parse(node.tableId)] ?? false;
          return BlocBuilder<HomeBloc, HomeState>(
              buildWhen: (previous, current) =>
              previous.expandedNodes != current.expandedNodes,
              builder: (context, state) {
                bool isExpanded = state.expandedNodes[int.parse(node.tableId)] ?? false;
                return Container(
                  child: Column(
                    children: [
                      // Header Row with Custom Icon and Title
                      BlocBuilder<HomeBloc, HomeState>(
                          buildWhen: (previous, current) =>
                          previous.selectedSchemaTableModel != current.selectedSchemaTableModel || previous.selectedRowId != current.selectedRowId,
                          builder: (context, selectedState) {
                            int? selectedTableId=-1;
                            if(selectedState.selectedSchemaTableModel!=null){
                              selectedTableId= int.parse(selectedState.selectedSchemaTableModel!.tableId)??-1;
                            }
                            return MouseRegion(
                              onEnter: (event){
                                context.read<HomeBloc>().add(HoverTableEvent(int.parse(node.tableId), true));
                              },
                              onExit: (event){
                                context.read<HomeBloc>().add(HoverTableEvent(int.parse(node.tableId), false));
                              },
                              child: InkWell(
                                onTap: () {
                                  QueryConstants.queryController.text="Select * From ${node.tableName};";
                                  for(int i=0; i<rawFilterDatabase.length; i++){
                                    if(rawFilterDatabase[i].columnModelClass!=null){
                                      for(int j=0; j<rawFilterDatabase[i].columnModelClass.length; j++){
                                        BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(-1, rawFilterDatabase[i]));
                                      }
                                    }
                                  }
                                  widget.onTileTapped!(true);
                                  BlocProvider.of<HomeBloc>(context).add(SelectTableEvent(selectedSchemaTableModel: node));
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: isTableHovered?Theme.of(context).colorScheme.surface : selectedTableId == int.parse(node.tableId)? Theme.of(context).colorScheme.surface : ColorConstants.transparent,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 8.0),
                                  child: Row(
                                    children: [
                                      RSVGIcon(
                                        imageName: "tablename_icon",
                                        imagePath: "svg",
                                        height: 28.0,
                                        width: 28.0,
                                        color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Row(
                                          children: [
                                            Container(
                                              child: RText(
                                                text: node.tableName,
                                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                  color: AppThemes.commonExpansionTileTextColor, // Custom text color
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 6),
                                            Padding(
                                              padding: const EdgeInsets.only(top:4.0),
                                              child: RSVGIcon(
                                                imageName: "dot",
                                                imagePath: "svg",
                                                height: 5.0,
                                                width: 5.0,
                                                color: AppThemes.commonTableColor, // Custom icon color
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      Visibility(
                                        visible: isTableHovered || selectedTableId == int.parse(node.tableId),
                                        maintainAnimation: true,
                                        maintainSize: true,
                                        maintainState: true,
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            InkWell(
                                              onTap: () {
                                                context.read<HomeBloc>().add(ToggleExpansionEvent(int.parse(node.tableId)));
                                                for(int i=0; i<rawFilterDatabase.length; i++){
                                                  if(rawFilterDatabase[i].columnModelClass!=null){
                                                    for(int j=0; j<rawFilterDatabase[i].columnModelClass.length; j++){
                                                      BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(-1, rawFilterDatabase[i]));
                                                    }
                                                  }
                                                }
                                                widget.onTileTapped!(true);
                                                BlocProvider.of<HomeBloc>(context).add(SelectTableEvent(selectedSchemaTableModel: node));
                                              },
                                              child: Icon(
                                                isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                                                color: AppThemes.commonExpansionTileTextColor,
                                                size: 24.0, // Custom arrow size
                                              ),
                                            ),
                                            SizedBox(width:5.0),

                                            RPopupMenuButton(
                                              tooltip: "",
                                              constraints: BoxConstraints.tightFor(width: 159),
                                              offset: Offset(10, 0),
                                              padding: EdgeInsets.zero,
                                              backgroundColor: AppThemes.getCardColor(),
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(4.0),
                                              ),
                                              onTap: List.generate(tableMenuArray.length, (selectedIndex) {
                                                return () {
                                                  if (selectedIndex == 0) {
                                                    widget.onTileTapped!(true);
                                                    widget.onTableMenuItemTapped!("Edit");
                                                    for (int i = 0; i < rawFilterDatabase.length; i++) {
                                                      if (rawFilterDatabase[i].columnModelClass != null) {
                                                        for (int j = 0; j < rawFilterDatabase[i].columnModelClass.length; j++) {
                                                          BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(-1, rawFilterDatabase[i]));
                                                        }
                                                      }
                                                    }
                                                    BlocProvider.of<HomeBloc>(context).add(SelectTableEvent(selectedSchemaTableModel: node));
                                                  } else if (selectedIndex == 1) {
                                                    widget.onCreateTable!(true, node, "rename");
                                                  } else if (selectedIndex == 2) {
                                                    List<ColumnModelClass> newList = [];
                                                    for (int i = 0; i < node.columnModelClass.length; i++) {
                                                      newList.add(ColumnModelClass(
                                                        columnName: node.columnModelClass[i].columnName,
                                                        columnId: DateTime.now().add(Duration(minutes: i)).millisecondsSinceEpoch.toString(),
                                                        columnType: node.columnModelClass[i].columnType,
                                                        columnLength: node.columnModelClass[i].columnLength,
                                                        columnDefault: node.columnModelClass[i].columnDefault,
                                                        columnCollation: node.columnModelClass[i].columnCollation,
                                                        columnAttributes: node.columnModelClass[i].columnAttributes,
                                                        columnNull: node.columnModelClass[i].columnNull,
                                                        columnIndex: node.columnModelClass[i].columnIndex,
                                                        columnAI: node.columnModelClass[i].columnAI,
                                                        columnComment: node.columnModelClass[i].columnComment,
                                                        columnVirtuality: node.columnModelClass[i].columnVirtuality,
                                                        columnMoveType: node.columnModelClass[i].columnMoveType,
                                                        columnMediaType: node.columnModelClass[i].columnMediaType,
                                                        columnDisplayTransformation: node.columnModelClass[i].columnDisplayTransformation,
                                                        columnDisplayTransformationOption: node.columnModelClass[i].columnDisplayTransformationOption,
                                                        columnInputTransformation: node.columnModelClass[i].columnInputTransformation,
                                                        columnInputTransformationOption: node.columnModelClass[i].columnInputTransformationOption,
                                                      ));
                                                    }

                                                    if (node != null) {
                                                      TableModelClass tableModelClass = TableModelClass(
                                                        tableName: node.tableName + "-copy",
                                                        numberOfColumn: node.numberOfColumn,
                                                        bg_color: "",
                                                        tableId: DateTime.now().millisecondsSinceEpoch.toString(),
                                                        columnModelClass: newList,
                                                      );

                                                      var homeState = BlocProvider.of<HomeBloc>(context, listen: false).state;
                                                      TablePositionModel tablePositionModel = TablePositionModel(
                                                          positionOffset: Offset(0.0, 0.0), tableId: tableModelClass.tableId);
                                                      var positions = [...homeState.tablePositions, tablePositionModel];
                                                      BlocProvider.of<HomeBloc>(context).add(TablePositionsEvent(positions));

                                                      TableColumnHeightWidthModel tableColumnHeightWidthModel =
                                                      TableColumnHeightWidthModel(tableColumnHeightWidth: Size(202, 202), tableId: tableModelClass.tableId);
                                                      var tableColumnHeightWidth = [...homeState.tableColumnHeightWidth, tableColumnHeightWidthModel];
                                                      BlocProvider.of<HomeBloc>(context).add(TableColumnHeightWidthEvent(tableColumnHeightWidth));

                                                      BlocProvider.of<HomeBloc>(context).add(CreateNewTable(tableModelClass));
                                                    }
                                                  } else if (selectedIndex == 3) {
                                                    widget.onTileTapped!(false);
                                                    var homeState = BlocProvider.of<HomeBloc>(context, listen: false).state;
                                                    var positions = [...homeState.tablePositions];
                                                    var tableHeightWidth = [...homeState.tableColumnHeightWidth];
                                                    var nodeTapNotifier = [...homeState.nodeTapModelWithRelationPath];

                                                    if (node != null) {
                                                      TableModelClass tableModelClass = TableModelClass(
                                                        tableName: node.tableName,
                                                        numberOfColumn: node.numberOfColumn,
                                                        bg_color: "",
                                                        tableId: node.tableId,
                                                        columnModelClass: node.columnModelClass,
                                                      );
                                                      BlocProvider.of<HomeBloc>(context).add(RemoveTable(tableModelClass));

                                                      if (positions.any((element) => element.tableId == node.tableId)) {
                                                        TablePositionModel tablePosition =
                                                        positions.firstWhere((element) => element.tableId == node.tableId);
                                                        BlocProvider.of<HomeBloc>(context).add(RemoveTablePosition(tablePosition));
                                                      }

                                                      if (tableHeightWidth.any((element) => element.tableId == node.tableId)) {
                                                        TableColumnHeightWidthModel tableColumnHeightWidthModel =
                                                        tableHeightWidth.firstWhere((element) => element.tableId == node.tableId);
                                                        BlocProvider.of<HomeBloc>(context).add(RemoveTableColumnHeightWidth(tableColumnHeightWidthModel));
                                                      }

                                                      removeTapTableNotifierAndDispatch(node, context);
                                                      removePullTableNotifierAndDispatch(node, context);
                                                    }
                                                  }
                                                };
                                              }),
                                              children: List.generate(tableMenuArray.length, (index) {
                                                return Container(
                                                  padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                                                  child: ScrollConfiguration(
                                                    behavior: MyCustomScrollBehavior(),
                                                    child: SingleChildScrollView(
                                                      scrollDirection: Axis.horizontal,
                                                      child: Row(
                                                        children: [
                                                          Container(height: 12.0, width: 12.0),
                                                          SizedBox(width: 8.0),
                                                          Text(
                                                            tableMenuArray[index],
                                                            style: TextStyle(
                                                              fontSize: 12,
                                                              color: Theme.of(context).colorScheme.onPrimary,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              }),
                                              child: IgnorePointer(
                                                ignoring: true,
                                                child: MouseRegion(
                                                  onHover: (event) {
                                                    tableMenuMouseOffset = event.position;
                                                  },
                                                  child: InkWell(
                                                    onTap: () {
                                                      //_showCustomPopupMenu(context, itemKeys[int.parse(node.tableId)]);
                                                    },
                                                    child: Container(
                                                      key: itemKeys[int.parse(node.tableId)],
                                                      decoration: BoxDecoration(
                                                        color: ColorConstants.transparent,
                                                        borderRadius: BorderRadius.circular(4),
                                                      ),
                                                      child: Padding(
                                                        padding: const EdgeInsets.only(left: 4.0, top: 4.0, bottom: 4.0),
                                                        child: RSVGIcon(
                                                          imageName: "vertical_dot",
                                                          imagePath: "svg",
                                                          height: 14.0,
                                                          width: 5.0,
                                                          color: AppThemes.commonExpansionTileTextColor,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),

                                            SizedBox(width:5.0),
                                          ],
                                        ),
                                      )



                                    ],
                                  ),
                                ),
                              ),
                            );
                          }
                      ),
                      // Animated Expansion of Sub-items
                      AnimatedCrossFade(
                        firstChild: Container(), // Empty when collapsed
                        secondChild:  Padding(
                          padding: const EdgeInsets.only(left:10.0),
                          child: ListView.builder(
                              padding: EdgeInsets.zero,
                              physics: NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: rawFilterDatabase[index].columnModelClass.length,
                              itemBuilder: (context, index1) {
                                subItemKeys.putIfAbsent(int.parse(rawFilterDatabase[index].columnModelClass[index1].columnId), () => GlobalKey());
                                return BlocBuilder<HomeBloc,HomeState>(
                                    buildWhen: (previous, current) =>
                                    previous.hoverNodes != current.hoverNodes,
                                    builder: (context,states) {
                                      bool isHovered = states.hoverNodes[int.parse(rawFilterDatabase[index].columnModelClass[index1].columnId)] ?? false;
                                      return BlocBuilder<HomeBloc, HomeState>(
                                          buildWhen: (previous, current) =>
                                          previous.selectedSchemaTableModel != current.selectedSchemaTableModel || previous.selectedRowId != current.selectedRowId,
                                          builder: (context, selectedState) {
                                            int? selectedTableId=-1;
                                            if(selectedState.selectedSchemaTableModel!=null){
                                              selectedTableId= int.parse(selectedState.selectedSchemaTableModel!.tableId) ??-1;
                                            }
                                            int? selectedRowId = selectedState.selectedRowId??-1;
                                            return InkWell(
                                              onTap: () {
                                                QueryConstants.queryController.text="Select * From ${rawFilterDatabase[index].tableName};";
                                                widget.onTileTapped!(true);
                                                BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(int.parse(rawFilterDatabase[index].columnModelClass[index1].columnId), parentNode));
                                              },
                                              child: Container(
                                                margin: const EdgeInsets.symmetric(vertical: 2.0),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(4),
                                                ),
                                                child: Column(
                                                  children: [
                                                    MouseRegion(
                                                      onEnter: (event){
                                                        context.read<HomeBloc>().add(HoverNodeEvent(int.parse(rawFilterDatabase[index].columnModelClass[index1].columnId), true));
                                                      },
                                                      onExit: (event){
                                                        context.read<HomeBloc>().add(HoverNodeEvent(int.parse(rawFilterDatabase[index].columnModelClass[index1].columnId), false));
                                                      },
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                          color: isHovered? Theme.of(context).colorScheme.surface:
                                                          selectedRowId == int.parse(rawFilterDatabase[index].columnModelClass[index1].columnId)?Theme.of(context).colorScheme.surface: ColorConstants.transparent,
                                                          borderRadius: BorderRadius.circular(4),
                                                        ),
                                                        padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 8.0),
                                                        child: Row(
                                                          children: [
                                                            RSVGIcon(
                                                              imageName: "column_icon",
                                                              imagePath: "svg",
                                                              height: 28.0,
                                                              width: 28.0,
                                                              color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                                            ),
                                                            const SizedBox(width: 10),
                                                            Expanded(
                                                              child: RText(
                                                                text: rawFilterDatabase[index].columnModelClass[index1].columnName+" (${rawFilterDatabase[index].columnModelClass[index1].columnType})",
                                                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                  color: AppThemes.commonExpansionTileTextColor, // Custom text color
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: 14,
                                                                ),
                                                                overflow: TextOverflow.ellipsis,
                                                              ),
                                                            ),
                                                            Visibility(
                                                              visible: isHovered || selectedRowId == int.parse(rawFilterDatabase[index].columnModelClass[index1].columnId),
                                                              maintainAnimation: true,
                                                              //maintainSize: true,
                                                              maintainState: true,
                                                              replacement: SizedBox.shrink(),
                                                              child: Row(
                                                                mainAxisAlignment: MainAxisAlignment.start,
                                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                                children: [
                                                                  SizedBox(width:5.0),
                                                                  RSVGIcon(
                                                                    imageName: "column_id_icon",
                                                                    imagePath: "svg",
                                                                    height: 24.0,
                                                                    width: 24.0,
                                                                    color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                                                  ),
                                                                  RSVGIcon(
                                                                    imageName: "star",
                                                                    imagePath: "svg",
                                                                    height: 21.0,
                                                                    width: 21.0,
                                                                    color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                                                  ),
                                                                  SizedBox(width:5.0),
                                                                  RSVGIcon(
                                                                    imageName: "n_image",
                                                                    imagePath: "svg",
                                                                    height: 14.0,
                                                                    width: 14.0,
                                                                    color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                                                  ),
                                                                  SizedBox(width:8.0),
                                                                  RPopupMenuButton(
                                                                    tooltip: "",
                                                                    constraints: BoxConstraints.tightFor(width: 159),
                                                                    offset: Offset(10, 0),
                                                                    padding: EdgeInsets.zero,
                                                                    backgroundColor: AppThemes.getCardColor(),
                                                                    shape: RoundedRectangleBorder(
                                                                      borderRadius: BorderRadius.circular(4.0),
                                                                    ),
                                                                    onTap: List.generate(columnMenuArray.length, (tapIndex) {
                                                                      return () {
                                                                        widget.onTileTapped!(true);
                                                                        if (tapIndex == 0) {
                                                                          BlocProvider.of<HomeBloc>(context).add(
                                                                            RemoveTableColumn(rawFilterDatabase[index].columnModelClass[index1].columnId),
                                                                          );
                                                                          removeTapColumnNotifierAndDispatch(rawFilterDatabase[index].columnModelClass[index1].columnId, context);
                                                                          removePullColumnNotifierAndDispatch(rawFilterDatabase[index].columnModelClass[index1].columnId, context);
                                                                        } else if (tapIndex == 1) {
                                                                          BlocProvider.of<HomeBloc>(context).add(
                                                                            SelectBothColumnAndTable(
                                                                              int.parse(rawFilterDatabase[index].columnModelClass[index1].columnId),
                                                                              parentNode,
                                                                            ),
                                                                          );
                                                                          widget.onTableColumnMenuItemTapped!("Edit");
                                                                        }
                                                                      };
                                                                    }),
                                                                    children: List.generate(columnMenuArray.length, (menuIndex) {
                                                                      return Container(
                                                                        padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                                                                        child: ScrollConfiguration(
                                                                          behavior: MyCustomScrollBehavior(),
                                                                          child: SingleChildScrollView(
                                                                            scrollDirection: Axis.horizontal,
                                                                            child: Row(
                                                                              children: [
                                                                                Container(
                                                                                  height: 12.0,
                                                                                  width: 12.0,
                                                                                ),
                                                                                SizedBox(width: 8.0),
                                                                                Text(
                                                                                  columnMenuArray[menuIndex],
                                                                                  style: TextStyle(
                                                                                    fontSize: 12,
                                                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                                                  ),
                                                                                ),
                                                                              ],
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    }),
                                                                    child: IgnorePointer(
                                                                      ignoring: true,
                                                                      child: MouseRegion(
                                                                        onHover: (event) {
                                                                          tableMenuMouseOffset = event.position;
                                                                        },
                                                                        child: InkWell(
                                                                          onTap: () {
                                                                            //_showCustomColumnPopupMenu(context, subItemKeys[int.parse(rawFilterDatabase[index].columnModelClass[index1].columnId)]);
                                                                          },
                                                                          child: Container(
                                                                            key: subItemKeys[int.parse(rawFilterDatabase[index].columnModelClass[index1].columnId)],
                                                                            decoration: BoxDecoration(
                                                                              color: ColorConstants.transparent,
                                                                              borderRadius: BorderRadius.circular(4),
                                                                            ),
                                                                            child: Padding(
                                                                              padding: const EdgeInsets.only(left: 4.0, top: 4.0, bottom: 4.0),
                                                                              child: RSVGIcon(
                                                                                imageName: "vertical_dot",
                                                                                imagePath: "svg",
                                                                                height: 14.0,
                                                                                width: 8.0,
                                                                                color: AppThemes.commonExpansionTileTextColor,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),


                                                                  SizedBox(width:5.0),
                                                                ],
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ),
                                            );
                                          }
                                      );
                                    }
                                );

                              }),
                        ),
                        crossFadeState: isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                        duration: const Duration(milliseconds: 300), // Custom animation duration
                      ),
                    ],
                  ),
                );
              }
          );
        }
    );
  }*/

  void removePullTableNotifierAndDispatch(Tables node, BuildContext context) {
    List<List<PositionDotTypeModel>> nodePullUpdateNotifier = dotPositionsNotifier.value
        .map((sublist) => sublist.whereType<PositionDotTypeModel>().toList()) // Remove null values
        .toList();
    // Remove only the sublist where any NodeTapModel matches the provided tableId
    nodePullUpdateNotifier.removeWhere((sublist) =>
        sublist.any((nodePull) => nodePull.tableId == node.id));
    dotPositionsNotifier.value = nodePullUpdateNotifier;

    //for pull end remove
    var nodePullEndNotifier = [...dotPanEndNotifier.value];

    nodePullEndNotifier.removeWhere((model) => model?.tableId == node.id || model?.firstTableId == node.id);
    dotPanEndNotifier.value=nodePullEndNotifier;

    BlocProvider.of<HomeBloc>(context).add(DotPanEndNotifierEvent(nodePullEndNotifier));
  }

  void removeTapTableNotifierAndDispatch(BuildContext context, Tables table) {
    var homeState = BlocProvider.of<HomeBloc>(context, listen: false).state;

    // Convert nullable lists to non-nullable lists properly
    List<List<NodeTapModel>> nodeTapNotifier = homeState.nodeTapModelWithRelationPath
        .map((sublist) => sublist.whereType<NodeTapModel>().toList()) // Remove null values
        .toList();

    // Remove only the sublist where any NodeTapModel matches the provided tableId
    nodeTapNotifier.removeWhere((sublist) =>
        sublist.any((nodeTap) => nodeTap.tableId == table.id));

    // Dispatch event if changes occurred
    context.read<HomeBloc>().add(NodeTapModelWithRelationPathEvent(nodeTapModelWithRelationPath:nodeTapNotifier, dbId: Constants.dbId));
  }
  void removeTapColumnNotifierAndDispatch(String columnId, BuildContext context) {
    var homeState = BlocProvider.of<HomeBloc>(context, listen: false).state;

    // Convert nullable lists to non-nullable lists properly
    List<List<NodeTapModel>> nodeTapNotifier = homeState.nodeTapModelWithRelationPath
        .map((sublist) => sublist.whereType<NodeTapModel>().toList()) // Remove null values
        .toList();

    // Remove only the sublist where any NodeTapModel matches the provided tableId
    nodeTapNotifier.removeWhere((sublist) =>
        sublist.any((nodeTap) => nodeTap.columnId == columnId));


    // Dispatch event if changes occurred
    context.read<HomeBloc>().add(NodeTapModelWithRelationPathEvent(nodeTapModelWithRelationPath:nodeTapNotifier,dbId: Constants.dbId));
  }

  void removePullColumnNotifierAndDispatch(String columnId, BuildContext context) {
    List<List<PositionDotTypeModel>> nodePullUpdateNotifier = dotPositionsNotifier.value
        .map((sublist) => sublist.whereType<PositionDotTypeModel>().toList()) // Remove null values
        .toList();
    // Remove only the sublist where any NodeTapModel matches the provided tableId
    nodePullUpdateNotifier.removeWhere((sublist) =>
        sublist.any((nodePull) => nodePull.columnId == columnId));

    dotPositionsNotifier.value = nodePullUpdateNotifier;

    //for pull end remove
    var nodePullEndNotifier = [...dotPanEndNotifier.value];
    nodePullEndNotifier.removeWhere((model) => model?.columnId == columnId || model?.firstColumnId == columnId);
    dotPanEndNotifier.value=nodePullEndNotifier;
    BlocProvider.of<HomeBloc>(context).add(DotPanEndNotifierEvent(nodePullEndNotifier));
  }

  void showColorTagOverlay(Offset tableMenuMouseOffset, List<String> tableMenuArray, int? selectedTableId) {
    ValueNotifier<int?> selectedItemNotifier = ValueNotifier<int?>(null);

    if (overlayColorTag != null) {
      if (overlayColorTag!.mounted) {
        overlayColorTag!.remove();
      }
    }

    // Get screen size
    final screenSize = MediaQuery.of(context).size;
    const double overlayWidth = 200;
    const double minHeight = 0; // Set minimum height
    const double maxHeight = 300; // Set maximum height
    const double padding = 10; // Padding from screen edge

    double adjustedTop = tableMenuMouseOffset.dy;
    double adjustedLeft = tableMenuMouseOffset.dx;

    // Check if there is enough space below the mouse click
    bool fitsBelow = (adjustedTop + maxHeight + padding) <= screenSize.height;

    // If no space below, check if there is space above
    if (!fitsBelow) {
      // Try positioning above
      adjustedTop = tableMenuMouseOffset.dy - 160 - padding;

      // If it still doesn't fit, position it at the top of the screen with padding
      if (adjustedTop < padding) {
        adjustedTop = padding;
      }
    } else {
      // If there's space below, position the overlay below the mouse click
      adjustedTop = tableMenuMouseOffset.dy;
    }

    overlayColorTag =
        CommonOverlay.showOverlay(
          context: context,
          top: adjustedTop,
          left: adjustedLeft,
          width: overlayWidth,
          minHeight: minHeight,
          maxHeight: maxHeight,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: ColorConstants.black5,
          ),
          content:  Container(
            constraints: BoxConstraints(
              minHeight: minHeight, // Minimum height
              maxHeight: maxHeight, // Maximum height
            ),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: ValueListenableBuilder<int?>(
                valueListenable: selectedItemNotifier,
                builder: (context, selectedItem, child) {
                  return Material(
                    color: ColorConstants.transparent,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                      child: Wrap(
                        spacing: 5,
                        runSpacing: 10,
                        children: [
                          for (int j = 0; j < tagColors.length; j++)
                            InkWell(
                              hoverColor: ColorConstants.transparent, // No hover effect
                              splashColor: ColorConstants.transparent, // Prevent ripple effect if needed
                              highlightColor: ColorConstants.transparent,
                              onTap: () {
                                selectedItemNotifier.value = j; // Update selected item
                              },
                              child: selectedItem == j?
                              Container(
                                height: 25, // Ensure same height
                                width: 25,  // Ensure same width
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: selectedItem == j
                                      ? Border.all(color: HexColor(tagColors[j]), width: 1) // Highlight selection
                                      : null,
                                ),
                                child: Container(
                                  height: 12, // Inner circle
                                  width: 12,
                                  decoration: BoxDecoration(
                                    color: HexColor(tagColors[j]),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ):
                              Container(
                                height: 25, // Ensure same height
                                width: 25,  // Ensure same width
                                alignment: Alignment.center,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                child: Container(
                                  height: 18, // Inner circle
                                  width: 18,
                                  decoration: BoxDecoration(
                                    color: HexColor(tagColors[j]),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),

            ),
          ),
          onClose: () {
            if (overlayColorTag != null) {
              if (overlayColorTag!.mounted) {
                overlayColorTag!.remove();
              }
            }
          },
        );
  }
  String extractBaseType(String rawType) {
    final match = RegExp(r'^([a-zA-Z]+)').firstMatch(rawType);
    return match != null ? match.group(1)! : rawType;
  }
  bool areTablePositionsEqual(
      Map<String, List<TablePositionModel>> a,
      Map<String, List<TablePositionModel>> b,
      ) {
    if (a.length != b.length) return false;

    for (final key in a.keys) {
      if (!b.containsKey(key)) return false;

      final listA = a[key]!;
      final listB = b[key]!;

      if (listA.length != listB.length) return false;

      for (int i = 0; i < listA.length; i++) {
        if (listA[i] != listB[i]) return false;
      }
    }

    return true;
  }
  void schemaDesignSave() {
    var homeState = homeBloc!.state;
    List<Map<String, dynamic>> tablePositionList = [];
    List<Map<String, dynamic>> nodeTapArrowList = [];
    List<Map<String, dynamic>> nodePullArrowList = [];
    var dbId = homeState.databaseDetails!.id;
    var currentPositions = homeState.tablePositions[dbId];
    if (currentPositions != null) {
      for (int i = 0; i < currentPositions.length; i++) {
        Map<String, dynamic> tablePositionMap = {
          "db_name": Constants.schemaDbName,
          "db_id": Constants.schemaDbId,
          "table_name": currentPositions[i].tableName,
          "table_id": currentPositions[i].tableId,
          "position_offset": {
            "dx": double.parse(currentPositions[i].positionOffset.dx.toStringAsFixed(2)),
            "dy": double.parse(currentPositions[i].positionOffset.dy.toStringAsFixed(2)),
          },
        };
        tablePositionList.add(tablePositionMap);
      }
    }


    final updatedNodeAllTapNotifier = List<List<NodeTapModel?>>.from(homeState.nodeTapModelWithRelationPath ?? []);
    for(int i=0; i<updatedNodeAllTapNotifier.length; i++){
      var updatedNodeTapNotifier=updatedNodeAllTapNotifier[i];
      if (updatedNodeTapNotifier.length == 2) {
        final start = updatedNodeTapNotifier[0];
        final end = updatedNodeTapNotifier[1]!;

        Map<String, dynamic> nodeTapArrowMap = {
          "db_name": Constants.schemaDbName,
          "db_id": Constants.schemaDbId,
          "start_table": {
            "dot_type": start!.dotType,
            "schema_index": start.schemaIndex,
            "node_index": start.nodeIndex,
            "table_id": start.tableId,
            "table_name": start.tableName,
            "column_id": start.columnId,
            "column_name": start.columnName,
            "start_left_offset": {
              "dx": double.parse(start.leftDotPosition.dx.toStringAsFixed(2)),
              "dy": double.parse(start.leftDotPosition.dy.toStringAsFixed(2)),
            },
            "start_right_offset": {
              "dx": double.parse(start.rightDotPosition.dx.toStringAsFixed(2)),
              "dy": double.parse(start.rightDotPosition.dy.toStringAsFixed(2)),
            },
            "relation": start.relation,
          },
          "end_table": {
            "dot_type":end.dotType,
            "schema_index": end.schemaIndex,
            "node_index": end.nodeIndex,
            "table_id": end.tableId,
            "table_name": end.tableName,
            "column_id": end.columnId,
            "column_name": end.columnName,
            "end_left_offset": {
              "dx": double.parse(end.leftDotPosition.dx.toStringAsFixed(2)),
              "dy": double.parse(end.leftDotPosition.dy.toStringAsFixed(2)),
            },
            "end_right_offset": {
              "dx": double.parse(end.rightDotPosition.dx.toStringAsFixed(2)),
              "dy": double.parse(end.rightDotPosition.dy.toStringAsFixed(2)),
            },
            "relation": end.relation
          }
        };
        nodeTapArrowList.add(nodeTapArrowMap);
      }
    }


    for(int i=0; i<dotPositionsNotifier.value.length; i++){
      var dotPosition=dotPositionsNotifier.value[i];
      var dotPanEnd=dotPanEndNotifier.value[i];
      var firstDotPosition= dotPosition.first;
      var lastDotPosition= dotPosition.last;

      Map<String, dynamic> pullArrowMap = {
        "pull_update":{
          "db_name":Constants.schemaDbName,
          "db_id":Constants.schemaDbId,
          "start_table":{
            "dot_type": firstDotPosition.dotType,
            "schema_index": firstDotPosition.schemaIndex,
            "node_index": firstDotPosition.nodeIndex,
            "table_id": firstDotPosition.tableId,
            "table_name": firstDotPosition.tableName,
            "column_id": firstDotPosition.columnId,
            "column_name": firstDotPosition.columnName,
            "offset": {
              "dx": double.parse(firstDotPosition.offset.dx.toStringAsFixed(2)),
              "dy": double.parse( firstDotPosition.offset.dy.toStringAsFixed(2)),
            },
            "relation":firstDotPosition.relation
          },
          "end_table":{
            "dot_type": lastDotPosition.dotType,
            "schema_index": lastDotPosition.schemaIndex,
            "node_index": lastDotPosition.nodeIndex,
            "table_id": lastDotPosition.tableId,
            "table_name": lastDotPosition.tableName,
            "column_id": lastDotPosition.columnId,
            "column_name": lastDotPosition.columnName,
            "offset": {
              "dx": double.parse(lastDotPosition.offset.dx.toStringAsFixed(2)),
              "dy": double.parse(lastDotPosition.offset.dy.toStringAsFixed(2)),
            },
            "relation":lastDotPosition.relation
          }
        },
        "pull_end":{
          "db_name":Constants.schemaDbName,
          "db_id":Constants.schemaDbId,
          "dot_type": dotPanEnd!.dotType,
          "schema_index": dotPanEnd.schemaIndex,
          "node_index": dotPanEnd.nodeIndex,
          "table_id": dotPanEnd.tableId,
          "table_name": dotPanEnd.tableName,
          "column_id": dotPanEnd.columnId,
          "column_name": dotPanEnd.columnName,
          "left_dot_position":{
            "dx": double.parse(dotPanEnd.leftDotPosition.dx.toStringAsFixed(2)),
            "dy": double.parse(dotPanEnd.leftDotPosition.dy.toStringAsFixed(2)),
          },
          "right_dot_position":{
            "dx": double.parse(dotPanEnd.leftDotPosition.dx.toStringAsFixed(2)),
            "dy": double.parse(dotPanEnd.leftDotPosition.dy.toStringAsFixed(2)),
          },
          "relation":dotPanEnd.relation,
          "first_table_id":dotPanEnd.firstTableId,
          "first_column_id":dotPanEnd.firstColumnId,
          "first_table_name":dotPanEnd.firstTableName,
          "first_column_name":dotPanEnd.firstColumnName,
        }
      };
      nodePullArrowList.add(pullArrowMap);
    }



    final Map<String, dynamic> params = {
      "inputData": {
        "db_name": Constants.schemaDbName,
        "table_positions": tablePositionList,
        "tap_arrow": nodeTapArrowList,
        "pull_arrow": nodePullArrowList,
      }
    };
    homeBloc!.add(DatabaseSchemaEvent(params: params));

  }

  areNodeAllTapNotifierEqual(List<List<NodeTapModel?>> currentNodeAllTapNotifier, Map<String, List<List<NodeTapModel?>>> initialAllTapNotifier) {
    var a=currentNodeAllTapNotifier;
    var b=[];
    if (initialAllTapNotifier.containsKey(Constants.schemaDbId) &&
        initialAllTapNotifier[Constants.schemaDbId] != null) {
      b = initialAllTapNotifier[Constants.schemaDbId]!;
    } else {
      return true;
    }
    if (a.length != b.length) return false;

    for (int i = 0; i < a.length; i++) {
      final innerListA = a[i];
      final innerListB = b[i];

      if (innerListA.length != innerListB.length) return false;

      for (int j = 0; j < innerListA.length; j++) {
        if (innerListA[j] != innerListB[j]) return false;
      }
    }

    return true;
  }

  arePanEndNotifierEqual(List<DotPanEndModel?> currentPanEndNotifierState, Map<String, List<DotPanEndModel?>?> initialPanEndNotifierState) {
    var a=currentPanEndNotifierState;
    var b=[];
    if (initialPanEndNotifierState.containsKey(Constants.schemaDbId) &&
        initialPanEndNotifierState[Constants.schemaDbId] != null) {
      b = initialPanEndNotifierState[Constants.schemaDbId]!;
    } else {
      return true;
    }
    if (b == null) return true;
    if (a.length != b.length) return false;

    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }

    return true;
  }
}



