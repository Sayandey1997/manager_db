import 'dart:async';
import 'dart:js_interop' as js;
import 'package:quick_diagram/Common/common_all/common_function.dart';
import 'package:quick_diagram/home/hive_db_provider.dart';
import 'package:web/web.dart' as web;
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/helper/hover_builder.dart';
import 'package:quick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:quick_diagram/Common/helper/navigation_helper.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/bloc/home_state.dart';
import 'package:quick_diagram/home/editor_dashboard/common_view/create_database_popup.dart';
import 'package:quick_diagram/home/schema_screen/schema_screen.dart';
import 'package:quick_diagram/home/editor_dashboard/browser_view/new_dashboard_common_browser_view.dart';
import 'package:quick_diagram/home/editor_dashboard/search_view/model/NewDashboardSearchDataModel.dart';
import 'package:quick_diagram/home/editor_dashboard/table_view/create_table_common_view.dart';
import 'package:quick_diagram/home/editor_dashboard/browser_view/dynamic_browser_data_source.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/appbar/new_dashboard_appbar.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/bottom_panel/new_dashboard_bottombar.dart';

import 'package:quick_diagram/home/editor_dashboard/export_view/new_dashboard_common_export_view.dart';
import 'package:quick_diagram/home/editor_dashboard/import_view/new_dashboard_common_import_view.dart';
import 'package:quick_diagram/home/editor_dashboard/insert_view/new_dashboard_common_insert_view.dart';
import 'package:quick_diagram/home/editor_dashboard/query_view/new_dashboard_common_query_section.dart';
import 'package:quick_diagram/home/editor_dashboard/search_view/new_dashboard_common_search_view.dart';
import 'package:quick_diagram/home/editor_dashboard/structure_view/new_dashboard_common_table.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/left_panel/new_dashboard_left_panel.dart';
import 'package:quick_diagram/home/editor_dashboard/structure_view/new_dashboard_structure_view.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/model/column_model_class.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_column_model.dart';
import 'package:quick_diagram/home/editor_dashboard/insert_view/model/new_dashboard_insert_model.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_table_model_class.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/model/tab_index_data.dart';
import 'package:quick_diagram/home/schema_screen/model/table_column_height_width_model.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/model/table_model_class.dart';
import 'package:quick_diagram/home/schema_screen/model/table_position_model.dart';
import 'package:quick_diagram/home/theme/bloc/bloc.dart';
import 'package:quick_diagram/home/theme/bloc/state.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/r_widget/r_container.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_tabbar.dart';
import 'package:quick_diagram/r_widget/r_text.dart';

import '../syncfusion_flutter_data_table/datagrid_widget/runtime/column.dart';

ValueNotifier<double> bottomPanelHeight = ValueNotifier<double>(200);
ValueNotifier<bool> isBottomPanel = ValueNotifier<bool>(false);
var dataBaseListInitialCall=false;

//int numberOfColumn = 3;
class NewDashboard extends StatefulWidget {
  final String? dbName;
  final String? dbId;
  final String? tableName;
  final String? tableId;
  final bool? isBottomPanel;
  final bool? isCreateTable;
  final int? activeIndex;
  final String? active_index_label;
  final String? routeType;
  const NewDashboard({super.key, this.dbName, this.dbId, this.tableName, this.tableId, this.isBottomPanel,
    this.isCreateTable, this.activeIndex, this.active_index_label, this.routeType});

  @override
  State<NewDashboard> createState() => _NewDashboardState();
}

class _NewDashboardState extends State<NewDashboard>
    with TickerProviderStateMixin {
  ValueNotifier<bool> _selectionMax = ValueNotifier<bool>(false);
  final GlobalKey columnKey = GlobalKey();
  final GlobalKey leftPanelRowsKey = GlobalKey();

  ValueNotifier<bool> _isCreateTable = ValueNotifier<bool>(false);
  double rightPanelWidth = 300;
  double appbarSize = 74;
  ValueNotifier<String> selectionLeftTileType = ValueNotifier<String>("");
  ValueNotifier<String> selectionLeftTileName = ValueNotifier<String>("");
  ValueNotifier<TableModelClass?> selectionSchema =
  ValueNotifier<TableModelClass?>(null);

  TabController? tabController;
  ValueNotifier<TabIndexData> activeIndex = ValueNotifier(TabIndexData(0,""));
  TabController? tableTabController;
  late HomeBloc homeBloc;
  ValueNotifier<bool> isHoveredNotifier = ValueNotifier<bool>(false);
  final TextEditingController _searchController = TextEditingController();



  @override
  initState() {
    super.initState();
    homeBloc= BlocProvider.of<HomeBloc>(context,listen: false);
    getXDBCredentials();

    tabController = TabController(vsync: this, length: getTemplateTabsTitle().length);
    tabController?.addListener(
          () {
        if (tabController!.indexIsChanging) return;
        _handleTabSelection(tabController);
      },
    );

    tableTabController = TabController(vsync: this, length: getTemplateTableTabsTitle().length);
    tableTabController?.addListener(
          () {
        if (tableTabController!.indexIsChanging) return;
        _handleTableTabSelection(tableTabController);
      },
    );

    Constants.connectionSlug = Constants.workspaceConnection["inputData"]["user"];

    if(widget.isBottomPanel!=null && widget.routeType!=null && widget.routeType=="table" && widget.isCreateTable!=null){
      isBottomPanel.value = widget.isBottomPanel!;
      _isCreateTable.value = widget.isCreateTable!;
      activeIndex.value = TabIndexData(widget.activeIndex!, widget.active_index_label!);
      tabController!.animateTo(activeIndex.value.index);
    }
    if(widget.dbName!=null && widget.dbId!=null && widget.activeIndex!=null && widget.active_index_label!=null&&
        widget.routeType!=null && widget.routeType=="table"){
      homeBloc.add(DatabaseListEvent(params: const {}));
      homeBloc.add(CreateTableDropDownListEvent(params: const {}));
      Constants.dbName = widget.dbName!;
      Constants.dbId = widget.dbId!;
      isBottomPanel.value = widget.isBottomPanel ?? false;
      _isCreateTable.value = widget.isCreateTable ?? false;
      activeIndex.value = TabIndexData(widget.activeIndex!, widget.active_index_label!);
      tabController!.animateTo(activeIndex.value.index);
      int counter = 0;
      int numberOfColumn = 3;
      List<ColumnModelClass> newList = [];
      for (int i = 0; i < numberOfColumn; i++) {
        newList.add(ColumnModelClass(
            columnName: "",
            columnOldName: "",
            columnId: "${DateTime.now().millisecondsSinceEpoch}${counter++}",
            oldColumnId: "${DateTime.now().millisecondsSinceEpoch}${counter++}",
            columnType: "",
            oldColumnType: "",
            columnLength: "",
            oldColumnLength: "",
            columnDefault: "",
            oldColumnDefault: "",
            columnDefaultValue: "",
            oldColumnDefaultValue: "",
            columnCollation: "",
            oldColumnCollation: "",
            columnAttributes: "",
            oldColumnAttributes: "",
            columnNull: false,
            oldColumnNull: false,
            columnIndex: "",
            oldColumnIndex:"",
            columnAI: false,
            oldColumnAI: false,
            columnComment: "",
            oldColumnComment: "",
            columnVirtuality: "",
            oldColumnVirtuality: "",
            columnVirtualityValue: "",
            oldColumnVirtualityValue: "",
            columnMoveType: "",
            oldColumnMoveType: "",
            columnMediaType: "",
            oldColumnMediaType: "",
            columnDisplayTransformation: "",
            oldColumnDisplayTransformation: "",
            columnDisplayTransformationOption: "",
            oldColumnDisplayTransformationOption: "",
            columnInputTransformation: "",
            oldColumnInputTransformation: "",
            columnInputTransformationOption: "",
            oldColumnInputTransformationOption: ""
        ));
      }


      TableModelClass tableModelClass = TableModelClass(
          tableName: "",
          tableComments: "",
          numberOfColumn: numberOfColumn.toString(),
          bg_color: "",
          tableId: "${DateTime.now().millisecondsSinceEpoch}${counter++}",
          columnModelClass: newList);

      BlocProvider.of<HomeBloc>(context).add(AddNewTable(tableModelClass));
    }

    print("widget.routeType:${widget.routeType} widget.index: ${widget.activeIndex}");

    if(widget.isBottomPanel!=null && widget.routeType!=null && widget.routeType=="browser"){
      isBottomPanel.value = widget.isBottomPanel!;
      activeIndex.value = TabIndexData(widget.activeIndex!, widget.active_index_label!);
      tabController!.animateTo(activeIndex.value.index);
    }
    else if(widget.isBottomPanel!=null && widget.routeType!=null && widget.routeType=="structure"){
      isBottomPanel.value = widget.isBottomPanel!;
      activeIndex.value = TabIndexData(widget.activeIndex!, widget.active_index_label!);
      tabController!.animateTo(activeIndex.value.index);
    }
    else if(widget.isBottomPanel!=null && widget.routeType!=null && widget.routeType=="sql"){
      isBottomPanel.value = widget.isBottomPanel!;
      activeIndex.value = TabIndexData(widget.activeIndex!, widget.active_index_label!);
      tabController!.animateTo(activeIndex.value.index);
    }
    else if(widget.isBottomPanel!=null && widget.routeType!=null && widget.routeType=="search"){
      isBottomPanel.value = widget.isBottomPanel!;
      activeIndex.value = TabIndexData(widget.activeIndex!, widget.active_index_label!);
      tabController!.animateTo(activeIndex.value.index);
    }
    else if(widget.isBottomPanel!=null && widget.routeType!=null && widget.routeType=="insert"){
      isBottomPanel.value = widget.isBottomPanel!;
      activeIndex.value = TabIndexData(widget.activeIndex!, widget.active_index_label!);
      tabController!.animateTo(activeIndex.value.index);
    }
    else if(widget.isBottomPanel!=null && widget.routeType!=null && widget.routeType=="export"){
      isBottomPanel.value = widget.isBottomPanel!;
      activeIndex.value = TabIndexData(widget.activeIndex!, widget.active_index_label!);
      tabController!.animateTo(activeIndex.value.index);
    }
    else if(widget.isBottomPanel!=null && widget.routeType!=null && widget.routeType=="import"){
      isBottomPanel.value = widget.isBottomPanel!;
      activeIndex.value = TabIndexData(widget.activeIndex!, widget.active_index_label!);
      tabController!.animateTo(activeIndex.value.index);
    }

    if(widget.dbName!=null && widget.dbId!=null && widget.tableName!=null &&
        widget.tableId!=null && widget.activeIndex!=null && widget.active_index_label!=null&&
        widget.routeType!=null && widget.routeType=="browser"){
      Constants.dbName = widget.dbName!;
      Constants.dbId = widget.dbId!;
      Constants.tableName = widget.tableName!;
      Constants.tableId = widget.tableId!;
      isBottomPanel.value = widget.isBottomPanel ?? false;
      _isCreateTable.value = widget.isCreateTable ?? false;
      activeIndex.value = TabIndexData(widget.activeIndex!, widget.active_index_label!);
      tabController!.animateTo(activeIndex.value.index);
      homeBloc.add(
        BrowseDataEvent(params: {
          "inputData": {
            "db_name": Constants.dbName,
            "table_name": Constants.tableName,
            "table_id": Constants.tableId,
            "limit": "25",
            "page": "1",
            "custom_query":
            "Select * From ${Constants.tableName};",
          }
        }),
      );
      homeBloc.add(TablesListEvent(params: {
        "inputData": {
          "db_name": Constants.dbName,
          "db_id": Constants.dbId
        }
      }));
      var homeState = context.read<HomeBloc>().state;
      final Map<String, bool> databaseExpandedNodes = homeState.databaseExpandedNodes ?? {};
      var isExpanded=databaseExpandedNodes[Constants.dbId] ?? false;
      if(!isExpanded){
        context.read<HomeBloc>().add(DatabaseToggleExpansionEvent(Constants.dbId));
      }
      QueryConstants.queryController.text = "Select * From ${Constants.tableName};";
      context.read<HomeBloc>().add(SelectNewTableEvent(selectedTable: Tables(table_name: Constants.tableName, id: Constants.tableId)));
    }
    else if(widget.dbName!=null && widget.dbId!=null && widget.tableName!=null &&
        widget.tableId!=null && widget.activeIndex!=null && widget.active_index_label!=null&&
        widget.routeType!=null && widget.routeType=="structure"){
      Constants.dbName = widget.dbName!;
      Constants.dbId = widget.dbId!;
      Constants.tableName = widget.tableName!;
      Constants.tableId = widget.tableId!;
      isBottomPanel.value = widget.isBottomPanel ?? false;
      _isCreateTable.value = widget.isCreateTable ?? false;
      activeIndex.value = TabIndexData(widget.activeIndex!, widget.active_index_label!);
      tabController!.animateTo(activeIndex.value.index);
      homeBloc.add(
        StructureListEvent(params: {
          "inputData": {
            "db_name": Constants.dbName,
            "table_name": Constants.tableName,
            "table_id": Constants.tableId,
          }
        }),
      );
      homeBloc.add(TablesListEvent(params: {
        "inputData": {
          "db_name": Constants.dbName,
          "db_id": Constants.dbId
        }
      }));
      var homeState = context.read<HomeBloc>().state;
      final Map<String, bool> databaseExpandedNodes = homeState.databaseExpandedNodes ?? {};
      var isExpanded=databaseExpandedNodes[Constants.dbId] ?? false;
      if(!isExpanded){
        context.read<HomeBloc>().add(DatabaseToggleExpansionEvent(Constants.dbId));
      }
      QueryConstants.queryController.text = "Select * From ${Constants.tableName};";
      context.read<HomeBloc>().add(SelectNewTableEvent(selectedTable: Tables(table_name: Constants.tableName, id: Constants.tableId)));
    }
    else if(widget.dbName!=null && widget.dbId!=null && widget.tableName!=null &&
        widget.tableId!=null && widget.activeIndex!=null && widget.active_index_label!=null&&
        widget.routeType!=null && widget.routeType=="sql"){
      Constants.dbName = widget.dbName!;
      Constants.dbId = widget.dbId!;
      Constants.tableName = widget.tableName!;
      Constants.tableId = widget.tableId!;
      isBottomPanel.value = widget.isBottomPanel ?? false;
      _isCreateTable.value = widget.isCreateTable ?? false;
      activeIndex.value = TabIndexData(widget.activeIndex!, widget.active_index_label!);
      tabController!.animateTo(activeIndex.value.index);
      homeBloc.add(
        BrowseDataEvent(params: {
          "inputData": {
            "db_name": Constants.dbName,
            "table_name": Constants.tableName,
            "table_id": Constants.tableId,
            "limit": "25",
            "page": "1",
            "custom_query":
            "Select * From ${Constants.tableName};",
          }
        }),
      );

      homeBloc.add(TablesListEvent(params: {
        "inputData": {
          "db_name": Constants.dbName,
          "db_id": Constants.dbId
        }
      }));
      var homeState = context.read<HomeBloc>().state;
      final Map<String, bool> databaseExpandedNodes = homeState.databaseExpandedNodes ?? {};
      var isExpanded=databaseExpandedNodes[Constants.dbId] ?? false;
      if(!isExpanded){
        context.read<HomeBloc>().add(DatabaseToggleExpansionEvent(Constants.dbId));
      }
      QueryConstants.queryController.text = "Select * From ${Constants.tableName};";
      context.read<HomeBloc>().add(SelectNewTableEvent(selectedTable: Tables(table_name: Constants.tableName, id: Constants.tableId)));
    }
    else if(widget.dbName!=null && widget.dbId!=null && widget.tableName!=null &&
        widget.tableId!=null && widget.activeIndex!=null && widget.active_index_label!=null&&
        widget.routeType!=null && widget.routeType=="search"){
      Constants.dbName = widget.dbName!;
      Constants.dbId = widget.dbId!;
      Constants.tableName = widget.tableName!;
      Constants.tableId = widget.tableId!;
      isBottomPanel.value = widget.isBottomPanel ?? false;
      _isCreateTable.value = widget.isCreateTable ?? false;
      activeIndex.value = TabIndexData(widget.activeIndex!, widget.active_index_label!);
      tabController!.animateTo(activeIndex.value.index);

      homeBloc.add(
        BrowseSearchDataEvent(params: {
          "inputData": {
            "db_name": Constants.dbName,
            "table_name": Constants.tableName,
            "table_id": Constants.tableId,
            "limit": "25",
            "page": "1",
            "custom_query": "Select * From ${Constants.tableName};",
          }
        }),
      );
      var homeState = homeBloc.state;
      homeBloc.add(TablesListEvent(params: {
        "inputData": {
          "db_name": Constants.dbName,
          "db_id": Constants.dbId
        }
      }));
      final Map<String, bool> databaseExpandedNodes = homeState.databaseExpandedNodes ?? {};
      var isExpanded=databaseExpandedNodes[Constants.dbId] ?? false;
      if(!isExpanded){
        context.read<HomeBloc>().add(DatabaseToggleExpansionEvent(Constants.dbId));
      }
      QueryConstants.queryController.text = "Select * From ${Constants.tableName};";
      context.read<HomeBloc>().add(SelectNewTableEvent(selectedTable: Tables(table_name: Constants.tableName, id: Constants.tableId)));
    }
    else if(widget.dbName!=null && widget.dbId!=null && widget.tableName!=null &&
        widget.tableId!=null && widget.activeIndex!=null && widget.active_index_label!=null&&
        widget.routeType!=null && widget.routeType=="insert"){
      Constants.dbName = widget.dbName!;
      Constants.dbId = widget.dbId!;
      Constants.tableName = widget.tableName!;
      Constants.tableId = widget.tableId!;
      isBottomPanel.value = widget.isBottomPanel ?? false;
      _isCreateTable.value = widget.isCreateTable ?? false;
      activeIndex.value = TabIndexData(widget.activeIndex!, widget.active_index_label!);
      tabController!.animateTo(activeIndex.value.index);

      homeBloc.add(
        NewDashboardColumnInsertListEvent(params: {
          "inputData": {
            "db_name": Constants.dbName,
            "table_name": Constants.tableName,
            "table_id": Constants.tableId,
            "limit": "25",
            "page": "1",
            "custom_query": "Select * From ${Constants.tableName};",
          }
        }),
      );
      var homeState = homeBloc.state;
      homeBloc.add(TablesListEvent(params: {
        "inputData": {
          "db_name": Constants.dbName,
          "db_id": Constants.dbId
        }
      }));
      final Map<String, bool> databaseExpandedNodes = homeState.databaseExpandedNodes ?? {};
      var isExpanded=databaseExpandedNodes[Constants.dbId] ?? false;
      if(!isExpanded){
        context.read<HomeBloc>().add(DatabaseToggleExpansionEvent(Constants.dbId));
      }
      QueryConstants.queryController.text = "Select * From ${Constants.tableName};";
      context.read<HomeBloc>().add(SelectNewTableEvent(selectedTable: Tables(table_name: Constants.tableName, id: Constants.tableId)));
    }
    else if(widget.dbName!=null && widget.dbId!=null && widget.tableName!=null &&
        widget.tableId!=null && widget.activeIndex!=null && widget.active_index_label!=null&&
        widget.routeType!=null && widget.routeType=="export"){
      Constants.dbName = widget.dbName!;
      Constants.dbId = widget.dbId!;
      Constants.tableName = widget.tableName!;
      Constants.tableId = widget.tableId!;
      isBottomPanel.value = widget.isBottomPanel ?? false;
      _isCreateTable.value = widget.isCreateTable ?? false;
      activeIndex.value = TabIndexData(widget.activeIndex!, widget.active_index_label!);
      tabController!.animateTo(activeIndex.value.index);
      homeBloc.add(
        BrowseDataEvent(params: {
          "inputData": {
            "db_name": Constants.dbName,
            "table_name": Constants.tableName,
            "table_id": Constants.tableId,
            "limit": "25",
            "page": "1",
            "custom_query":
            "Select * From ${Constants.tableName};",
          }
        }),
      );
      homeBloc.add(TablesListEvent(params: {
        "inputData": {
          "db_name": Constants.dbName,
          "db_id": Constants.dbId
        }
      }));
      var homeState = context.read<HomeBloc>().state;
      final Map<String, bool> databaseExpandedNodes = homeState.databaseExpandedNodes ?? {};
      var isExpanded=databaseExpandedNodes[Constants.dbId] ?? false;
      if(!isExpanded){
        context.read<HomeBloc>().add(DatabaseToggleExpansionEvent(Constants.dbId));
      }
      QueryConstants.queryController.text = "Select * From ${Constants.tableName};";
      context.read<HomeBloc>().add(SelectNewTableEvent(selectedTable: Tables(table_name: Constants.tableName, id: Constants.tableId)));
    }
    else if(widget.dbName!=null && widget.dbId!=null && widget.tableName!=null &&
        widget.tableId!=null && widget.activeIndex!=null && widget.active_index_label!=null&&
        widget.routeType!=null && widget.routeType=="import"){
      Constants.dbName = widget.dbName!;
      Constants.dbId = widget.dbId!;
      Constants.tableName = widget.tableName!;
      Constants.tableId = widget.tableId!;
      isBottomPanel.value = widget.isBottomPanel ?? false;
      _isCreateTable.value = widget.isCreateTable ?? false;
      activeIndex.value = TabIndexData(widget.activeIndex!, widget.active_index_label!);
      tabController!.animateTo(activeIndex.value.index);

      homeBloc.add(TablesListEvent(params: {
        "inputData": {
          "db_name": Constants.dbName,
          "db_id": Constants.dbId
        }
      }));
      var homeState = context.read<HomeBloc>().state;
      final Map<String, bool> databaseExpandedNodes = homeState.databaseExpandedNodes ?? {};
      var isExpanded=databaseExpandedNodes[Constants.dbId] ?? false;
      if(!isExpanded){
        context.read<HomeBloc>().add(DatabaseToggleExpansionEvent(Constants.dbId));
      }
      QueryConstants.queryController.text = "Select * From ${Constants.tableName};";
      context.read<HomeBloc>().add(SelectNewTableEvent(selectedTable: Tables(table_name: Constants.tableName, id: Constants.tableId)));
    }
  }
  getXDBCredentials() async {
    String XDBCredentials = (await HiveDBService().hiveGetString("X-DB-Credentials")) ?? '';
    print("XDBCredentials::${XDBCredentials}");
    if(XDBCredentials.isEmpty){
      CustomNavigationHelper.router.go(
        CustomNavigationHelper.diagramDashboardPath,
      );
      showToastMessage(context, false, "Connection token expired.");
    }else{

      if(widget.dbName!=null && widget.dbId!=null && widget.tableName!=null &&
          widget.tableId!=null && widget.activeIndex!=null && widget.active_index_label!=null&&
          widget.routeType!=null){
        homeBloc.add(DatabaseListEvent(params: const {}));
        homeBloc.add(CreateTableDropDownListEvent(params: const {}));
      }else{
        pageRefresh();
      }
      if(dataBaseListInitialCall==false){
        homeBloc.add(DatabaseListEvent(params: const {}));
        homeBloc.add(CreateTableDropDownListEvent(params: const {}));
        dataBaseListInitialCall=true;
      }
    }
  }
  Future<void> pageRefresh() async {
    var token = (await HiveDBService().hiveGetString("X-DB-Credentials")) ?? '';
    if(Constants.connectionToken!=token){
    homeBloc.add(DatabaseListEvent(params: const {}));
    homeBloc.add(CreateTableDropDownListEvent(params: const {}));
    }
  }
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final size = MediaQuery.of(context).size;
    bottomPanelHeight.value = size.height - 200;

  }

  List<Tab> getTemplateTabsTitle() {
    return [
      Tab(
        height: 31,
        child: ValueListenableBuilder<TabIndexData>(
          valueListenable: activeIndex,
          builder: (context, _activeIndex, child) {
            return HoverBuilder(
              builder: (isHovered) {
                return Container(
                  height: 31,
                  width: 110,
                  decoration: BoxDecoration(
                    color: isHovered?AppThemes.color2:ColorConstants.transparent,
                    border: Border(
                      bottom: BorderSide(
                        color: _activeIndex.index == 0
                            ? AppThemes.appBlueColor
                            : Colors.transparent, // fallback when not active
                        width: 2.0,
                      ),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(top: 6.0, bottom: 6.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        RSVGIcon(
                            imageName: "browser",
                            imagePath: "svg",
                            height: 14.0,
                            width: 14.0,
                            color: _activeIndex.index ==0
                                ? AppThemes.color9
                                : AppThemes.color8
                        ),
                        SizedBox(width: 5.0,),
                        RText(
                          text: 'Browse',
                          style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                              fontWeight: FontWeight.w600,
                              color: _activeIndex.index == 0
                                  ? AppThemes.color9
                                  : AppThemes.color8
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
            );
          },
        ),
      ),
      Tab(
        height: 31,
        child: ValueListenableBuilder<TabIndexData>(
          valueListenable: activeIndex,
          builder: (context, _activeIndex, child) {
            return HoverBuilder(
                builder: (isHovered) {
                  return Container(
                    height: 31,
                    width: 110,
                    decoration: BoxDecoration(
                      color: isHovered?AppThemes.color2:ColorConstants.transparent,
                      border: Border(
                        bottom: BorderSide(
                          color: _activeIndex.index == 1
                              ? AppThemes.appBlueColor
                              : Colors.transparent, // fallback when not active
                          width: 2.0,
                        ),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(top: 6.0, bottom: 6.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        RSVGIcon(
                            imageName: "structure",
                            imagePath: "svg",
                            height: 13.0,
                            width: 13.0,
                            color: _activeIndex.index ==1
                                ? AppThemes.color9
                                : AppThemes.color8
                        ),
                        SizedBox(width: 5.0,),
                        RText(
                          text: 'Structure',
                          style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                              fontWeight: FontWeight.w600,
                              color: _activeIndex.index ==1
                                  ? AppThemes.color9
                                  : AppThemes.color8
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
            );
          },
        ),
      ),
      Tab(
        height: 31,
        child: ValueListenableBuilder<TabIndexData>(
          valueListenable: activeIndex,
          builder: (context, _activeIndex, child) {
            return HoverBuilder(
                builder: (isHovered) {
                  return Container(
                    height: 31,
                    width: 110,
                    decoration: BoxDecoration(
                      color: isHovered?AppThemes.color2:ColorConstants.transparent,
                      border: Border(
                        bottom: BorderSide(
                          color: _activeIndex.index == 2
                              ? AppThemes.appBlueColor
                              : Colors.transparent, // fallback when not active
                          width: 2.0,
                        ),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(top: 6.0, bottom: 6.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        RSVGIcon(
                            imageName: "sql",
                            imagePath: "svg",
                            height: 13.0,
                            width: 13.0,
                            color: _activeIndex.index ==2
                                ? AppThemes.color9
                                : AppThemes.color8
                        ),
                        SizedBox(width: 5.0,),
                        RText(
                          text: 'SQL',
                          style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                              fontWeight: FontWeight.w600,
                              color: _activeIndex.index ==2
                                  ? AppThemes.color9
                                  : AppThemes.color8
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
            );
          },
        ),
      ),
      Tab(
        height: 31,
        child: ValueListenableBuilder<TabIndexData>(
          valueListenable: activeIndex,
          builder: (context, _activeIndex, child) {
            return HoverBuilder(
                builder: (isHovered) {
                  return Container(
                    height: 31,
                    width: 110,
                    decoration: BoxDecoration(
                      color: isHovered?AppThemes.color2:ColorConstants.transparent,
                      border: Border(
                        bottom: BorderSide(
                          color: _activeIndex.index == 3
                              ? AppThemes.appBlueColor
                              : Colors.transparent, // fallback when not active
                          width: 2.0,
                        ),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(top: 6.0, bottom:6.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        RSVGIcon(
                            imageName: "search2",
                            imagePath: "svg",
                            height: 13.0,
                            width: 13.0,
                            color: _activeIndex.index ==3
                                ? AppThemes.color9
                                : AppThemes.color8
                        ),
                        SizedBox(width: 5.0,),
                        RText(
                          text: 'Search',
                          style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                              fontWeight: FontWeight.w600,
                              color: _activeIndex.index ==3
                                  ? AppThemes.color9
                                  : AppThemes.color8
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
            );
          },
        ),
      ),
      Tab(
        height: 31,
        child: ValueListenableBuilder<TabIndexData>(
          valueListenable: activeIndex,
          builder: (context, _activeIndex, child) {
            return HoverBuilder(
                builder: (isHovered) {
                  return Container(
                    height: 31,
                    width: 110,
                    decoration: BoxDecoration(
                      color: isHovered?AppThemes.color2:ColorConstants.transparent,
                      border: Border(
                        bottom: BorderSide(
                          color: _activeIndex.index == 4
                              ? AppThemes.appBlueColor
                              : Colors.transparent, // fallback when not active
                          width: 2.0,
                        ),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(top: 6.0, bottom: 6.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        RSVGIcon(
                            imageName: "insert",
                            imagePath: "svg",
                            height: 13.0,
                            width: 13.0,
                            color: _activeIndex.index ==4
                                ? AppThemes.color9
                                : AppThemes.color8
                        ),
                        SizedBox(width: 5.0,),
                        RText(
                          text: 'Insert',
                          style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                              fontWeight: FontWeight.w600,
                              color: _activeIndex.index ==4
                                  ? AppThemes.color9
                                  : AppThemes.color8
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
            );
          },
        ),
      ),
      Tab(
        height: 31,
        child: ValueListenableBuilder<TabIndexData>(
          valueListenable: activeIndex,
          builder: (context, _activeIndex, child) {
            return HoverBuilder(
                builder: (isHovered) {
                  return Container(
                    height: 31,
                    width: 110,
                    decoration: BoxDecoration(
                      color: isHovered?AppThemes.color2:ColorConstants.transparent,
                      border: Border(
                        bottom: BorderSide(
                          color: _activeIndex.index == 5
                              ? AppThemes.appBlueColor
                              : Colors.transparent, // fallback when not active
                          width: 2.0,
                        ),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(top: 6.0, bottom: 6.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        RSVGIcon(
                            imageName: "export",
                            imagePath: "svg",
                            height: 13.0,
                            width: 13.0,
                            color: _activeIndex.index ==5
                                ? AppThemes.color9
                                : AppThemes.color8
                        ),
                        SizedBox(width: 5.0,),
                        RText(
                          text: 'Export',
                          style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                              fontWeight: FontWeight.w600,
                              color: _activeIndex.index ==5
                                  ? AppThemes.color9
                                  : AppThemes.color8
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
            );
          },
        ),
      ),
      Tab(
        height: 31,
        child: ValueListenableBuilder<TabIndexData>(
          valueListenable: activeIndex,
          builder: (context, _activeIndex, child) {
            return HoverBuilder(
                builder: (isHovered) {
                  return Container(
                    height: 31,
                    width: 110,
                    decoration: BoxDecoration(
                      color: isHovered?AppThemes.color2:ColorConstants.transparent,
                      border: Border(
                        bottom: BorderSide(
                          color: _activeIndex.index == 6
                              ? AppThemes.appBlueColor
                              : Colors.transparent, // fallback when not active
                          width: 2.0,
                        ),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(top: 6.0, bottom: 6.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        RSVGIcon(
                            imageName: "import",
                            imagePath: "svg",
                            height: 14.0,
                            width: 14.0,
                            color: _activeIndex.index ==6
                                ? AppThemes.color9
                                : AppThemes.color8
                        ),
                        SizedBox(width: 5.0,),
                        RText(
                          text: 'Import',
                          style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                              fontWeight: FontWeight.w600,
                              color: _activeIndex.index ==6
                                  ? AppThemes.color9
                                  : AppThemes.color8
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
            );
          },
        ),
      ),

    ];
  }

  void _handleTabSelection(TabController? tabController) {

    print("activeIndex.value.label::${activeIndex.value.label}${tabController!.index}");
    if(tabController.index==1 && activeIndex.value.label=="browserEdit"){
      activeIndex.value = TabIndexData(1, "browserEdit");
      tabController!.animateTo(activeIndex.value.index);
    }
    else if(tabController.index==1 && activeIndex.value.label=="structureEdit"){
      activeIndex.value = TabIndexData(1, "structureEdit");
      tabController!.animateTo(activeIndex.value.index);
    }
    else if(tabController.index==1 && activeIndex.value.label=="addStructureColumn"){
      activeIndex.value = TabIndexData(1, "addStructureColumn");
      tabController!.animateTo(activeIndex.value.index);
    }
    else if(tabController.index==1 && activeIndex.value.label=="onStructureSave"){
      activeIndex.value = TabIndexData(1, "onStructureSave");
      tabController!.animateTo(activeIndex.value.index);
    }
    else if(tabController.index==0 && activeIndex.value.label=="structureBrowse"){
      activeIndex.value = TabIndexData(0, "structureBrowse");
      tabController!.animateTo(activeIndex.value.index);
    }
    else if(tabController.index==0 && activeIndex.value.label=="search"){
      activeIndex.value = TabIndexData(0, "search");
      tabController!.animateTo(activeIndex.value.index);
    }
    else if(tabController.index==0 && activeIndex.value.label=="sql"){
      activeIndex.value = TabIndexData(0, "sql");
      tabController!.animateTo(activeIndex.value.index);
    }
    else if(tabController.index==2 && activeIndex.value.label=="sql"){
      activeIndex.value = TabIndexData(2, "sql");
      tabController!.animateTo(activeIndex.value.index);
    }
    else if(tabController.index==4 && activeIndex.value.label=="browserEdit"){
      activeIndex.value = TabIndexData(4, "browserEdit");
      tabController!.animateTo(activeIndex.value.index);
    }
    else if(tabController.index==4 && activeIndex.value.label=="browserCopy"){
      activeIndex.value = TabIndexData(4, "browserCopy");
      tabController!.animateTo(activeIndex.value.index);
    }
    else if(tabController.index==0 && activeIndex.value.label=="insert"){
      activeIndex.value = TabIndexData(0, "insert");
      tabController!.animateTo(activeIndex.value.index);
    }
    else if(tabController.index==0 && activeIndex.value.label=="leftPanel"){
      activeIndex.value = TabIndexData(0, "leftPanel");
      tabController!.animateTo(activeIndex.value.index);
    }
    else if(tabController.index==4){
      browserEdit=false;
      browserCopy=false;
      activeIndex.value = TabIndexData(tabController.index,"");
      tabController!.animateTo(activeIndex.value.index);
    }
    else if(tabController.index==5){
      activeIndex.value = TabIndexData(tabController.index,"");
      tabController!.animateTo(activeIndex.value.index);
    }
    else if(tabController.index==6){
      activeIndex.value = TabIndexData(tabController.index,"");
      tabController!.animateTo(activeIndex.value.index);
    }
    else{
      activeIndex.value = TabIndexData(tabController.index,"");
      tabController!.animateTo(activeIndex.value.index);
    }


    editQueryStatus.value=false;
    Constants.querySectionHeight = ValueNotifier<double>(200);
    /*if(tabController.index==1 && activeIndex.value.label=="browserEdit"){
      homeBloc.add(
        StructureListEvent(params: {
          "inputData": {
            "db_name": Constants.dbName,
            "table_name": Constants.tableName,
            "table_id": Constants.tableId,
          }
        }),
      );
    }
    else if(tabController.index==1 && activeIndex.value.label=="browserCopy"){
      homeBloc.add(
        StructureListEvent(params: {
          "inputData": {
            "db_name": Constants.dbName,
            "table_name": Constants.tableName,
            "table_id": Constants.tableId,
          }
        }),
      );
    }
    else if(tabController.index==1 && activeIndex.value.label=="structureEdit"){
      homeBloc.add(
        StructureListEvent(params: {
          "inputData": {
            "db_name": Constants.dbName,
            "table_name": Constants.tableName,
            "table_id": Constants.tableId,
          }
        }),
      );
    }*/
  }




  List<Tab> getTemplateTableTabsTitle() {
    return [
      Tab(
        height: 31,
        child: ValueListenableBuilder<TabIndexData>(
          valueListenable: activeIndex,
          builder: (context, activeIndex, child) {
            return HoverBuilder(
                builder: (isHovered) {
                  return Container(
                    height: 31,
                    width: 110,
                    decoration: BoxDecoration(
                      color: isHovered?AppThemes.color2:ColorConstants.transparent,
                      border: Border(
                        bottom: BorderSide(
                          color: activeIndex.index == 0
                              ? AppThemes.appBlueColor
                              : Colors.transparent, // fallback when not active
                          width: 2.0,
                        ),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(top: 6.0, bottom: 6.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        RSVGIcon(
                            imageName: "table",
                            imagePath: "svg",
                            height: 14.0,
                            width: 14.0,
                            color: activeIndex.index ==0
                                ? AppThemes.color9
                                : AppThemes.color8
                        ),
                        SizedBox(width: 5.0,),
                        RText(
                          text: 'Table',
                          style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                              fontWeight: FontWeight.w600,
                              color: activeIndex.index ==0
                                  ? AppThemes.color9
                                  : AppThemes.color8
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
            );
          },
        ),
      ),
    ];
  }

  void _handleTableTabSelection(TabController? tabController) {
    print("table.activeIndex.value.label::${activeIndex.value.label}${tabController!.index}");
    if(tabController.index==0 && activeIndex.value.label==""){
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: NewDashboardAppbar(
          onCreateTable: (isCreatedTable) {
            //isCreateTable.value = isCreatedTable;
          },
          onSearchController: (searchController,searchValue){
            _searchController.text = searchValue;
          },
        ),
        body: Column(
          children: [
            Expanded(
              child: Container(
                //color: ColorConstants.blackOlive,
                child: ScrollConfiguration(
                  behavior: MyCustomScrollBehavior(),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ValueListenableBuilder<bool>(
                          valueListenable: _selectionMax,
                          builder: (context, selectionMax, child) {
                            return Row(
                              key: leftPanelRowsKey,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ValueListenableBuilder<double>(
                                  valueListenable: leftPanelWidth,
                                  builder: (context,leftPanelWidthValue,child) {
                                    return RepaintBoundary(
                                      child: Container(
                                        color: AppThemes.canvasBg,
                                        width: selectionMax ? 0 : leftPanelWidthValue,
                                        child: child, // Notice: Use the 'child' here
                                      ),
                                    );
                                  },
                                  child: Container(
                                    child: NewDashboardLeftPanel(
                                      onLeftPanelWidthChanged:(changesWidth){
                                        leftPanelWidth.value = changesWidth;
                                      },
                                      onCreateDatabase: (isCreatedDatabase,databaseType) {
                                        showDialog(
                                          barrierDismissible: false,
                                          context: context,
                                          builder: (BuildContext context) {
                                            return BlocListener<HomeBloc, HomeState>(
                                              listenWhen: (previous, current) =>
                                              previous.isDbCreateErrorLoading!= current.isDbCreateErrorLoading,
                                              listener: (context, state) {
                                                final isError = state.isDbCreateErrorLoading ?? false;
                                                if(isError==false){
                                                  Navigator.pop(context);
                                                }
                                              },
                                              child: CreateDatabasePopup(
                                                databaseType: databaseType,
                                                onTap: (value) {
                                                  if(value=="created"){

                                                  }
                                                },
                                              ),
                                            );
                                          },
                                        );
                                      },
                                      onCreateTable: (isCreatedTable,node,tableType, dbname,dbId) {
                                        isBottomPanel.value = true;
                                        _isCreateTable.value = true;
                                        activeIndex.value = TabIndexData(0,"CreateTable");
                                        tableTabController!.animateTo(activeIndex.value.index);

                                        int counter = 0;
                                        int numberOfColumn = 3;
                                        List<ColumnModelClass> newList = [];
                                        for (int i = 0; i < numberOfColumn; i++) {
                                          newList.add(ColumnModelClass(
                                              columnName: "",
                                              columnOldName: "",
                                              columnId: "${DateTime.now().millisecondsSinceEpoch}${counter++}",
                                              oldColumnId: "${DateTime.now().millisecondsSinceEpoch}${counter++}",
                                              columnType: "",
                                              oldColumnType: "",
                                              columnLength: "",
                                              oldColumnLength: "",
                                              columnDefault: "",
                                              oldColumnDefault: "",
                                              columnDefaultValue: "",
                                              oldColumnDefaultValue: "",
                                              columnCollation: "",
                                              oldColumnCollation: "",
                                              columnAttributes: "",
                                              oldColumnAttributes: "",
                                              columnNull: false,
                                              oldColumnNull: false,
                                              columnIndex: "",
                                              oldColumnIndex:"",
                                              columnAI: false,
                                              oldColumnAI: false,
                                              columnComment: "",
                                              oldColumnComment: "",
                                              columnVirtuality: "",
                                              oldColumnVirtuality: "",
                                              columnVirtualityValue: "",
                                              oldColumnVirtualityValue: "",
                                              columnMoveType: "",
                                              oldColumnMoveType: "",
                                              columnMediaType: "",
                                              oldColumnMediaType: "",
                                              columnDisplayTransformation: "",
                                              oldColumnDisplayTransformation: "",
                                              columnDisplayTransformationOption: "",
                                              oldColumnDisplayTransformationOption: "",
                                              columnInputTransformation: "",
                                              oldColumnInputTransformation: "",
                                              columnInputTransformationOption: "",
                                              oldColumnInputTransformationOption: ""
                                          ));
                                        }


                                        TableModelClass tableModelClass = TableModelClass(
                                            tableName: "",
                                            tableComments: "",
                                            numberOfColumn: numberOfColumn.toString(),
                                            bg_color: "",
                                            tableId: "${DateTime.now().millisecondsSinceEpoch}${counter++}",
                                            columnModelClass: newList);

                                        BlocProvider.of<HomeBloc>(context).add(AddNewTable(tableModelClass));



                                        final newUrl = Uri(
                                          path: '/connection/${Constants.connectionSlug}/table',
                                          queryParameters: {
                                            'db': dbname,
                                          },
                                        ).toString();

                                        Future.delayed(const Duration(milliseconds: 50), () {
                                          /*CustomNavigationHelper.router.go(
                                            Uri(
                                              path: '/connection/${Constants.connectionSlug}/table',
                                              queryParameters: {
                                                'db': dbname,
                                              },
                                            ).toString(),
                                            extra: {
                                              'dbName': dbname,
                                              'dbId': dbId,
                                              'tableName': Constants.tableName,
                                              'tableId': Constants.tableId,
                                              'isBottomPanel': true,
                                              'isCreateTable': false,
                                              'activeIndex': activeIndex.value.index,
                                              'active_index_label': activeIndex.value.label,
                                            },
                                          );*/

                                          web.window.history.pushState(
                                            {
                                              'dbName': dbname,
                                              'dbId': dbId,
                                              'tableName': Constants.tableName,
                                              'tableId': Constants.tableId,
                                              'isBottomPanel': true,
                                              'isCreateTable': false,
                                              'activeIndex': activeIndex.value.index,
                                              'active_index_label': activeIndex.value.label,
                                            }.jsify(),
                                            '',
                                            newUrl,
                                          );
                                        });






                                        /*showDialog(
                                          barrierDismissible: false,
                                          context: context,
                                          builder: (BuildContext context) {
                                            return CreateTablePopup(
                                              node: node,
                                              tableType: tableType,
                                              onTap: (value) {
                                                if(value=="created"){
                                                  activeIndex.value = TabIndexData(0,"");
                                                  tabController!.animateTo(activeIndex.value.index);
                                                }
                                              },
                                            );
                                          },
                                        );*/
                                      },
                                      onTableEditTapped:(value){
                                        isBottomPanel.value = true;
                                        _isCreateTable.value = false;
                                        activeIndex.value = TabIndexData(1,"structureEdit");
                                        tabController!.animateTo(1);

                                        print("Constants.tableName::${Constants.tableName}");
                                        print("value::${value}");
                                        if(value!=null && value.isNotEmpty && value=="structureEdit"){
                                          homeBloc.add(
                                            EditTableEvent(params: {
                                              "inputData": {
                                                "db_name": Constants.dbName,
                                                "table_name": Constants.tableName,
                                                "table_id": Constants.tableId,
                                              }
                                            }),
                                          );
                                        }

                                        final newUrl = Uri(
                                          path: '/connection/${Constants.connectionSlug}/structure',
                                          queryParameters: {
                                            'db': Constants.dbName,
                                            'table': Constants.tableName,
                                          },
                                        ).toString();



                                        Future.delayed(const Duration(milliseconds: 50), () {
                                          web.window.history.pushState(
                                            {
                                              'dbName': Constants.dbName,
                                              'dbId': Constants.dbId,
                                              'tableName': Constants.tableName,
                                              'tableId': Constants.tableId,
                                              'isBottomPanel': true,
                                              'isCreateTable': false,
                                              'activeIndex': 1,
                                              'active_index_label': "structureEdit",
                                            }.jsify(),
                                            '',
                                            newUrl,
                                          );
                                        });
                                      } ,
                                      onTableMenuItemTapped: (value) {
                                        if(value!=null && value.isNotEmpty && value=="browserEdit"){
                                          activeIndex.value = TabIndexData(2,"browserEdit");
                                          tabController!.animateTo(2);
                                        }
                                      },
                                      onTableColumnMenuItemTapped:(value, columnData){
                                        isBottomPanel.value = true;
                                        _isCreateTable.value = false;
                                        activeIndex.value = TabIndexData(1,"structureEdit");
                                        tabController!.animateTo(1);

                                        print("value::${value}");
                                        if(value!=null && value.isNotEmpty && value=="structureEdit"){
                                          String? rawDefault = columnData.columnDefault?.toString();
                                          String columnDefaultDisplay = (rawDefault == null)
                                              ? "NULL"
                                              : (rawDefault.trim().isEmpty)
                                              ? "NONE"
                                              : (rawDefault.toLowerCase().contains("current_timestamp"))
                                              ? "current_timestamp"
                                              : "As defined:";
                                          String rawType = columnData.type.toString().trim();
                                          String extractedValue = "";
                                          final regex = RegExp(r'\(([^)]+)\)$');
                                          final match = regex.firstMatch(rawType);
                                          if (match != null) {
                                            extractedValue = match.group(1) ?? "";
                                          }

                                          List<ColumnModelClass> newList = [
                                            ColumnModelClass(
                                              columnName: columnData.name.toString(),
                                              columnOldName: columnData.name.toString(),
                                              columnId: columnData.id.toString(),
                                              oldColumnId: columnData.id.toString(),
                                              columnType: extractBaseType(columnData.type.toString()),
                                              oldColumnType: extractBaseType(columnData.type.toString()),
                                              columnLength: extractedValue,
                                              oldColumnLength: extractedValue,
                                              columnDefault: columnData.key == "PRI" ? "None" : columnDefaultDisplay,
                                              oldColumnDefault: columnData.key == "PRI" ? "None" : columnDefaultDisplay,
                                              columnDefaultValue: columnData.columnDefault,
                                              oldColumnDefaultValue: columnData.columnDefault,
                                              columnCollation: columnData.collation?.toString() ?? "",
                                              oldColumnCollation: columnData.collation?.toString() ?? "",
                                              columnAttributes: "",
                                              oldColumnAttributes: "",
                                              columnNull: columnData.columnNull.toString().toLowerCase().contains('yes'),
                                              oldColumnNull: columnData.columnNull.toString().toLowerCase().contains('yes'),
                                              columnIndex: columnData.key.toString(),
                                              oldColumnIndex: columnData.key.toString(),
                                              columnAI: columnData.extra.toString().toLowerCase().contains('auto_increment'),
                                              oldColumnAI: columnData.extra.toString().toLowerCase().contains('auto_increment'),
                                              columnComment: columnData.comment.toString(),
                                              oldColumnComment: columnData.comment.toString(),
                                              columnVirtuality: "",
                                              oldColumnVirtuality: "",
                                              columnVirtualityValue: "",
                                              oldColumnVirtualityValue: "",
                                              columnMoveType: "",
                                              oldColumnMoveType: "",
                                              columnMediaType: "",
                                              oldColumnMediaType: "",
                                              columnDisplayTransformation: "",
                                              oldColumnDisplayTransformation: "",
                                              columnDisplayTransformationOption: "",
                                              oldColumnDisplayTransformationOption: "",
                                              columnInputTransformation: "",
                                              oldColumnInputTransformation: "",
                                              columnInputTransformationOption: "",
                                              oldColumnInputTransformationOption: "",
                                            )
                                          ];
                                          homeBloc.add(NewDashboardSelectEditListEvent(params: newList));

                                        }

                                        final newUrl = Uri(
                                          path: '/connection/${Constants.connectionSlug}/structure',
                                          queryParameters: {
                                            'db': Constants.dbName,
                                            'table': Constants.tableName,
                                          },
                                        ).toString();



                                        Future.delayed(const Duration(milliseconds: 50), () {
                                          web.window.history.pushState(
                                            {
                                              'dbName': Constants.dbName,
                                              'dbId': Constants.dbId,
                                              'tableName': Constants.tableName,
                                              'tableId': Constants.tableId,
                                              'isBottomPanel': true,
                                              'isCreateTable': false,
                                              'activeIndex': 1,
                                              'active_index_label': "structureEdit",
                                            }.jsify(),
                                            '',
                                            newUrl,
                                          );
                                        });


                                       /* Future.delayed(const Duration(milliseconds: 50), () {
                                          CustomNavigationHelper.router.go(
                                            Uri(
                                              path: '/connection/${Constants.connectionSlug}/structure',
                                              queryParameters: {
                                                'db': Constants.dbName,
                                                'table': Constants.tableName,
                                              },
                                            ).toString(),
                                            extra: {
                                              'dbName': Constants.dbName,
                                              'dbId': Constants.dbId,
                                              'tableName': Constants.tableName,
                                              'tableId': Constants.tableId,
                                              'isBottomPanel': true,
                                              'isCreateTable': false,
                                              'activeIndex': 1,
                                              'active_index_label': "structureEdit",
                                            },
                                          );
                                        });*/


                                      },
                                      onDatabaseNameTapped:(isBottomPanels){
                                        isBottomPanel.value = isBottomPanels;
                                      },
                                      onTileTapped: (isBottomPanels) {
                                        isBottomPanel.value = isBottomPanels;
                                        _isCreateTable.value = false;
                                        activeIndex.value = TabIndexData(0,"leftPanel");
                                        tabController!.animateTo(0);

                                        final newUrl = Uri(
                                          path: '/connection/${Constants.connectionSlug}/browser',
                                          queryParameters: {
                                            'db': Constants.dbName,
                                            'table': Constants.tableName,
                                          },
                                        ).toString();
                                        Future.delayed(const Duration(milliseconds: 50), () {
                                          web.window.history.pushState(
                                            {
                                              'dbName': Constants.dbName,
                                              'dbId': Constants.dbId,
                                              'tableName': Constants.tableName,
                                              'tableId': Constants.tableId,
                                              'isBottomPanel': true,
                                              'isCreateTable': false,
                                              'activeIndex': 0,
                                              'active_index_label': "leftPanel",
                                            }.jsify(),
                                            '',
                                            newUrl,
                                          );
                                        });


                                        /*Future.delayed(const Duration(milliseconds: 50), () {
                                          CustomNavigationHelper.router.go(
                                            Uri(
                                              path: '/connection/${Constants.connectionSlug}/browser',
                                              queryParameters: {
                                                'db': Constants.dbName,
                                                'table': Constants.tableName,
                                              },
                                            ).toString(),
                                            extra: {
                                              'dbName': Constants.dbName,
                                              'dbId': Constants.dbId,
                                              'tableName': Constants.tableName,
                                              'tableId': Constants.tableId,
                                              'isBottomPanel': true,
                                              'isCreateTable': false,
                                              'activeIndex': 0,
                                              'active_index_label': "leftPanel",
                                            },
                                          );
                                        });*/

                                      },
                                      searchController: _searchController,

                                    ),
                                  )
                                ),
                                ValueListenableBuilder<double>(
                                    valueListenable: leftPanelWidth,
                                    builder: (context,leftPanelWidthValue,child) {
                                    return RepaintBoundary(
                                      child: SizedBox(
                                        // Use SizedBox instead of Expanded
                                          width: selectionMax
                                              ? MediaQuery.sizeOf(context).width
                                              : (MediaQuery.sizeOf(context).width -
                                              leftPanelWidthValue)
                                              .clamp(0, double.infinity),
                                          child: child
                                      ),
                                    );
                                  },
                                  child: ValueListenableBuilder<String>(
                                    valueListenable: selectionLeftTileName,
                                    builder: (context, _selectionLeftTileName, child) {
                                      return _bodyWidget(selectionMax);
                                    },
                                  ),
                                ),
                              ],
                            );
                          },
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
            NewDashboardBottombar()
          ],
        ));
  }

  Widget _bodyWidget(bool selectionMax) {
    return BlocListener<HomeBloc, HomeState>(
      listenWhen: (previous, current) =>
      previous.renameTableLoading != current.renameTableLoading
          && (previous.tableListMap != current.tableListMap),
      listener: (ctx, state) {
        activeIndex.value = TabIndexData(0,"");
        tabController!.animateTo(0);
      },
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, state) {
          return Stack(
            children: [
              Column(
                children: [
                  Expanded(
                    child:  ValueListenableBuilder<double>(
                        valueListenable: leftPanelWidth,
                        builder: (context,leftPanelWidthValue,child) {
                        return Container(
                          color: AppThemes.color2,
                          width: double.infinity,
                          height: double.infinity,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.asset(context.read<ThemeBloc>().state.themeData== AppThemes.darkTheme ? "assets/icons/db_background_common.png" : "assets/icons/db_background_common.png",
                                  fit: BoxFit.cover),
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 10),
                                switchInCurve: Curves.easeInOut,
                                switchOutCurve: Curves.easeInOut,
                                child: Builder(
                                  builder: (context) {
                                    return SchemaScreen(
                                      onCreateTable: (isCreatedTable) {
                                        //isCreateTable.value = isCreatedTable;
                                      },
                                      onMaxTapped: (onMax) {
                                        _selectionMax.value = onMax!;
                                      },
                                      leftPanelWidth: leftPanelWidthValue
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                    ),
                  ),
                ],
              ),
              Visibility(
                visible: !selectionMax,
                child: ValueListenableBuilder<bool>(
                    valueListenable: isBottomPanel,
                    builder: (context, bottomPanelVisible, child) {
                    return Visibility(
                      visible: bottomPanelVisible,
                      child: Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Column(
                          children: [
                            Stack(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 3.0),
                                  child: Column(
                                    children: [
                                      Container(
                                        width: double.infinity,
                                        height: 1,
                                        decoration: BoxDecoration(
                                          color: AppThemes.color6,
                                        ),
                                      ),
                                      Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: AppThemes.getColor5(context),
                                        ),
                                        child: SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(left:0.0, right:15.0),
                                                child: ValueListenableBuilder<bool>(
                                                  valueListenable: _isCreateTable,
                                                  builder: (context, isCreateTable, child) {
                                                    return isCreateTable? _customTableTabView(context) : _customTabView(context);
                                                  }
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.only(top: 35.0),
                                  child: SizedBox(
                                    width: double.infinity,
                                    child: ValueListenableBuilder<double>(
                                      valueListenable: bottomPanelHeight,
                                      builder: (context, height, child) {
                                        if(height<0){
                                          height=0;
                                        }
                                        return RepaintBoundary(
                                          child: Container(
                                            height: height,
                                            child: child, // Notice: Use the 'child' here
                                          ),
                                        );
                                      },
                                      child: ValueListenableBuilder<bool>(
                                          valueListenable: _isCreateTable,
                                          builder: (context, isCreateTable, child) {
                                          return ValueListenableBuilder<TabIndexData>(
                                            valueListenable: activeIndex,
                                            builder: (context, activeIndex, _) {
                                              return isCreateTable? _buildBottomTableContent(activeIndex) : _buildBottomContent(activeIndex);
                                            },
                                          );
                                        }
                                      ),
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  behavior: HitTestBehavior.translucent,
                                  onVerticalDragUpdate: (details) {
                                    // Update height while dragging
                                    double newHeight = bottomPanelHeight.value - details.primaryDelta!;
                                    newHeight = newHeight.clamp(200, MediaQuery.sizeOf(context).height - 200); // Min 100px, Max 500px
                                    bottomPanelHeight.value = newHeight;
                                  },
                                  child: Align(
                                    alignment: Alignment.topRight,
                                    child: Padding(
                                      padding: const EdgeInsets.only(right: 35.0),
                                      child: MouseRegion(
                                        cursor: SystemMouseCursors.resizeRow,
                                        child: Container(
                                          width: 44,
                                          height: 6,
                                          decoration: BoxDecoration(
                                            color: AppThemes.color8,
                                            borderRadius: BorderRadius.circular(3),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                ),
              ),
            ],
          );
        }
      ),
    );
  }



  @override
  void dispose() {
    isBottomPanel.value = false;
    dbNameClick.value=false;
    tabController?.dispose();
    tableTabController?.dispose();
    super.dispose();
  }

  Widget _customTabView(BuildContext context) {
    return DefaultTabController(
      length: tabController!.length,
      child: RTab(
        //labelPadding: EdgeInsets.only(right: tabController!.length == 6 ? 12.0 : 43.0),
        padding: const EdgeInsets.only(left: 6.0),
        listTabs: getTemplateTabsTitle(),
        tabController: tabController,
        scrollable: true,
        tabAlignment: TabAlignment.start,
        indicator: UnderlineTabIndicator(
          // Thin blue underline
          borderSide: BorderSide(width: 2.0, color: AppThemes.appBlueColor,),
        ),
        onTabTap: (index) {
          if(index==0){
            tabController!.animateTo(0);

            homeBloc.add(
              BrowseDataEvent(params: {
                "inputData": {
                  "db_name": Constants.dbName,
                  "table_name": Constants.tableName,
                  "table_id": Constants.tableId,
                  "limit": "25",
                  "page": "1",
                  "custom_query": QueryConstants.queryController.text.isEmpty ? "Select * From ${Constants.tableName};" : QueryConstants.queryController.text,
                }
              }),
            );

            final newUrl = Uri(
              path: '/connection/${Constants.connectionSlug}/browser',
              queryParameters: {
                'db': Constants.dbName,
                'table': Constants.tableName,
              },
            ).toString();

            Future.delayed(const Duration(milliseconds: 50), () {
              web.window.history.pushState(
                {
                  'dbName': Constants.dbName,
                  'dbId': Constants.dbId,
                  'tableName': Constants.tableName,
                  'tableId': Constants.tableId,
                  'isBottomPanel': true,
                  'isCreateTable': false,
                  'activeIndex': 0,
                  'active_index_label': "",
                }.jsify(),
                '',
                newUrl,
              );
            });

            /*final newUrl = Uri(
              path: '/connection/${Constants.connectionSlug}/browser',
              queryParameters: {
                'db': Constants.dbName,
                'table': Constants.tableName,
              },
            ).toString();
            Future.delayed(const Duration(milliseconds: 50), () {
              html.window.history.pushState(
                {
                  'dbName': Constants.dbName,
                  'dbId': Constants.dbId,
                  'tableName': Constants.tableName,
                  'tableId': Constants.tableId,
                  'isBottomPanel': true,
                  'isCreateTable': false,
                  'activeIndex': 0,
                  'active_index_label': "",
                },
                '',
                newUrl,
              );
            });
*/

           /* CustomNavigationHelper.router.go(
              Uri(
                path: '/connection/${Constants.connectionSlug}/browser',
                queryParameters: {
                  'db': Constants.dbName,
                  'table': Constants.tableName,
                },
              ).toString(),
              extra: {
                'dbName': Constants.dbName,
                'dbId': Constants.dbId,
                'tableName': Constants.tableName,
                'tableId': Constants.tableId,
                'isBottomPanel': true,
                'isCreateTable': false,
                'activeIndex': 0,
                'active_index_label': "",
              },
            );*/
          }
          else if(index==1){
            tabController!.animateTo(1);
            //activeIndex.value = TabIndexData(1, "");

            homeBloc.add(
              StructureListEvent(params: {
                "inputData": {
                  "db_name": Constants.dbName,
                  "table_name": Constants.tableName,
                  "table_id": Constants.tableId,
                }
              }),
            );

            final newUrl = Uri(
              path: '/connection/${Constants.connectionSlug}/structure',
              queryParameters: {
                'db': Constants.dbName,
                'table': Constants.tableName,
              },
            ).toString();
            Future.delayed(const Duration(milliseconds: 50), () {
              web.window.history.pushState(
                {
                  'dbName': Constants.dbName,
                  'dbId': Constants.dbId,
                  'tableName': Constants.tableName,
                  'tableId': Constants.tableId,
                  'isBottomPanel': true,
                  'isCreateTable': false,
                  'activeIndex': 1,
                  'active_index_label': "",
                }.jsify(),
                '',
                newUrl,
              );
            });


           /* CustomNavigationHelper.router.go(
              Uri(
                path: '/connection/${Constants.connectionSlug}/structure',
                queryParameters: {
                  'db': Constants.dbName,
                  'table': Constants.tableName,
                },
              ).toString(),
              extra: {
                'dbName': Constants.dbName,
                'dbId': Constants.dbId,
                'tableName': Constants.tableName,
                'tableId': Constants.tableId,
                'isBottomPanel': true,
                'isCreateTable': false,
                'activeIndex': 1,
                'active_index_label': "",
              },
            );*/
          }
          else if(index==2){
            tabController!.animateTo(2);
            final newUrl = Uri(
              path: '/connection/${Constants.connectionSlug}/sql',
              queryParameters: {
                'db': Constants.dbName,
                'table': Constants.tableName,
              },
            ).toString();
            Future.delayed(const Duration(milliseconds: 50), () {
              web.window.history.pushState(
                {
                  'dbName': Constants.dbName,
                  'dbId': Constants.dbId,
                  'tableName': Constants.tableName,
                  'tableId': Constants.tableId,
                  'isBottomPanel': true,
                  'isCreateTable': false,
                  'activeIndex': 2,
                  'active_index_label': "",
                }.jsify(),
                '',
                newUrl,
              );
            });

           /* CustomNavigationHelper.router.go(
              Uri(
                path: '/connection/${Constants.connectionSlug}/sql',
                queryParameters: {
                  'db': Constants.dbName,
                  'table': Constants.tableName,
                },
              ).toString(),
              extra: {
                'dbName': Constants.dbName,
                'dbId': Constants.dbId,
                'tableName': Constants.tableName,
                'tableId': Constants.tableId,
                'isBottomPanel': true,
                'isCreateTable': false,
                'activeIndex': 2,
                'active_index_label': "",
              },
            );*/
          }
          else if(index==3){
            tabController!.animateTo(3);
            homeBloc.add(
              BrowseSearchDataEvent(params: {
                "inputData": {
                  "db_name": Constants.dbName,
                  "table_name": Constants.tableName,
                  "table_id": Constants.tableId,
                  "limit": "25",
                  "page": "1",
                  "custom_query": "Select * From ${Constants.tableName};",
                }
              }),
            );

            final newUrl = Uri(
              path: '/connection/${Constants.connectionSlug}/search',
              queryParameters: {
                'db': Constants.dbName,
                'table': Constants.tableName,
              },
            ).toString();
            Future.delayed(const Duration(milliseconds: 50), () {
              web.window.history.pushState(
                {
                  'dbName': Constants.dbName,
                  'dbId': Constants.dbId,
                  'tableName': Constants.tableName,
                  'tableId': Constants.tableId,
                  'isBottomPanel': true,
                  'isCreateTable': false,
                  'activeIndex': 3,
                  'active_index_label': "",
                }.jsify(),
                '',
                newUrl,
              );
            });

           /* CustomNavigationHelper.router.go(
              Uri(
                path: '/connection/${Constants.connectionSlug}/search',
                queryParameters: {
                  'db': Constants.dbName,
                  'table': Constants.tableName,
                },
              ).toString(),
              extra: {
                'dbName': Constants.dbName,
                'dbId': Constants.dbId,
                'tableName': Constants.tableName,
                'tableId': Constants.tableId,
                'isBottomPanel': true,
                'isCreateTable': false,
                'activeIndex': 3,
                'active_index_label': "",
              },
            );*/
          }
          else if(index==4){
            tabController!.animateTo(4);
            homeBloc.add(
              NewDashboardColumnInsertListEvent(params: {
                "inputData": {
                  "db_name": Constants.dbName,
                  "table_name": Constants.tableName,
                  "table_id": Constants.tableId,
                  "limit": "25",
                  "page": "1",
                  "custom_query": "Select * From ${Constants.tableName};",
                }
              }),
            );
            final newUrl = Uri(
              path: '/connection/${Constants.connectionSlug}/insert',
              queryParameters: {
                'db': Constants.dbName,
                'table': Constants.tableName,
              },
            ).toString();
            Future.delayed(const Duration(milliseconds: 50), () {
              web.window.history.pushState(
                {
                  'dbName': Constants.dbName,
                  'dbId': Constants.dbId,
                  'tableName': Constants.tableName,
                  'tableId': Constants.tableId,
                  'isBottomPanel': true,
                  'isCreateTable': false,
                  'activeIndex': 4,
                  'active_index_label': "",
                }.jsify(),
                '',
                newUrl,
              );
            });
           /* CustomNavigationHelper.router.go(
              Uri(
                path: '/connection/${Constants.connectionSlug}/insert',
                queryParameters: {
                  'db': Constants.dbName,
                  'table': Constants.tableName,
                },
              ).toString(),
              extra: {
                'dbName': Constants.dbName,
                'dbId': Constants.dbId,
                'tableName': Constants.tableName,
                'tableId': Constants.tableId,
                'isBottomPanel': true,
                'isCreateTable': false,
                'activeIndex': 4,
                'active_index_label': "",
              },
            );*/
          }
          else if(index==5){
            tabController!.animateTo(5);
            final newUrl = Uri(
              path: '/connection/${Constants.connectionSlug}/export',
              queryParameters: {
                'db': Constants.dbName,
                'table': Constants.tableName,
              },
            ).toString();
            Future.delayed(const Duration(milliseconds: 50), () {
              web.window.history.pushState(
                {
                  'dbName': Constants.dbName,
                  'dbId': Constants.dbId,
                  'tableName': Constants.tableName,
                  'tableId': Constants.tableId,
                  'isBottomPanel': true,
                  'isCreateTable': false,
                  'activeIndex': 5,
                  'active_index_label': "",
                }.jsify(),
                '',
                newUrl,
              );
            });
           /* CustomNavigationHelper.router.go(
              Uri(
                path: '/connection/${Constants.connectionSlug}/export',
                queryParameters: {
                  'db': Constants.dbName,
                  'table': Constants.tableName,
                },
              ).toString(),
              extra: {
                'dbName': Constants.dbName,
                'dbId': Constants.dbId,
                'tableName': Constants.tableName,
                'tableId': Constants.tableId,
                'isBottomPanel': true,
                'isCreateTable': false,
                'activeIndex': 5,
                'active_index_label': "",
              },
            );*/
          }
          else if(index==6){
            tabController!.animateTo(6);
            final newUrl =  Uri(
              path: '/connection/${Constants.connectionSlug}/import',
              queryParameters: {
                'db': Constants.dbName,
                'table': Constants.tableName,
              },
            ).toString();
            Future.delayed(const Duration(milliseconds: 50), () {
              web.window.history.pushState(
                {
                  'dbName': Constants.dbName,
                  'dbId': Constants.dbId,
                  'tableName': Constants.tableName,
                  'tableId': Constants.tableId,
                  'isBottomPanel': true,
                  'isCreateTable': false,
                  'activeIndex': 6,
                  'active_index_label': "",
                }.jsify(),
                '',
                newUrl,
              );
            });

           /* CustomNavigationHelper.router.go(
              Uri(
                path: '/connection/${Constants.connectionSlug}/import',
                queryParameters: {
                  'db': Constants.dbName,
                  'table': Constants.tableName,
                },
              ).toString(),
              extra: {
                'dbName': Constants.dbName,
                'dbId': Constants.dbId,
                'tableName': Constants.tableName,
                'tableId': Constants.tableId,
                'isBottomPanel': true,
                'isCreateTable': false,
                'activeIndex': 6,
                'active_index_label': "",
              },
            );*/
          }
        }
      ),
    );
  }
  Widget _buildBottomContent(TabIndexData tabIndex) {
    return IndexedStack(
      index: tabIndex.index,
      children: List.generate(8, (i) {
        if (tabIndex.index == i) {
          switch (i) {
            case 0:
              return NewDashboardCommonBrowse(
                onEditTap: (value) {
                  activeIndex.value = TabIndexData(4, "browserEdit");
                  tabController!.animateTo(activeIndex.value.index);
                },
                onCopyTap: (value) {
                  activeIndex.value = TabIndexData(4, "browserCopy");
                  tabController!.animateTo(activeIndex.value.index);
                },
              );
            case 1:
              return tabIndex.label == "structureEdit" || tabIndex.label == "addStructureColumn"
                ? NewDashboardCommonTableView(
                onSaveTap: (value) {
                  print("onSaveTap::${value}");
                  activeIndex.value = TabIndexData(1, value);
                  tabController!.animateTo(activeIndex.value.index);
                },
              )
                : NewDashboardStructureView(
                onEditTap: (value){
                  activeIndex.value = TabIndexData(1, value);
                  tabController!.animateTo(activeIndex.value.index);
                },
                onBrowseTap:(value,query){
                  QueryConstants.queryController.text=query;
                  homeBloc.add(
                    BrowseDataEvent(params: {
                      "inputData": {
                        "db_name": Constants.dbName,
                        "table_name": Constants.tableName,
                        "table_id": Constants.tableId,
                        "limit": "25",
                        "page": "1",
                        "custom_query": query.isEmpty ? "Select * From ${Constants.tableName};" : query,
                      }
                    }),
                  );
                  activeIndex.value = TabIndexData(0, value);
                  tabController!.animateTo(activeIndex.value.index);
                } ,
                onGoTap: (numberOfColumn,insertType,value){
                  activeIndex.value = TabIndexData(1, value);
                  tabController!.animateTo(activeIndex.value.index);
                },
              );
            case 2:
              return NewdashboardCommonQuerySection(
                onGoTap: (index) {
                  /*homeBloc.add(
                    BrowseDataEvent(params: {
                      "inputData": {
                        "db_name": Constants.dbName,
                        "table_name": Constants.tableName,
                        "table_id": Constants.tableId,
                        "limit": "25",
                        "page": "1",
                        "custom_query": QueryConstants.queryController.text,
                      }
                    }),
                  );*/
                  activeIndex.value = TabIndexData(index, "sql");
                  tabController!.animateTo(activeIndex.value.index);
                },
              );
            case 3:
              return NewDashboardCommonSearchView(
                onGoTap: (index,value) {
                  activeIndex.value = TabIndexData(index, value);
                  tabController!.animateTo(activeIndex.value.index);
                },
              );
            case 4:
              return NewDashboardInsertView(
                onGoTap: (value) {
                  activeIndex.value = TabIndexData(0, "insert");
                  tabController!.animateTo(activeIndex.value.index);
                },
              );
            case 5:
              return NewDashboardCommonExportView();
            case 6:
              return NewDashboardCommonImportView();
            default:
              return SizedBox();
          }
        } else {
          // return empty widget for non-active tab
          return const SizedBox.shrink();
        }
      }),
    );
  }


  Widget _customTableTabView(BuildContext context) {
    return DefaultTabController(
      length: tabController!.length,
      child: RTab(
        //labelPadding: EdgeInsets.only(right: tableTabController!.length == 6 ? 12.0 : 43.0),
        padding: const EdgeInsets.only(left: 6.0),
        listTabs: getTemplateTableTabsTitle(),
        tabController: tableTabController,
        scrollable: true,
        tabAlignment: TabAlignment.start,
        indicator: const UnderlineTabIndicator(
          borderSide: BorderSide(width: 2.0, color: AppThemes.appBlueColor,),
        ),
      ),
    );
  }
  Widget _buildBottomTableContent(TabIndexData tabIndex) {
    return IndexedStack(
      index: tabIndex.index,
      children: List.generate(2, (i) {
        if (tabIndex.index == i) {
          switch (i) {
            case 0:
              return CreateTableCommonView(
                  onCreateTableSuccessTap:(value){
                    isBottomPanel.value = true;
                    _isCreateTable.value = false;
                    activeIndex.value = TabIndexData(1,"");
                    tabController!.animateTo(1);
                    homeBloc.add(
                      StructureListEvent(params: {
                        "inputData": {
                          "db_name": Constants.dbName,
                          "table_name": Constants.tableName,
                          "table_id": Constants.tableId,
                        }
                      }),
                    );

                    final newUrl = Uri(
                      path: '/connection/${Constants.connectionSlug}/structure',
                      queryParameters: {
                        'db': Constants.dbName,
                        'table': Constants.tableName,
                      },
                    ).toString();
                    Future.delayed(const Duration(milliseconds: 50), () {
                      web.window.history.pushState(
                        {
                          'dbName': Constants.dbName,
                          'dbId': Constants.dbId,
                          'tableName': Constants.tableName,
                          'tableId': Constants.tableId,
                          'isBottomPanel': true,
                          'isCreateTable': false,
                          'activeIndex': 1,
                          'active_index_label': "",
                        }.jsify(),
                        '',
                        newUrl,
                      );
                    });
                  }
              );
            default:
              return SizedBox();
          }
        } else {
          // return empty widget for non-active tab
          return const SizedBox.shrink();
        }
      }),
    );
  }
  String extractBaseType(String rawType) {
    final match = RegExp(r'^([a-zA-Z]+)').firstMatch(rawType);
    return match != null ? match.group(1)! : rawType;
  }


}
