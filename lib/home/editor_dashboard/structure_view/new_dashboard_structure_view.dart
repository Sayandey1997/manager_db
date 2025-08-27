import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/bloc/home_bloc.dart';
import 'package:kuick_diagram/home/bloc/home_event.dart';
import 'package:kuick_diagram/home/bloc/home_state.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/browser_delete_popup.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/dynamic_browser_data_source.dart' show DynamicDataSource, browserCopy, browserEdit, browserOperationType;
import 'package:kuick_diagram/home/editor_dashboard/browser_view/new_dashboard_common_browser_shimmer.dart';
import 'package:kuick_diagram/home/editor_dashboard/insert_view/dynamic_insert_data_source.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/new_dashboard.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/new_dashboard_left_panel.dart';
import 'package:kuick_diagram/home/editor_dashboard/structure_view/dynamic_structure_data_source.dart';
import 'package:kuick_diagram/home/editor_dashboard/structure_view/new_dashboard_structure_view_shimmer.dart';
import 'package:kuick_diagram/home/editor_dashboard/structure_view/structure_column_delete_popup.dart';
import 'package:kuick_diagram/home/editor_dashboard/structure_view/structure_move_column_popup.dart';
import 'package:kuick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/helper/enums.dart';
import 'package:kuick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/runtime/column.dart';
import 'package:kuick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';
import 'package:kuick_diagram/home/hive_db_provider.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/model/browse_data_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/model/browser_sort_key_list.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/model/column_model_class.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_column_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/insert_view/model/new_dashboard_insert_model.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_bloc.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_state.dart';
import 'package:kuick_diagram/r_widget/r_checkBox.dart';
import 'package:kuick_diagram/r_widget/r_container_button.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';
import 'package:sqlparser/sqlparser.dart' as sql;


var structureModify=false;
TextEditingController columnInsertionController = TextEditingController();
var columnModificationType="";
class NewDashboardStructureView extends StatefulWidget implements PreferredSizeWidget {
  final void Function(String, String, String)? onGoTap;
  final void Function(String)? onEditTap;
  final void Function(String,String)? onBrowseTap;
  const NewDashboardStructureView({super.key, this.onGoTap, this.onEditTap, this.onBrowseTap});

  @override
  State<NewDashboardStructureView> createState() => _NewDashboardStructureViewState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewDashboardStructureViewState extends State<NewDashboardStructureView> {
  ValueNotifier<String> selectedColumnInsertionList = ValueNotifier<String>("");
  List<String> columnInsertionList = [];
  late HomeBloc homeBloc;
  final DataGridController _dataGridController = DataGridController();
  final GlobalKey<SfDataGridState> _dataGridKey = GlobalKey<SfDataGridState>();
  final ValueNotifier<int> _isEditColumnLength = ValueNotifier<int>(-1);
  late TextEditingController columnLengthController;
  final ValueNotifier<int> _columnValue = ValueNotifier<int>(1);
  void _increment() {
    if (_columnValue.value <15){
      _columnValue.value++;
    }

  }

  void _decrement() {
    if (_columnValue.value > 1) _columnValue.value--;
  }


  @override
  void initState() {
    super.initState();
    homeBloc= BlocProvider.of<HomeBloc>(context,listen: false);
    columnInsertionList = [
      "at beginning of table",
    ];
    columnLengthController = TextEditingController(text: "-1");
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.color5,
      body:  BlocConsumer<ConnectivityBloc, ConnectivityState>(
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
                return  BlocBuilder<HomeBloc, HomeState>(
                    buildWhen: (previous, current) => previous.structureListMap != current.structureListMap ||
                        previous.isStructureLoadingMap != current.isStructureLoadingMap,
                    builder: (context, state) {
                      if (state.isStructureLoadingMap[Constants.tableId] == true) {
                        return NewDashboardStructureViewShimmer();
                      }
                      else if (state.structureListMap!=null && state.structureListMap.isNotEmpty && state.structureListMap[Constants.tableId]!=null) {
                        columnInsertionList=[];
                        columnInsertionList = [
                          "at beginning of table",
                        ];
                        for(int i=0; i<state.structureListMap[Constants.tableId]!.length; i++){
                          columnInsertionList.add("after ${state.structureListMap[Constants.tableId]![i].name!}");
                        }


                        List<Columns> data=[];
                        late DynamicStructureDataSource dataSource;

                        ValueNotifier<bool> checkAll = ValueNotifier<bool>(false);
                        ValueNotifier<bool> isUncheckedRow = ValueNotifier<bool>(false);
                        checkAll.addListener(() {
                          dataSource.toggleAll(checkAll.value);
                          // If all are checked again, mark as not having any unchecked rows
                          if (checkAll.value) {
                            isUncheckedRow.value = false;
                          }
                        });

                        List<GridColumn> columns = [];
                        data = state.structureListMap[Constants.tableId]??[];

                        if(browserEdit==false && browserCopy==false){
                          browserOperationType="insert";
                          List<List<NewDashboardInsertDataModel>> newDashboardAllInsertList=[];
                          List<NewDashboardInsertDataModel> newDashboardInsertList=[];
                          for(int i=0; i<data.length; i++){
                            NewDashboardInsertDataModel  newDashboardInsertDataModel=
                            NewDashboardInsertDataModel(column: data[i].name, type: data[i].type, isNull: "No" ,value:"");
                            newDashboardInsertList.add(newDashboardInsertDataModel);
                          }
                          newDashboardAllInsertList.add(newDashboardInsertList);
                          BlocProvider.of<HomeBloc>(context)
                              .add(NewDashboardInsertListEvent(params: newDashboardAllInsertList));
                        }


                        if (data.isNotEmpty) {
                          dataSource = DynamicStructureDataSource(
                            data,
                            context,
                            checkAll,
                            unCheckedRow: (anyUnchecked) {
                              isUncheckedRow.value = anyUnchecked;
                            },
                            onEditTap: (value) {
                              widget.onEditTap!(value);
                            },
                          );

                          final columnNames = data.first.toJson().keys
                              .where((key) => key != 'id' && key != 'privileges');


                          columns = [
                            GridColumn(
                              columnName: 'Checkbox',
                              width: 70, // minimal width
                              columnWidthMode: ColumnWidthMode.none, // must disable auto sizing
                              label: Container(
                                decoration: BoxDecoration(
                                  color: AppThemes.color1,
                                  border: Border(
                                    right: BorderSide(color:  AppThemes.color4, width: 1), // Vertical divider color

                                  ),
                                ),
                                alignment: Alignment.centerLeft,
                                child: Padding(
                                  padding: const EdgeInsets.only(left:12.0, right:8),
                                  child: SizedBox(width: 14),
                                ),
                              )
                            ),

                            GridColumn(
                              columnName: 'Hash',
                              columnWidthMode: ColumnWidthMode.none,
                              width: 70,
                              label: Container(
                                decoration: BoxDecoration(
                                  color: AppThemes.color1,
                                  border: Border(
                                    right: BorderSide(color:  AppThemes.color4, width: 1),
                                  ),
                                ),
                                alignment: Alignment.centerLeft,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 8.0, right: 8),
                                  child: RText(
                                    text: "#",
                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                      color: AppThemes.color9
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            ...columnNames.map((name) => GridColumn(
                              columnName: name,
                              label: Container(
                                decoration: BoxDecoration(
                                  color: AppThemes.color1,
                                  border: Border(
                                    right: BorderSide(
                                      color: AppThemes.color4,
                                      width: 1,
                                    ),
                                  ),
                                ),
                                alignment: Alignment.centerLeft,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                                  child: RText(
                                    text: name.capitalizeFirstCharOnly(),
                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                      color: AppThemes.color9,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            )),

                            GridColumn(
                              columnName: 'Action',
                              width: 100,
                              columnWidthMode: ColumnWidthMode.none,
                              label: Container(
                                decoration: BoxDecoration(
                                  color: AppThemes.color1,
                                  border: Border(
                                    right: BorderSide(color: AppThemes.color4, width: 1),
                                  ),
                                ),
                                alignment: Alignment.centerLeft,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 8.0, right: 8),
                                  child: RText(
                                    text: "Action".capitalizeFirstCharOnly(),
                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                      color:  AppThemes.color9,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ];
                        }





                        return Stack(
                          children: [
                            CustomScrollView(
                              slivers: [
                                /*SliverToBoxAdapter(
                                  child:Container(
                                    width:MediaQuery.sizeOf(context).width-leftPanelWidth.value,
                                    decoration: BoxDecoration(
                                      color: AppThemes.color2,
                                      borderRadius: BorderRadius.circular(0),
                                      border: Border(
                                        bottom: BorderSide(color: AppThemes.color5, width: 1),
                                      ),
                                    ),
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 12.0,top: 15,bottom: 15),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            RText(
                                              text: "Table structure",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 13,
                                                  color: AppThemes.color9
                                              ),
                                            ),
                                            SizedBox(width: 41,),
                                            RText(
                                              text: "Relation view",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 13,
                                                  color: AppThemes.color9
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),*/
                                SliverPersistentHeader(
                                  pinned: true,
                                  delegate: StickyTableDelegate(
                                    height: MediaQuery.of(context).size.height,
                                    child: state.structureListMap[Constants.tableId] != null && state.structureListMap[Constants.tableId]!.isNotEmpty?
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        ValueListenableBuilder<double>(
                                            valueListenable: bottomPanelHeight,
                                            builder: (context, _bottomPanelHeight, _) {
                                              return RepaintBoundary(
                                                child: Container(
                                                    height: _bottomPanelHeight-92,
                                                    //height: MediaQuery.of(context).size.height*0.5,
                                                    width: MediaQuery.of(context).size.width,
                                                    decoration: BoxDecoration(
                                                      color: AppThemes.color4,
                                                    ),
                                                    child:Padding(
                                                      padding: const EdgeInsets.only(right:6.0),
                                                      child: SfDataGrid(
                                                        key: _dataGridKey,
                                                        controller: _dataGridController,
                                                        //allowColumnsResizing: true,
                                                        columnWidthCalculationRange: ColumnWidthCalculationRange.allRows,
                                                        onColumnResizeUpdate: (details) => true,
                                                        showVerticalScrollbar: true,
                                                        showHorizontalScrollbar: true,
                                                        source: dataSource,
                                                        columns: columns,
                                                        columnWidthMode: ColumnWidthMode.auto,
                                                        gridLinesVisibility: GridLinesVisibility.none,
                                                        headerGridLinesVisibility: GridLinesVisibility.none,
                                                        rowHeight: 35,
                                                        headerRowHeight: 35,
                                                      ),
                                                    )

                                                ),
                                              );
                                            }
                                        ),
                                      ],
                                    ):
                                    SizedBox(
                                      width: MediaQuery.sizeOf(context).width-leftPanelWidth.value,
                                      child: Padding(
                                        padding: const EdgeInsets.only(top: 100.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            RSVGIcon(
                                              imageName: "no_data_found",
                                              imagePath: "svg",
                                              width: 245,
                                              height: 150,
                                                color: AppThemes.color8
                                            ),
                                            const SizedBox(height: 20),
                                            RText(
                                              text: "No Data Found",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                fontSize: 14,
                                                color: AppThemes.color8
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  ),
                                ),
                              ],
                            ),


                            Positioned(
                              bottom: 0.0,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: MediaQuery.of(context).size.width-leftPanelWidth.value,
                                    decoration: BoxDecoration(
                                      color: AppThemes.color5,
                                    ),
                                    child:SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 12, right: 12.2, top: 12.2, bottom: 12.2),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            ValueListenableBuilder<bool>(
                                              valueListenable: checkAll,
                                              builder: (context, checkAlls, _) {
                                                return ValueListenableBuilder<bool>(
                                                    valueListenable: isUncheckedRow,
                                                    builder: (context, isUncheckedRows, _) {
                                                      final checkboxValue = checkAlls && !isUncheckedRows;
                                                      return Row(
                                                        children: [
                                                          RCheckBox(
                                                            value: checkboxValue,
                                                            onChanged: (value) {
                                                              checkAll.value = value ?? false;
                                                            },
                                                            width: 14,
                                                            height: 14,
                                                            border: true,
                                                            selectionColor: AppThemes.appBlueColor,
                                                            unSelectionBorderColor: AppThemes.color9,
                                                            selectionTickColor: AppThemes.notificationCountColor,
                                                            label: "Check all",
                                                            labelStyle: TextStyleTypography.typoNormalStyle14.copyWith(
                                                              fontWeight: FontWeight.w400,
                                                              fontSize: 14,
                                                              color: AppThemes.color9,
                                                            ),
                                                            labelSpacing: 10,
                                                          ),
                                                        ],
                                                      );
                                                    }
                                                );
                                              },
                                            ),
                                            SizedBox(width: 28),
                                            RText(
                                              text: "with selected",
                                              style: TextStyleTypography.typoNormalStyle12.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: AppThemes.color8,
                                              ),
                                            ),
                                            SizedBox(width: 14.0),
                                            InkWell(
                                              splashColor: ColorConstants.transparent,
                                              focusColor: ColorConstants.transparent,
                                              hoverColor: ColorConstants.transparent,
                                              highlightColor: ColorConstants.transparent,
                                              onTap: () {
                                                final selectedRows = dataSource.rowChecked.entries
                                                    .where((entry) => entry.value)
                                                    .map((entry) => entry.key)
                                                    .toList();
                                                final selectedData = selectedRows.map((row) {
                                                  return row.getCells().first.value as Columns;
                                                }).toList();
                                                if (selectedData.isEmpty) {
                                                  showToastMessage(ctx!, false, "Please select atleast one column!");
                                                }else{
                                                  List<String> columnNames = [];
                                                  for (int actualRowIndex=0; actualRowIndex<selectedData.length; actualRowIndex++) {
                                                    String? columnName = selectedData[actualRowIndex].name?.toString();
                                                    if (columnName != null && columnName.isNotEmpty) {
                                                      columnNames.add(columnName);
                                                    }
                                                  }
                                                  String allColumnName = columnNames.join(", ");
                                                  String sqlQuery = "SELECT $allColumnName FROM ${Constants.tableName};";

                                                  if(widget.onBrowseTap!=null){
                                                    widget.onBrowseTap!("structureBrowse",sqlQuery);
                                                  }

                                                }
                                              },
                                              child: Row(
                                                children: [
                                                  RSVGIcon(
                                                    imageName: "browser",
                                                    imagePath: "svg",
                                                    width: 13,
                                                    height: 13,
                                                    color: AppThemes.color9,
                                                  ),
                                                  SizedBox(width: 5),
                                                  RText(
                                                    text: "Browse",
                                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: 14,
                                                      color: AppThemes.color9,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),

                                            SizedBox(width: 14),
                                            InkWell(
                                              splashColor: ColorConstants.transparent,
                                              focusColor: ColorConstants.transparent,
                                              hoverColor: ColorConstants.transparent,
                                              highlightColor: ColorConstants.transparent,
                                              onTap: (){
                                                List<ColumnModelClass> newList = [];

                                                final selectedRows = dataSource.rowChecked.entries
                                                    .where((entry) => entry.value)
                                                    .map((entry) => entry.key)
                                                    .toList();
                                                final selectedData = selectedRows.map((row) {
                                                  return row.getCells().first.value as Columns;
                                                }).toList();

                                                if (selectedData.isEmpty) {
                                                  showToastMessage(ctx!, false, "Please select atleast one column!");
                                                }else{
                                                  widget.onEditTap!("structureEdit");
                                                  columnModificationType="structureEdit";
                                                  for (int actualRowIndex=0; actualRowIndex<selectedData.length; actualRowIndex++) {
                                                    String? rawDefault = selectedData[actualRowIndex].columnDefault?.toString();
                                                    String columnDefaultDisplay;
                                                    if (rawDefault == null) {
                                                      columnDefaultDisplay = "NULL";
                                                    } else if (rawDefault.trim().isEmpty) {
                                                      columnDefaultDisplay = "NONE";
                                                    } else if (rawDefault.toLowerCase().contains("current_timestamp")) {
                                                      columnDefaultDisplay = "current_timestamp";
                                                    } else {
                                                      columnDefaultDisplay = "As defined:";
                                                    }
                                                    String rawType = selectedData[actualRowIndex].type.toString().trim();
                                                    String extractedValue="";
                                                    final regex = RegExp(r'\(([^)]+)\)$'); // Matches content inside the last parentheses if at the end
                                                    final match = regex.firstMatch(rawType);
                                                    if (match != null) {
                                                      extractedValue = match.group(1)??""; // e.g., "100" or "10,2"
                                                    }

                                                    newList.add(ColumnModelClass(
                                                      columnName: selectedData[actualRowIndex].name.toString(),
                                                      columnOldName: selectedData[actualRowIndex].name.toString(),
                                                      columnId: selectedData[actualRowIndex].id.toString(),
                                                      oldColumnId: selectedData[actualRowIndex].id.toString(),
                                                      columnType: extractBaseType(selectedData[actualRowIndex].type.toString()),
                                                      oldColumnType: extractBaseType(selectedData[actualRowIndex].type.toString()),
                                                      columnLength: extractedValue,
                                                      oldColumnLength: extractedValue,
                                                      columnDefault: selectedData[actualRowIndex].key=="PRI" ? "None": columnDefaultDisplay,
                                                      oldColumnDefault: selectedData[actualRowIndex].key=="PRI" ? "None": columnDefaultDisplay,
                                                      columnDefaultValue: selectedData[actualRowIndex].columnDefault,
                                                      oldColumnDefaultValue: selectedData[actualRowIndex].columnDefault,
                                                      columnCollation: selectedData[actualRowIndex].collation?.toString() ?? "",
                                                      oldColumnCollation: selectedData[actualRowIndex].collation?.toString() ?? "",
                                                      columnAttributes: "",
                                                      oldColumnAttributes: "",
                                                      columnNull: selectedData[actualRowIndex].columnNull.toString().toLowerCase().contains('yes'),
                                                      oldColumnNull: selectedData[actualRowIndex].columnNull.toString().toLowerCase().contains('yes'),
                                                      columnIndex: selectedData[actualRowIndex].key.toString(),
                                                      oldColumnIndex: selectedData[actualRowIndex].key.toString(),
                                                      columnAI: selectedData[actualRowIndex].extra.toString().toLowerCase().contains('auto_increment'),
                                                      oldColumnAI: selectedData[actualRowIndex].extra.toString().toLowerCase().contains('auto_increment'),
                                                      columnComment: selectedData[actualRowIndex].comment.toString(),
                                                      oldColumnComment: selectedData[actualRowIndex].comment.toString(),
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
                                                    ));

                                                  }
                                                }
                                                BlocProvider.of<HomeBloc>(context).add(NewDashboardSelectEditListEvent(params: newList));
                                              },
                                              child: Row(
                                                children: [
                                                  RSVGIcon(
                                                    imageName: "edit_icon",
                                                    imagePath: "svg",
                                                    width: 14,
                                                    height: 14,
                                                    color: AppThemes.color9,
                                                  ),
                                                  SizedBox(width: 5),
                                                  RText(
                                                    text: "Change",
                                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: 14,
                                                      color: AppThemes.color9,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),

                                            SizedBox(width: 14),
                                            InkWell(
                                              splashColor: ColorConstants.transparent,
                                              focusColor: ColorConstants.transparent,
                                              hoverColor: ColorConstants.transparent,
                                              highlightColor: ColorConstants.transparent,
                                              onTap: () {
                                                final selectedRows = dataSource.rowChecked.entries
                                                    .where((entry) => entry.value)
                                                    .map((entry) => entry.key)
                                                    .toList();
                                                final selectedData = selectedRows.map((row) {
                                                  return row.getCells().first.value as Columns;
                                                }).toList();
                                                if (selectedData.isEmpty) {
                                                  showToastMessage(ctx!, false, "Please select atleast one column!");
                                                }else{
                                                  showDialog(
                                                    context: context,
                                                    builder: (BuildContext context) {
                                                      return BlocListener<HomeBloc, HomeState>(
                                                        listenWhen: (previous, current) =>
                                                        (previous.isStructureLoadingMap[Constants.tableId] ?? false) && !(current.isStructureLoadingMap[Constants.tableId] ?? false),
                                                        listener: (context, state) {Navigator.pop(context);},
                                                        child: StructureColumnDeletePopup(
                                                          onCancelTap: () {
                                                            Navigator.pop(context);
                                                          },
                                                          onDeleteTap: () {
                                                            List<String> columnNames = [];
                                                            for (int actualRowIndex=0; actualRowIndex<selectedData.length; actualRowIndex++) {
                                                              String? columnName = selectedData[actualRowIndex].name?.toString();
                                                              if (columnName != null && columnName.isNotEmpty) {
                                                                columnNames.add(columnName);
                                                              }
                                                            }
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
                                                      );
                                                    },
                                                  );
                                                }


                                              },
                                              child: Row(
                                                children: [
                                                  RSVGIcon(
                                                    imageName: "deletes",
                                                    imagePath: "svg",
                                                    width: 12,
                                                    height: 14,
                                                    color: AppThemes.color9,
                                                  ),
                                                  SizedBox(width: 5),
                                                  RText(
                                                    text: "Drop",
                                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: 14,
                                                      color: AppThemes.color9,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),

                                            SizedBox(width: 14),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  /*Container(
                                    width: MediaQuery.of(context).size.width-leftPanelWidth.value,
                                    height:0.5,
                                    decoration: BoxDecoration(
                                      color: AppThemes.color8,
                                    ),
                                  ),*/
                                  Container(
                                    width: MediaQuery.of(context).size.width-leftPanelWidth.value,
                                    decoration: BoxDecoration(
                                      color: AppThemes.color5,
                                    ),
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Padding(
                                        padding: const EdgeInsets.only(top:11.0,bottom:11,left: 12),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            /*Padding(
                                              padding: const EdgeInsets.only(top:4.0),
                                              child: InkWell(
                                              splashColor: ColorConstants.transparent,
                                              focusColor: ColorConstants.transparent,
                                              hoverColor: ColorConstants.transparent,
                                              highlightColor: ColorConstants.transparent,
                                                onTap: (){

                                                },
                                                child: RSVGIcon(
                                                    imageName: "print",
                                                    imagePath: "svg",
                                                    width: 14,
                                                    height: 14,
                                                    color: Theme.of(context).colorScheme.onPrimary
                                                ),
                                              ),
                                            ),
                                            SizedBox(width:10),
                                            Padding(
                                              padding: const EdgeInsets.only(top:2.0),
                                              child: InkWell(
                                              splashColor: ColorConstants.transparent,
                                              focusColor: ColorConstants.transparent,
                                              hoverColor: ColorConstants.transparent,
                                              highlightColor: ColorConstants.transparent,
                                                onTap: (){},
                                                child: RText(text: "Print",
                                                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 13,
                                                      color: Theme.of(context).colorScheme.onPrimary
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(width:14),*/
                                            InkWell(
                                              splashColor: ColorConstants.transparent,
                                              focusColor: ColorConstants.transparent,
                                              hoverColor: ColorConstants.transparent,
                                              highlightColor: ColorConstants.transparent,
                                              onTap: (){
                                                showDialog(
                                                  context: context,
                                                  builder: (BuildContext context) {
                                                    return StructureMoveColumnPopup();
                                                  },
                                                );
                                              },
                                              child: Row(
                                                children: [
                                                  RSVGIcon(
                                                      imageName: "move_column",
                                                      imagePath: "svg",
                                                      width: 15,
                                                      height: 12,
                                                      color: AppThemes.color9
                                                  ),
                                                  SizedBox(width:10),
                                                  RText(text: "Move Column",
                                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                        fontWeight: FontWeight.w400,
                                                        fontSize: 14,
                                                        color: AppThemes.color9
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(width:14),
                                            InkWell(
                                              splashColor: ColorConstants.transparent,
                                              focusColor: ColorConstants.transparent,
                                              hoverColor: ColorConstants.transparent,
                                              highlightColor: ColorConstants.transparent,
                                              onTap: (){},
                                              child: RText(text: "Add",
                                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 14,
                                                    color: AppThemes.color9
                                                ),
                                              ),
                                            ),
                                            SizedBox(width:10),
                                            Container(
                                              height: 25,
                                              width: 172,
                                              decoration: BoxDecoration(
                                                color: AppThemes.color1,
                                                //border: Border.all(color: AppThemes.color4),
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  ValueListenableBuilder(
                                                      valueListenable: _isEditColumnLength,
                                                      builder: (context, editValueName, child) {
                                                        return Expanded(
                                                          child: ValueListenableBuilder<int>(
                                                              valueListenable: _columnValue,
                                                              builder: (context,columnValue,child) {
                                                                columnLengthController.text=columnValue.toString();
                                                                return Visibility(
                                                                    visible: editValueName == columnValue,
                                                                    replacement: InkWell(
                                                                      onDoubleTap: () {
                                                                        _isEditColumnLength.value = columnValue;
                                                                      },
                                                                      child: HoverBuilder(
                                                                          builder: (isHovered) {
                                                                            return Container(
                                                                              decoration: BoxDecoration(
                                                                                color: AppThemes.canvasBg,
                                                                                border: isHovered? Border.all(color: AppThemes.blueHoverColor): Border.all(color: ColorConstants.transparent),
                                                                                borderRadius: BorderRadius.only(
                                                                                  topLeft: Radius.circular(4),
                                                                                  bottomLeft: Radius.circular(4),
                                                                                ),
                                                                              ),
                                                                              padding: const EdgeInsets.only(left: 8.0,right: 8.0),
                                                                              child:  RText(
                                                                                text: "$columnValue",
                                                                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                                  fontWeight: FontWeight.w400,
                                                                                  color: AppThemes.color9,
                                                                                ),
                                                                              ),
                                                                            );
                                                                          }
                                                                      ),
                                                                    ),
                                                                    child: SizedBox(
                                                                      height: 24,
                                                                      child: TextFormField(
                                                                        keyboardType: TextInputType.number,
                                                                        inputFormatters: [
                                                                          FilteringTextInputFormatter.allow(
                                                                            RegExp(r'^([1-9]|1[0-5])$'),
                                                                          ),
                                                                        ],
                                                                        onTapOutside: (event) async {
                                                                          final value = int.tryParse(columnLengthController.text);
                                                                          if (value != null && value >= 1 && value <= 15) {
                                                                            _isEditColumnLength.value = -1;
                                                                            _columnValue.value = value;
                                                                          } else {
                                                                            showToastMessage(context, false, "Value range will be 1 to 15");
                                                                            _isEditColumnLength.value = -1;
                                                                          }
                                                                        },
                                                                        onEditingComplete: () async {
                                                                          final value = int.tryParse(columnLengthController.text);
                                                                          if (value != null && value >= 1 && value <= 15) {
                                                                            _isEditColumnLength.value = -1;
                                                                            _columnValue.value = value;
                                                                          } else {
                                                                            showToastMessage(context, false, "Value range will be 1 to 15");
                                                                            _isEditColumnLength.value = -1;
                                                                          }
                                                                        },
                                                                        decoration: InputDecoration(
                                                                          contentPadding: EdgeInsets.only(left: 8),
                                                                          border: OutlineInputBorder(
                                                                            borderSide: BorderSide(color:AppThemes.color5),
                                                                            borderRadius: BorderRadius.only(topLeft: Radius.circular(4),bottomLeft: Radius.circular(4)),
                                                                          ),
                                                                          enabledBorder: OutlineInputBorder(
                                                                            borderSide: BorderSide(color:AppThemes.color4),
                                                                            borderRadius: BorderRadius.only(topLeft: Radius.circular(4),bottomLeft: Radius.circular(4)),
                                                                          ),
                                                                          focusedBorder: OutlineInputBorder(
                                                                            borderSide: BorderSide(color:AppThemes.appBlueColor),
                                                                            borderRadius:BorderRadius.only(topLeft: Radius.circular(4),bottomLeft: Radius.circular(4)),
                                                                          ),
                                                                        ),
                                                                        controller: columnLengthController,
                                                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                          fontWeight: FontWeight.w400,
                                                                          color: AppThemes.color9,
                                                                        ),
                                                                      ),
                                                                    )
                                                                );
                                                              }
                                                          ),
                                                        );
                                                      }
                                                  ),

                                                  /*Expanded(
                                                        child: Padding(
                                                          padding: const EdgeInsets.only(left: 8.0,right: 8.0),
                                                          child: ValueListenableBuilder<int>(
                                                              valueListenable: _columnValue,
                                                              builder: (context,columnValue,child) {
                                                                return Container(
                                                                  child:  RText(
                                                                    text: "$columnValue",
                                                                    style: TextStyleTypography.typoNormalStyle12.copyWith(
                                                                        fontWeight: FontWeight.w400,
                                                                        color: AppThemes.color9
                                                                    ),
                                                                  ),
                                                                );
                                                              }
                                                          ),
                                                        ),
                                                      ),*/
                                                  Container(
                                                    height: 25,
                                                    width: 18,
                                                    decoration: BoxDecoration(
                                                      color: AppThemes.color4,
                                                      borderRadius: const BorderRadius.only(
                                                        topRight: Radius.circular(4),
                                                        bottomRight: Radius.circular(4),
                                                      ),
                                                    ),
                                                    child: Column(
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                      children: [
                                                        InkWell(
                                                            splashColor: ColorConstants.transparent,
                                                            focusColor: ColorConstants.transparent,
                                                            hoverColor: ColorConstants.transparent,
                                                            highlightColor: ColorConstants.transparent,
                                                            onTap: _increment,
                                                            child: Icon(
                                                              Icons.keyboard_arrow_up ,
                                                              color: AppThemes.color9,
                                                              size: 11.0, // Custom arrow size
                                                            )
                                                        ),
                                                        InkWell(
                                                            splashColor: ColorConstants.transparent,
                                                            focusColor: ColorConstants.transparent,
                                                            hoverColor: ColorConstants.transparent,
                                                            highlightColor: ColorConstants.transparent,
                                                            onTap: _decrement,
                                                            child: Icon(
                                                              Icons.keyboard_arrow_down,
                                                              color: AppThemes.color9,
                                                              size: 11.0, // Custom arrow size
                                                            )
                                                        ),
                                                      ],
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            SizedBox(width:14),
                                            RText(text: "Column(s)",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 14,
                                                  color:AppThemes.color9
                                              ),
                                            ),
                                            SizedBox(width:10),
                                            RPopupMenuButton(
                                              tooltip: "",
                                              constraints: BoxConstraints.tightFor(width: 177),
                                              padding: EdgeInsets.zero,
                                              backgroundColor: AppThemes.canvasBg,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(4.0),
                                                side: BorderSide(
                                                  color: AppThemes.color4, width: 0.8,
                                                ),
                                              ),
                                              onTap: List.generate(columnInsertionList.length, (selectedIndex) {
                                                return () {
                                                  final item = columnInsertionList[selectedIndex];
                                                  selectedColumnInsertionList.value = item;
                                                  columnInsertionController.text = item;

                                                };
                                              }),
                                              children: List.generate(columnInsertionList.length, (idx) {
                                                final item = columnInsertionList[idx];
                                                return ValueListenableBuilder<String>(
                                                  valueListenable: selectedColumnInsertionList,
                                                  builder: (context, selectedColumnInsertionList, child) {
                                                    final isSelected = item == selectedColumnInsertionList;
                                                    return Container(
                                                      width: double.infinity,
                                                      color: isSelected ? AppThemes.color7 : ColorConstants.transparent,
                                                      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                                      child: ScrollConfiguration(
                                                        behavior: MyCustomScrollBehavior(),
                                                        child: SingleChildScrollView(
                                                          scrollDirection: Axis.horizontal,
                                                          child: Row(
                                                            children: [
                                                              Text(
                                                                columnInsertionList[idx],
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
                                                    );
                                                  }
                                                );
                                              }),
                                              child: HoverBuilder(
                                                builder: (isHovered) {
                                                  return IgnorePointer(
                                                    ignoring: true,
                                                    child: RInputText(
                                                      controller: columnInsertionController,
                                                      readOnly: true,
                                                      maxLines: 1,
                                                      labelText: '',
                                                      isEndContainerShow: true,
                                                      height: 25,
                                                      width: 172,
                                                      contentPadding: const EdgeInsets.only(left: 4.0, top: 4.0, right: 4, bottom: 4),
                                                      enabled: true,

                                                      textColor: AppThemes.color9,
                                                      bgColor: AppThemes.canvasBg,
                                                      isSetting: true,
                                                      textFieldDecorationFilled: true,
                                                      hintTextColor: AppThemes.color8,
                                                      borderColor: isHovered? AppThemes.blueHoverColor :  ColorConstants.transparent,
                                                      focusColor: isHovered? AppThemes.blueHoverColor : ColorConstants.transparent,
                                                      borderType: BorderType.Default,
                                                      fontSize: 12,
                                                      verticalGap: 14,
                                                      cornerRadius: 4,
                                                      hintTextString: "",
                                                      borderWidth: 0,
                                                      fontWeight: FontWeight.w400,
                                                      inputType: InputType.Text,
                                                      isDropDownShow: true,
                                                      inputTextSuffixShow: false,
                                                      suffixBoxContraints: const BoxConstraints(minWidth: 18, minHeight: 25),
                                                      suffixIcon: Padding(
                                                        padding: EdgeInsets.only(left: 0.0, right: 0.0),
                                                        child: InkWell(
                                                          splashColor: ColorConstants.transparent,
                                                          focusColor: ColorConstants.transparent,
                                                          hoverColor: ColorConstants.transparent,
                                                          highlightColor: ColorConstants.transparent,
                                                          onTap: () {
                                                            // Taps are ignored by IgnorePointer
                                                          },
                                                          child: Container(
                                                            decoration: BoxDecoration(
                                                              color: AppThemes.color4,
                                                              borderRadius: const BorderRadius.only(
                                                                topRight: Radius.circular(4),
                                                                bottomRight: Radius.circular(4),
                                                              ),
                                                            ),
                                                            child: RSVGIcon(
                                                              imageName: "arrow_down",
                                                              imagePath: "svg",
                                                              height: 10.0,
                                                              width: 10.0,
                                                              color: AppThemes.color9,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      onChange: (val) {},
                                                      onTab: () {},
                                                    ),
                                                  );
                                                }
                                              ),
                                            ),


                                            SizedBox(width:14),
                                            HoverBuilder(
                                              builder: (isHovered) {
                                                return RContainerButton(
                                                  innerPadding: EdgeInsets.only(left: 10,right: 10),
                                                  text: "Go",
                                                  height: 25, // Adjust as needed
                                                  bgColor:  isHovered? AppThemes.blueHoverColor : AppThemes.appBlueColor,
                                                  borderRadius: 4.0,
                                                  isIconSvg: false,
                                                  svgIconLeft: Padding(
                                                    padding: const EdgeInsets.only(left:5.0),
                                                    child: RSVGIcon(
                                                      imageName: "contact_plus",
                                                      imagePath: "svg",
                                                      color: AppThemes.notificationCountColor,
                                                      height: 15,
                                                      width: 15,
                                                    ),
                                                  ),
                                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                      fontWeight: FontWeight.w400,
                                                      color: AppThemes.notificationCountColor
                                                  ),
                                                  onPressed: () {
                                                    int numberOfColumn = _columnValue.value;
                                                    int counter = 0;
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
                                                    BlocProvider.of<HomeBloc>(context).add(NewDashboardSelectEditListEvent(params: newList));
                                                    columnModificationType="addStructureColumn";

                                                    widget.onGoTap!(_columnValue.value.toString(), columnInsertionController.text,"addStructureColumn");
                                                  },
                                                );
                                              }
                                            ),
                                            SizedBox(width:14),

                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )

                          ],
                        );
                      }
                      else {
                        return SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: SizedBox(
                            width: MediaQuery.sizeOf(context).width-leftPanelWidth.value,
                            child: Padding(
                              padding: const EdgeInsets.only(top: 100.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  RSVGIcon(
                                      imageName: "no_data_found",
                                      imagePath: "svg",
                                      width: 245,
                                      height: 150,
                                      color: AppThemes.color8
                                  ),
                                  const SizedBox(height: 20),
                                  RText(
                                    text: "No Data Found",
                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                        color: AppThemes.color8
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }
                    }
                );
              } else {
                return SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: SizedBox(
                    width: MediaQuery.sizeOf(context).width-leftPanelWidth.value,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 100.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          RSVGIcon(
                              imageName: "no_data_found",
                              imagePath: "svg",
                              width: 245,
                              height: 150,
                              color: AppThemes.color8
                          ),
                          const SizedBox(height: 20),
                          RText(
                            text: "No Data Found",
                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: AppThemes.color8
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }
            } else {
              return SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SizedBox(
                  width: MediaQuery.sizeOf(context).width-leftPanelWidth.value,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 100.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        RSVGIcon(
                            imageName: "no_data_found",
                            imagePath: "svg",
                            width: 245,
                            height: 150,
                            color: AppThemes.color8
                        ),
                        const SizedBox(height: 20),
                        RText(
                          text: "No Data Found",
                          style: TextStyleTypography.typoNormalStyle14.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: AppThemes.color8
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }
          }
      ),
    );
  }
  String extractBaseType(String rawType) {
    final match = RegExp(r'^([a-zA-Z]+)').firstMatch(rawType);
    return match != null ? match.group(1)! : rawType;
  }

 /* void exportAndPrint(DynamicInsertDataSource dataSource, List<GridColumn> columns) async {
    final PdfDocument document = PdfDocument();
    final PdfGrid pdfGrid = PdfGrid();

    pdfGrid.columns.add(count: columns.length);
    pdfGrid.headers.add(1);

    final headerRow = pdfGrid.headers[0];
    for (int i = 0; i < columns.length; i++) {
      headerRow.cells[i].value = columns[i].columnName;
    }

    for (final dataGridRow in dataSource.rows) {
      final pdfRow = pdfGrid.rows.add();
      for (int i = 0; i < dataGridRow.getCells().length; i++) {
        pdfRow.cells[i].value = dataGridRow.getCells()[i].value?.toString() ?? '';
      }
    }

    pdfGrid.draw(
      page: document.pages.add(),
      bounds: const Rect.fromLTWH(0, 0, 500, 500),
    );

    final bytes = document.save();
    document.dispose();


  }*/


}

class StickyTableDelegate extends SliverPersistentHeaderDelegate {
  final double height;
  final Widget child;

  StickyTableDelegate({required this.height, required this.child});

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox(height: height, child: child);
  }

  @override
  double get maxExtent => height;

  @override
  double get minExtent => height;

  @override
  bool shouldRebuild(covariant StickyTableDelegate oldDelegate) {
    return height != oldDelegate.height || child != oldDelegate.child;
  }
}
