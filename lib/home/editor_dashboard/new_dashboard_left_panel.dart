import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/common_all/common_function.dart';
import 'package:quick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/bloc/home_state.dart';
import 'package:quick_diagram/home/common_screen/schema_screen.dart';
import 'package:quick_diagram/home/hive_db_provider.dart';
import 'package:quick_diagram/home/model/column_model_class.dart';
import 'package:quick_diagram/home/model/new_database_model.dart';
import 'package:quick_diagram/home/model/new_table_model_class.dart';
import 'package:quick_diagram/home/model/node_tap_model.dart';
import 'package:quick_diagram/home/model/position_dot_type_model.dart';
import 'package:quick_diagram/home/model/table_column_height_width_model.dart';
import 'package:quick_diagram/home/model/table_model_class.dart';
import 'package:quick_diagram/home/model/table_position_model.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/network_connectivity/connectivity_bloc.dart';
import 'package:quick_diagram/network_connectivity/connectivity_state.dart';
import 'package:quick_diagram/r_widget/r_common_overlay.dart';
import 'package:quick_diagram/r_widget/r_container.dart';
import 'package:quick_diagram/r_widget/r_container_button.dart';
import 'package:quick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';
import '../common_screen/hex_color.dart';


String dbName = 'dbName';
String dbId = 'dbId';
String tableName = 'tableName';
String tableId = 'tableId';
String tableItem = '';
String columnName = 'columnName';
String columnId = 'columnId';
String columnItem = '';
ValueNotifier<int> selectedItemId = ValueNotifier<int>(-1);
class NewDashboardLeftPanel extends StatefulWidget {
  final void Function(double)? onLeftPanelWidthChanged;
  final Function(String?)? onTableMenuItemTapped;
  final Function(String?)? onTableColumnMenuItemTapped;
  final Function(bool isCreateTable,TableModelClass? node, String tableType)? onCreateTable;
  final Function(bool isCreateDatabase, String databaseType)? onCreateDatabase;
  TextEditingController? searchController = TextEditingController();
  NewDashboardLeftPanel({super.key,this.onTileTapped, this.onCreateTable, this.searchController, this.onTableMenuItemTapped,
    this.onTableColumnMenuItemTapped, this.onLeftPanelWidthChanged, this.onCreateDatabase});

  final void Function(bool)? onTileTapped;

  @override
  State<NewDashboardLeftPanel> createState() => _NewDashboardLeftPanelState();
}

class _NewDashboardLeftPanelState extends State<NewDashboardLeftPanel> {
  HomeBloc? homeBloc;
  ValueNotifier<List<Database>> filteredDatabasesNotifier = ValueNotifier<List<Database>>([]);
  //TextEditingController searchController = TextEditingController();
  List<Database> databases = [];
  OverlayEntry? overlayColorTag;
  Offset mouseOffset = Offset.zero;
  Offset tableMenuMouseOffset = Offset.zero;
  Offset colorTagMouseOffset = Offset.zero;
  final ScrollController _scrollController = ScrollController();
  List<String> tableMenuArray = ['Edit','Rename','Copy', 'Drop'];
  List<String> columnMenuArray = ['Drop', 'Edit'];
  ValueNotifier<bool> isExpanded = ValueNotifier<bool>(false);


  ValueNotifier<double> leftPanelWidth = ValueNotifier<double>(Constants.editorLeftPanelWidth);

  @override
  void initState() {
    super.initState();
    homeBloc = BlocProvider.of<HomeBloc>(context);

    _scrollController.addListener(_onScroll);
  }
  void _onScroll() {
    if (_scrollController.position.userScrollDirection == ScrollDirection.forward) {
      if (overlayColorTag != null) {
        if (overlayColorTag!.mounted) {
          overlayColorTag!.remove();
        }
      }
    } else if (_scrollController.position.userScrollDirection == ScrollDirection.reverse) {
      if (overlayColorTag != null) {
        if (overlayColorTag!.mounted) {
          overlayColorTag!.remove();
        }
      }
    }
  }

  @override
  void dispose() {
    if(widget.searchController!=null){
      widget.searchController!.removeListener(_filterSearchResults);  // Clean up listener
      filteredDatabasesNotifier.dispose();
    }

    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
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
        return node.database != null && node.database!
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
                          bgColor: Theme.of(context).backgroundColor,
                          child: Column(
                            children: [
                              const SizedBox(
                                height: 23,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 11.0, right: 11.0,),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).colorScheme.surface,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                                  child: Row(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(left: 12.0, right: 8.0),
                                        child: RSVGIcon(
                                          imageName: "schema_icon",
                                          imagePath: "svg",
                                          height: 18.0,
                                          width: 18.0,
                                          color: Theme.of(context).colorScheme.onPrimary,
                                        ),
                                      ),
                                      Expanded(
                                        child: Container(
                                          child: RText(
                                            text: "Schema",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              color: Theme.of(context).colorScheme.onPrimary,
                                              fontWeight: FontWeight.w400,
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
                                                color: Theme.of(context).colorScheme.onPrimary,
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
                                height: 18,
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
                                                          color: AppThemes.commonAddTableTextColor,
                                                          height: 22,
                                                          width: 22,
                                                        ),
                                                        textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                          fontWeight: FontWeight.w700,
                                                          color: AppThemes.commonAddTableTextColor,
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
                                                    if (state.databaseList!=null && state.databaseList.isNotEmpty) {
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
                                                                  controller: _scrollController,
                                                                  padding: EdgeInsets.zero,
                                                                  shrinkWrap: true,
                                                                  physics: NeverScrollableScrollPhysics(),
                                                                  itemCount: filteredDatabases.length,
                                                                  itemBuilder: (context, dbIndex) {
                                                                    return  BlocBuilder<HomeBloc, HomeState>(
                                                                        buildWhen: (previous, current) => previous.databaseExpandedNodes != current.databaseExpandedNodes,
                                                                        builder: (context, extendedState) {
                                                                          bool databaseExpanded = extendedState.databaseExpandedNodes[filteredDatabases[dbIndex].id] ?? false;
                                                                        return Column(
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
                                                                                      height: 20,
                                                                                      width: 20,
                                                                                      decoration: BoxDecoration(
                                                                                        color: Theme.of(context).colorScheme.surface,
                                                                                        borderRadius: BorderRadius.circular(4.0),
                                                                                      ),
                                                                                      child: Padding(
                                                                                        padding: const EdgeInsets.all(4.0),
                                                                                        child: RSVGIcon(
                                                                                          imageName: "minus",
                                                                                          imagePath: "svg",
                                                                                          color: Theme.of(context).colorScheme.onPrimary,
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
                                                                                          "db_name": filteredDatabases[dbIndex].database,
                                                                                          "db_id": filteredDatabases[dbIndex].id
                                                                                        }
                                                                                      }));
                                                                                    },
                                                                                    child: Container(
                                                                                      height: 20,
                                                                                      width: 20,
                                                                                      decoration: BoxDecoration(
                                                                                        color: Theme.of(context).colorScheme.surface,
                                                                                        borderRadius: BorderRadius.circular(4.0),
                                                                                      ),
                                                                                      child: Padding(
                                                                                        padding: const EdgeInsets.all(4.0),
                                                                                        child: RSVGIcon(
                                                                                          imageName: "plus_icon",
                                                                                          imagePath: "svg",
                                                                                          color: Theme.of(context).colorScheme.onPrimary,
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
                                                                                    height: 28.0,
                                                                                    width: 28.0,
                                                                                    color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                                                                  ),
                                                                                  const SizedBox(
                                                                                    width: 6,
                                                                                  ),
                                                                                  Expanded(
                                                                                    child: RText(
                                                                                      text: "${filteredDatabases[dbIndex].database}",
                                                                                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                                        color: AppThemes.commonExpansionTileTextColor, // Custom text color
                                                                                        fontWeight: FontWeight.w500,
                                                                                        fontSize: 14,
                                                                                      ),
                                                                                      overflow: TextOverflow.ellipsis,
                                                                                      maxLines: 1,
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
                                                                                        color: AppThemes.commonAddTableTextColor,
                                                                                        height: 22,
                                                                                        width: 22,
                                                                                      ),
                                                                                      textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                                                        fontWeight: FontWeight.w700,
                                                                                        color: AppThemes.commonAddTableTextColor,
                                                                                      ),
                                                                                      onPressed: () {
                                                                                        widget.onCreateTable!(true,null,"create");
                                                                                      },
                                                                                    ),

                                                                                  ):
                                                                                  InkWell(
                                                                                      onTap: () {
                                                                                        homeBloc!.add(TablesListEvent(params: {
                                                                                          "inputData": {
                                                                                            "db_name": filteredDatabases[dbIndex].database,
                                                                                            "db_id": filteredDatabases[dbIndex].id
                                                                                          }
                                                                                        }));
                                                                                        context.read<HomeBloc>().add(DatabaseToggleExpansionEvent(filteredDatabases[dbIndex].id!));
                                                                                        widget.onCreateTable!(true,null,"create");
                                                                                      },
                                                                                      child: RSVGIcon(
                                                                                        imageName: "plus",
                                                                                        imagePath: "svg",
                                                                                        color: AppThemes.commonAddTableTextColor,
                                                                                        height: 22,
                                                                                        width: 22,
                                                                                      )
                                                                                  )
                                                                                ],
                                                                              ),
                                                                            ),
                                                                            const SizedBox(
                                                                              height: 5,
                                                                            ),
                                                                            Padding(
                                                                              padding: const EdgeInsets.only(left:11.0, right:11.0),
                                                                              child: Container(
                                                                                  margin: const EdgeInsets.symmetric(vertical: 2.0),
                                                                                  decoration: BoxDecoration(
                                                                                    color:ColorConstants.transparent,
                                                                                    borderRadius: BorderRadius.circular(4),
                                                                                  ),
                                                                                  child: Column(
                                                                                    children: [
                                                                                      AnimatedCrossFade(
                                                                                        firstChild: Container(), // Empty when collapsed
                                                                                        secondChild:  Padding(
                                                                                          padding: const EdgeInsets.only(left:10.0),
                                                                                          child: _buildDatabaseExpansionTile(filteredDatabases[dbIndex].database,filteredDatabases[dbIndex].id),
                                                                                        ),
                                                                                        crossFadeState: databaseExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                                                                                        duration: const Duration(milliseconds: 300), // Custom animation duration
                                                                                      ),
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
                                                    else if (state.isDBLoading!=null && state.isDBLoading == true) {
                                                      return Padding(
                                                        padding: const EdgeInsets.all(8.0),
                                                        child: SizedBox(
                                                          width: 20, // Width of the loader
                                                          height: 20, // Height of the loader
                                                          child: CircularProgressIndicator(
                                                            strokeWidth: 2, // Thickness of the circle
                                                            color: AppThemes.commonExpansionTileTextColor,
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
                            width:3,
                            height: MediaQuery.of(context).size.height,
                            bgColor: Theme.of(context).backgroundColor,
                            decoration: BoxDecoration(
                              border: Border(
                                right: BorderSide(
                                  color: Theme.of(context).dividerColor,
                                  width: 1.0,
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
    return BlocBuilder<HomeBloc,HomeState>(
      buildWhen: (previous, current) =>
      previous.tableListMap != current.tableListMap || previous.isTableLoadingMap != current.isTableLoadingMap,
        builder: (context,states) {
          if (states.isTableLoadingMap[databaseId]!=null && states.isTableLoadingMap[databaseId] == true) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: 20, // Width of the loader
                height: 20, // Height of the loader
                child: CircularProgressIndicator(
                  strokeWidth: 2, // Thickness of the circle
                  color: AppThemes.commonExpansionTileTextColor,
                ),
              ),
            );
          }
          else if (states.tableListMap!=null && states.tableListMap.isNotEmpty) {
            return ListView.builder(
              controller: _scrollController,
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: states.tableListMap[databaseId]!.length,
              itemBuilder: (context, tableIndex) {
                return  BlocBuilder<HomeBloc,HomeState>(
                    buildWhen: (previous, current) =>
                    previous.tableHoverNodes != current.tableHoverNodes,
                    builder: (context,states) {
                      bool isTableHovered = states.tableHoverNodes[states.tableListMap[databaseId]![tableIndex].id] ?? false;
                      return BlocBuilder<HomeBloc, HomeState>(
                          buildWhen: (previous, current) =>
                          previous.expandedNodes != current.expandedNodes,
                          builder: (context, state) {
                             bool isExpanded = state.expandedNodes[states.tableListMap[databaseId]![tableIndex].id] ?? false;
                            return Container(
                              child: Column(
                                children: [
                                  // Header Row with Custom Icon and Title
                                  BlocBuilder<HomeBloc, HomeState>(
                                      buildWhen: (previous, current) =>
                                      previous.selectedTable != current.selectedTable,
                                      builder: (context, selectedState) {
                                        String? selectedTableId="-1";
                                        if(selectedState.selectedTable!=null){
                                          selectedTableId= selectedState.selectedTable!.id;
                                        }
                                        return MouseRegion(
                                          onEnter: (event){
                                            context.read<HomeBloc>().add(HoverTableEvent(databaseId!,states.tableListMap[databaseId]![tableIndex].id!, true));
                                          },
                                          onExit: (event){
                                            context.read<HomeBloc>().add(HoverTableEvent(databaseId!, states.tableListMap[databaseId]![tableIndex].id!, false));
                                          },
                                          child: InkWell(
                                            onTap: () async {
                                              dbName = databaseName??"";
                                              dbId=databaseId??"";
                                              tableName=states.tableListMap[databaseId]![tableIndex].tablesInSqlApp??"";
                                              tableId=states.tableListMap[databaseId]![tableIndex].id??"";
                                              widget.onTileTapped!(true);
                                              homeBloc!.add(ColumnsListEvent(
                                                  params: {
                                                    "inputData": {
                                                      "db_name": dbName,
                                                      "table_name": tableName,
                                                      "table_id": tableId
                                                    }
                                                  }
                                              ));
                                              homeBloc!.add(BrowseListEvent(
                                                  params: {
                                                    "inputData": {
                                                      "db_name": dbName,
                                                      "table_name": tableName,
                                                      "table_id": tableId,
                                                      "limit": "10",
                                                      "page": "1",
                                                      "custom_query": "Select * From ${states.tableListMap[databaseId]![tableIndex].tablesInSqlApp};",
                                                    }
                                                  }
                                              ));

                                              QueryConstants.queryController.text="Select * From ${states.tableListMap[databaseId]![tableIndex].tablesInSqlApp};";
                                              BlocProvider.of<HomeBloc>(context).add(SelectNewTableEvent(selectedTable: states.tableListMap[databaseId]![tableIndex]));


                                            },
                                            child: Padding(
                                              padding: const EdgeInsets.only(left:22.0),
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: isTableHovered?Theme.of(context).colorScheme.surface : selectedTableId == states.tableListMap[databaseId]![tableIndex].id!? Theme.of(context).colorScheme.surface : ColorConstants.transparent,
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
                                                          Flexible(
                                                            child: RText(
                                                              text: states.tableListMap[databaseId]![tableIndex].tablesInSqlApp??"",
                                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                color: AppThemes.commonExpansionTileTextColor, // Custom text color
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 14,
                                                              ),
                                                              overflow: TextOverflow.ellipsis,
                                                            ),
                                                          ),
                                                          const SizedBox(width: 6),
                                                          Padding(
                                                            padding: const EdgeInsets.only(top:4.0),
                                                            child: RSVGIcon(
                                                              imageName: "dot",
                                                              imagePath: "svg",
                                                              height: 6.0,
                                                              width: 6.0,
                                                              color: AppThemes.commonTableColor, // Custom icon color
                                                            ),
                                                          ),
                                                          SizedBox(width:8.0),
                                                        ],
                                                      ),
                                                    ),

                                                    Visibility(
                                                      visible: isTableHovered || selectedTableId == states.tableListMap[databaseId]![tableIndex].id!,
                                                      maintainAnimation: true,
                                                      //maintainSize: true,
                                                      maintainState: true,
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        crossAxisAlignment: CrossAxisAlignment.center,
                                                        children: [
                                                          isExpanded?
                                                          InkWell(
                                                            onTap: () {
                                                              context.read<HomeBloc>().add(ToggleExpansionEvent(states.tableListMap[databaseId]![tableIndex].id!.toString()));
                                                            },
                                                            child: Icon(
                                                             Icons.keyboard_arrow_up,
                                                              color: AppThemes.commonExpansionTileTextColor,
                                                              size: 24.0, // Custom arrow size
                                                            ),
                                                          ):
                                                          InkWell(
                                                            onTap: () {
                                                              context.read<HomeBloc>().add(ToggleExpansionEvent(states.tableListMap[databaseId]![tableIndex].id!.toString()));
                                                              homeBloc!.add(ColumnsListEvent(
                                                                  params: {
                                                                    "inputData": {
                                                                      "db_name": databaseName,
                                                                      "table_name": states.tableListMap[databaseId]![tableIndex].tablesInSqlApp,
                                                                      "table_id": states.tableListMap[databaseId]![tableIndex].id
                                                                    }
                                                                  }
                                                              )
                                                              );
                                                            },
                                                            child: Icon(
                                                              Icons.keyboard_arrow_down,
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
                                                                /*if (selectedIndex == 0) {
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
                                                                }
                                                                else if (selectedIndex == 1) {
                                                                  widget.onCreateTable!(true, node, "rename");
                                                                }
                                                                else if (selectedIndex == 2) {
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
                                                                }
                                                                else if (selectedIndex == 3) {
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
                                                                }*/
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
                                                              child: Container(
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

                                                          SizedBox(width:5.0),
                                                        ],
                                                      ),
                                                    )



                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      }
                                  ),
                                  AnimatedCrossFade(
                                    firstChild: Container(), // Empty when collapsed
                                    secondChild:  Padding(
                                      padding: const EdgeInsets.only(left:10.0),
                                      child: _buildColumnsExpansionTile(states.tableListMap[databaseId]![tableIndex].id, states.tableListMap[databaseId]![tableIndex].tablesInSqlApp,
                                          states.tableListMap[databaseId]![tableIndex], databaseName, databaseId, isExpanded),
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
              },
            );
          }
          else {
            return Container();
          }
      }
    );
  }
  Widget _buildColumnsExpansionTile(String? tableId, String? tableName, Tables tablesItem, String? databaseName, String? databaseId, bool isExpanded) {
    return BlocBuilder<HomeBloc,HomeState>(
        buildWhen: (previous, current) => previous.columnListMap != current.columnListMap || previous.isColumnLoadingMap != current.isColumnLoadingMap,
        builder: (context,states) {
          if (states.isColumnLoadingMap[tableId]!=null && states.isColumnLoadingMap[tableId] == true && !isExpanded) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: 20, // Width of the loader
                height: 20, // Height of the loader
                child: CircularProgressIndicator(
                  strokeWidth: 2, // Thickness of the circle
                  color: AppThemes.commonExpansionTileTextColor,
                ),
              ),
            );
          }
          else if (states.columnListMap!=null && states.columnListMap.isNotEmpty) {
            return ListView.builder(
              controller: _scrollController,
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: states.columnListMap[tableId]?.length??0,
              itemBuilder: (context, columnIndex) {
                return  BlocBuilder<HomeBloc,HomeState>(
                    buildWhen: (previous, current) =>
                    previous.hoverNodes != current.hoverNodes,
                    builder: (context,states) {
                      bool isHovered = states.hoverNodes[states.columnListMap[tableId]![columnIndex].id] ?? false;
                      return BlocBuilder<HomeBloc, HomeState>(
                          buildWhen: (previous, current) => previous.selectedRowId != current.selectedRowId,
                          builder: (context, selectedState) {
                            String? selectedRowId = selectedState.selectedRowId??"-1";
                            return InkWell(
                              onTap: () async {
                                dbName = databaseName??"";
                                dbId=databaseId??"";
                                tableName=tableName??"";
                                tableId=tableId??"";
                                tableItem=tablesItem.toString();
                                columnName=states.columnListMap[tableId]![columnIndex].field??"";
                                columnId=states.columnListMap[tableId]![columnIndex].id??"";
                                columnItem=states.columnListMap[tableId]![columnIndex].toString();

                                QueryConstants.queryController.text="Select * From $tableName;";
                                BlocProvider.of<HomeBloc>(context).add(SelectBothNewColumnAndTable(states.columnListMap[tableId]![columnIndex].id, tablesItem));
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(left:22.0),
                                child: Container(
                                  margin: const EdgeInsets.symmetric(vertical: 2.0),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Column(
                                    children: [
                                      MouseRegion(
                                        onEnter: (event){
                                          context.read<HomeBloc>().add(HoverNodeEvent(states.columnListMap[tableId]![columnIndex].id!, true));
                                        },
                                        onExit: (event){
                                          context.read<HomeBloc>().add(HoverNodeEvent(states.columnListMap[tableId]![columnIndex].id!, false));
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: isHovered? Theme.of(context).colorScheme.surface:
                                            selectedRowId == states.columnListMap[tableId]![columnIndex].id! ?Theme.of(context).colorScheme.surface: ColorConstants.transparent,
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
                                                  text: states.columnListMap[tableId]![columnIndex].field! +" (${states.columnListMap[tableId]![columnIndex].type??"type"})",
                                                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                    color: AppThemes.commonExpansionTileTextColor, // Custom text color
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 14,
                                                  ),
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                              Visibility(
                                                visible: isHovered || selectedRowId == states.columnListMap[tableId]![columnIndex].id!,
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
                                                         /* widget.onTileTapped!(true);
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
                                                          }*/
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
                                                        child: Container(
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
                              ),
                            );
                          }
                      );
                    }
                );
              },
            );
          }
          else {
            return Container();
          }
        }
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

  void removePullTableNotifierAndDispatch(TableModelClass node, BuildContext context) {
    List<List<PositionDotTypeModel>> nodePullUpdateNotifier = dotPositionsNotifier.value
        .map((sublist) => sublist.whereType<PositionDotTypeModel>().toList()) // Remove null values
        .toList();
    // Remove only the sublist where any NodeTapModel matches the provided tableId
    nodePullUpdateNotifier.removeWhere((sublist) =>
        sublist.any((nodePull) => nodePull.tableId == node.tableId));
    dotPositionsNotifier.value = nodePullUpdateNotifier;

    //for pull end remove
    var nodePullEndNotifier = [...dotPanEndNotifier.value];

    nodePullEndNotifier.removeWhere((model) => model?.tableId == node.tableId || model?.firstTableId == node.tableId);
    dotPanEndNotifier.value=nodePullEndNotifier;

    BlocProvider.of<HomeBloc>(context).add(DotPanEndNotifierEvent(nodePullEndNotifier));
  }

  void removeTapTableNotifierAndDispatch(TableModelClass node, BuildContext context) {
    var homeState = BlocProvider.of<HomeBloc>(context, listen: false).state;

    // Convert nullable lists to non-nullable lists properly
    List<List<NodeTapModel>> nodeTapNotifier = homeState.nodeTapModelWithRelationPath
        .map((sublist) => sublist.whereType<NodeTapModel>().toList()) // Remove null values
        .toList();

    // Remove only the sublist where any NodeTapModel matches the provided tableId
    nodeTapNotifier.removeWhere((sublist) =>
        sublist.any((nodeTap) => nodeTap.tableId == node.tableId));

    // Dispatch event if changes occurred
    context.read<HomeBloc>().add(NodeTapModelWithRelationPathEvent(nodeTapNotifier));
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
    context.read<HomeBloc>().add(NodeTapModelWithRelationPathEvent(nodeTapNotifier));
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

}



