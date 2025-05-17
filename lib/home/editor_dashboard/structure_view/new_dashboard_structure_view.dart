import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/common_all/common_function.dart';
import 'package:quick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/bloc/home_state.dart';
import 'package:quick_diagram/home/editor_dashboard/browser_view/dynamic_browser_data_source.dart';
import 'package:quick_diagram/home/editor_dashboard/structure_view/dynamic_structure_data_source.dart';
import 'package:quick_diagram/home/editor_dashboard/new_dashboard_left_panel.dart';
import 'package:quick_diagram/home/editor_dashboard/structure_view/new_dashboard_structure_view_shimmer.dart';
import 'package:quick_diagram/home/editor_dashboard/structure_view/structure_column_delete_popup.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/helper/enums.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/runtime/column.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';
import 'package:quick_diagram/home/hive_db_provider.dart';
import 'package:quick_diagram/home/model/column_model_class.dart';
import 'package:quick_diagram/home/model/new_column_model.dart';
import 'package:quick_diagram/home/model/new_dashboard_insert_model.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/network_connectivity/connectivity_bloc.dart';
import 'package:quick_diagram/network_connectivity/connectivity_state.dart';
import 'package:quick_diagram/r_widget/r_checkBox.dart';
import 'package:quick_diagram/r_widget/r_container_button.dart';
import 'package:quick_diagram/r_widget/r_input_text.dart';
import 'package:quick_diagram/r_widget/r_popupmenubutton.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';



class NewDashboardStructureView extends StatefulWidget implements PreferredSizeWidget {
  final void Function(int)? onGoTap;
  final void Function(String)? onEditTap;

  const NewDashboardStructureView({super.key, this.onGoTap, this.onEditTap,});

  @override
  State<NewDashboardStructureView> createState() => _NewDashboardStructureViewState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewDashboardStructureViewState extends State<NewDashboardStructureView> {
  final ValueNotifier<int> _columnValue = ValueNotifier<int>(1);
  List<String> typeMenuArray = [
    "1","2"
  ];
  late HomeBloc homeBloc;


  @override
  void initState() {
    super.initState();
    homeBloc= BlocProvider.of<HomeBloc>(context,listen: false);
  }

  void _increment() {
    _columnValue.value++;
  }

  void _decrement() {
    if (_columnValue.value > 1) _columnValue.value--;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
          ),
          height: double.infinity,
          width: double.infinity,
          child:  BlocConsumer<ConnectivityBloc, ConnectivityState>(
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
                  return BlocBuilder<HomeBloc, HomeState>(
                      buildWhen: (previous, current) => previous.structureListMap != current.structureListMap ||
                          previous.isStructureLoadingMap != current.isStructureLoadingMap,

                      builder: (context, state) {
                        if (state.isStructureLoadingMap[Constants.tableId] == true) {
                          return NewDashboardStructureViewShimmer();
                        }
                        else if (state.structureListMap!=null && state.structureListMap.isNotEmpty && state.structureListMap[Constants.tableId]!=null) {
                          print("newDashboardInsertList");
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
                            dataSource = DynamicStructureDataSource(data,context,checkAll,
                                unCheckedRow: (anyUnchecked) {
                                  isUncheckedRow.value = anyUnchecked;
                                },
                                onEditTap:(value){
                                  widget.onEditTap!(value);
                                },
                            );


                            final columnNames = data.isNotEmpty
                                ? data.first.toJson().keys.where((key) => key != 'id' && key != 'privileges')
                                : <String>[];

                            //final columnNames = state.structureListMap[tableId]!.first.toJson().keys;
                            print("columnNames::${columnNames}");
                            columns =[
                              GridColumn(
                                columnWidthMode: ColumnWidthMode.fitByColumnName,
                                columnName: 'Checkbox',
                                label: Container(
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).scaffoldBackgroundColor,
                                    border: Border(
                                      right: BorderSide(color: Theme.of(context).secondaryHeaderColor, width: .2), // Vertical divider color

                                    ),
                                  ),
                                  alignment: Alignment.centerLeft,
                                  child: Padding(
                                    padding: const EdgeInsets.only(left:25.0, right:8),
                                    child: SizedBox(width: 14),
                                  ),
                                ),
                              ),
                              GridColumn(
                                columnWidthMode: ColumnWidthMode.fitByColumnName,
                                columnName: 'Hash',
                                label: Container(
                                  width: 50,
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).scaffoldBackgroundColor,
                                    border: Border(
                                      right: BorderSide(color: Theme.of(context).secondaryHeaderColor, width: .2), // Vertical divider color

                                    ),
                                  ),
                                  alignment: Alignment.centerLeft,
                                  child: Padding(
                                    padding: const EdgeInsets.only(left:8.0, right:8),
                                    child: RText(
                                      text: "#",
                                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13,
                                        color: Theme.of(context).colorScheme.onPrimary,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              ...columnNames
                                  .where((name) => name != 'id' && name != 'privileges')
                                  .map((name) => GridColumn(
                                columnName: name,
                                label: Container(
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).scaffoldBackgroundColor,
                                    border: Border(
                                      right: BorderSide(
                                        color: Theme.of(context).secondaryHeaderColor,
                                        width: .2,
                                      ),
                                    ),
                                  ),
                                  alignment: Alignment.centerLeft,
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                                    child: RText(
                                      text: name.capitalizeFirstCharOnly(),
                                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w400,
                                        color: Theme.of(context).secondaryHeaderColor,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                              )),

                              GridColumn(
                                columnWidthMode: ColumnWidthMode.fitByColumnName,
                                columnName: 'Action',
                                label: Container(
                                  width: 150,
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).scaffoldBackgroundColor,
                                    border: Border(
                                      right: BorderSide(color: Theme.of(context).secondaryHeaderColor, width: .2), // Vertical divider color

                                    ),
                                  ),
                                  alignment: Alignment.centerLeft,
                                  child: Padding(
                                    padding: const EdgeInsets.only(left:8.0, right:8),
                                    child: RText(
                                      text: "Action".capitalizeFirstCharOnly(),
                                      style: TextStyleTypography.typoNormalStyle14.copyWith(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13,
                                        color: Theme.of(context).colorScheme.onPrimary,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ];
                          }
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Stack(
                                  children: [
                                    Container(
                                      width: MediaQuery.sizeOf(context).width,
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Padding(
                                              padding: const EdgeInsets.only(left: 25.0,top: 15,bottom: 15),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  RText(
                                                    text: "Table structure",
                                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 13,
                                                        color: Theme.of(context).colorScheme.onPrimary
                                                    ),
                                                  ),
                                                  SizedBox(width: 40,),
                                                  RText(
                                                    text: "Relation view",
                                                    style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 13,
                                                        color: Theme.of(context).colorScheme.onPrimary
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              width: MediaQuery.sizeOf(context).width,
                                              padding: const EdgeInsets.only(bottom: 50.0),
                                              child: SingleChildScrollView(
                                                scrollDirection: Axis.vertical,
                                                child: state.structureListMap[Constants.tableId] != null && state.structureListMap[Constants.tableId]!.isNotEmpty
                                                    ? ConstrainedBox(
                                                        constraints: BoxConstraints(
                                                          maxHeight: MediaQuery.of(context).size.height*0.62,
                                                        ),
                                                      child: Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Expanded( // <--- Here is the new Expanded widget
                                                            child: RepaintBoundary(
                                                              child: Container(
                                                                width: MediaQuery.sizeOf(context).width,
                                                                decoration: BoxDecoration(
                                                                  color: Theme.of(context).scaffoldBackgroundColor,
                                                                ),
                                                                child: Padding(
                                                                  padding: const EdgeInsets.only(right:6.0),
                                                                  child: SfDataGrid(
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
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          ScrollConfiguration(
                                                            behavior: MyCustomScrollBehavior(),
                                                            child: SingleChildScrollView(
                                                              scrollDirection: Axis.horizontal,
                                                              child: Padding(
                                                                padding: const EdgeInsets.only(top: 20.0, left: 25),
                                                                child: Row(
                                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                                                                    selectionColor: Theme.of(context).secondaryHeaderColor,
                                                                                    unSelectionBorderColor: Theme.of(context).secondaryHeaderColor,
                                                                                    selectionTickColor: Theme.of(context).colorScheme.onPrimary,
                                                                                    label: "Check all",
                                                                                    labelStyle: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                                      fontWeight: FontWeight.w500,
                                                                                      fontSize: 13,
                                                                                      color: Theme.of(context).colorScheme.onPrimary,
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
                                                                        color: Theme.of(context).secondaryHeaderColor,
                                                                      ),
                                                                    ),
                                                                    SizedBox(width: 14.0),
                                                                    InkWell(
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
                                                                          List<ColumnModelClass> newList = [];
                                                                          final homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
                                                                          final homeState = homeBloc.state;
                                                                          final data = List<Columns>.from(homeState.structureListMap[Constants.tableId] ?? []);

                                                                          for (int actualRowIndex=0; actualRowIndex<selectedData.length; actualRowIndex++) {
                                                                            String? rawDefault = data[actualRowIndex].columnDefault?.toString();
                                                                          }
                                                                        }
                                                                      },
                                                                      child: Row(
                                                                        children: [
                                                                          RSVGIcon(
                                                                            imageName: "browser",
                                                                            imagePath: "svg",
                                                                            width: 14,
                                                                            height: 14,
                                                                            color: Theme.of(context).colorScheme.onPrimary,
                                                                          ),
                                                                          SizedBox(width: 5),
                                                                          RText(
                                                                            text: "Browse",
                                                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                              fontWeight: FontWeight.w500,
                                                                              fontSize: 13,
                                                                              color: Theme.of(context).colorScheme.onPrimary,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),

                                                                    SizedBox(width: 14),
                                                                    InkWell(
                                                                      onTap: (){
                                                                        List<ColumnModelClass> newList = [];
                                                                        final homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
                                                                        final homeState = homeBloc.state;
                                                                        final data = List<Columns>.from(homeState.structureListMap[Constants.tableId] ?? []);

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
                                                                          for (int actualRowIndex=0; actualRowIndex<selectedData.length; actualRowIndex++) {
                                                                            String? rawDefault = data[actualRowIndex].columnDefault?.toString();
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
                                                                            String rawType = data[actualRowIndex].type.toString().trim();
                                                                            String extractedValue="";
                                                                            final regex = RegExp(r'\(([^)]+)\)$'); // Matches content inside the last parentheses if at the end
                                                                            final match = regex.firstMatch(rawType);
                                                                            if (match != null) {
                                                                              extractedValue = match.group(1)??""; // e.g., "100" or "10,2"
                                                                            }

                                                                            newList.add(ColumnModelClass(
                                                                                columnName: data[actualRowIndex].name.toString(),
                                                                                columnId: data[actualRowIndex].id.toString(),
                                                                                columnType: data[actualRowIndex].type.toString(),
                                                                                columnLength: extractedValue,
                                                                                columnDefault: columnDefaultDisplay,
                                                                                columnDefaultValue: data[actualRowIndex].columnDefault,
                                                                                columnCollation: data[actualRowIndex].collation?.toString() ?? "",
                                                                                columnAttributes: "",
                                                                                columnNull: data[actualRowIndex].columnNull.toString().toLowerCase().contains('yes'),
                                                                                columnIndex: data[actualRowIndex].key.toString(),
                                                                                columnAI: data[actualRowIndex].extra.toString().toLowerCase().contains('auto_increment'),
                                                                                columnComment: data[actualRowIndex].comment.toString(),
                                                                                columnVirtuality: "",
                                                                                columnVirtualityValue: "",
                                                                                columnMoveType: "",
                                                                                columnMediaType: "",
                                                                                columnDisplayTransformation: "",
                                                                                columnDisplayTransformationOption: "",
                                                                                columnInputTransformation: "",
                                                                                columnInputTransformationOption: ""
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
                                                                            color: Theme.of(context).colorScheme.onPrimary,
                                                                          ),
                                                                          SizedBox(width: 5),
                                                                          RText(
                                                                            text: "Change",
                                                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                              fontWeight: FontWeight.w500,
                                                                              fontSize: 13,
                                                                              color: Theme.of(context).colorScheme.onPrimary,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),

                                                                    SizedBox(width: 14),
                                                                    InkWell(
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
                                                                                    List<ColumnModelClass> newList = [];
                                                                                    final homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
                                                                                    final homeState = homeBloc.state;
                                                                                    final data = List<Columns>.from(homeState.structureListMap[Constants.tableId] ?? []);

                                                                                    for (int actualRowIndex=0; actualRowIndex<selectedData.length; actualRowIndex++) {
                                                                                      String? rawDefault = data[actualRowIndex].columnDefault?.toString();
                                                                                    }
                                                                                  },
                                                                                  title: "Delete Column?",
                                                                                  message: "Are you sure you want to delete this column?",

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
                                                                            color: Theme.of(context).colorScheme.onPrimary,
                                                                          ),
                                                                          SizedBox(width: 5),
                                                                          RText(
                                                                            text: "Drop",
                                                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                              fontWeight: FontWeight.w500,
                                                                              fontSize: 13,
                                                                              color: Theme.of(context).colorScheme.onPrimary,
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
                                                        ],
                                                      ),
                                                    )
                                                    : SizedBox(
                                                  width: MediaQuery.sizeOf(context).width - leftPanelWidth.value,
                                                  child: Padding(
                                                    padding: const EdgeInsets.only(top: 100.0),
                                                    child: Align(
                                                      alignment: Alignment.center,
                                                      child: Column(
                                                        mainAxisSize: MainAxisSize.min,
                                                        crossAxisAlignment: CrossAxisAlignment.center,
                                                        children: [
                                                          RSVGIcon(
                                                            imageName: "no_data_found",
                                                            imagePath: "svg",
                                                            width: 245,
                                                            height: 150,
                                                            color: Theme.of(context).colorScheme.onPrimary,
                                                          ),
                                                          const SizedBox(height: 20),
                                                          RText(
                                                            text: "No Data Found",
                                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                              fontWeight: FontWeight.w400,
                                                              fontSize: 14,
                                                              color: AppThemes.commonExpansionTileTextColor,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          )

                                        ],
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 0.0,
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Container(
                                            decoration: BoxDecoration(
                                              color: Theme.of(context).scaffoldBackgroundColor,
                                            ),
                                            child: Column(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    width: MediaQuery.sizeOf(context).width,
                                                    child: SingleChildScrollView(
                                                      scrollDirection: Axis.horizontal,
                                                      child: Padding(
                                                        padding: const EdgeInsets.only(top:5.0,bottom:5,left: 25),
                                                        child: Row(
                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            Padding(
                                                              padding: const EdgeInsets.only(top:4.0),
                                                              child: InkWell(
                                                                onTap: (){},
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
                                                            SizedBox(width:14),
                                                            Padding(
                                                              padding: const EdgeInsets.only(top:5.0),
                                                              child: InkWell(
                                                                onTap: (){},
                                                                child: RSVGIcon(
                                                                    imageName: "move_column",
                                                                    imagePath: "svg",
                                                                    width: 12,
                                                                    height: 12,
                                                                    color: Theme.of(context).colorScheme.onPrimary
                                                                ),
                                                              ),
                                                            ),
                                                            SizedBox(width:10),
                                                            Padding(
                                                              padding: const EdgeInsets.only(top:2.0),
                                                              child: InkWell(
                                                                onTap: (){},
                                                                child: RText(text: "Move Column",
                                                                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: 13,
                                                                      color: Theme.of(context).colorScheme.onPrimary
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            SizedBox(width:14),
                                                            Padding(
                                                              padding: const EdgeInsets.only(top:2.0),
                                                              child: InkWell(
                                                                onTap: (){},
                                                                child: RText(text: "Add",
                                                                  style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: 13,
                                                                      color: Theme.of(context).colorScheme.onPrimary
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            SizedBox(width:10),
                                                            Container(
                                                              height: 25,
                                                              width: 172,
                                                              decoration: BoxDecoration(
                                                                color: ColorConstants.transparent,
                                                                border: Border.all(color: Theme.of(context).dividerColor),
                                                                borderRadius: BorderRadius.circular(4),
                                                              ),
                                                              child: Row(
                                                                mainAxisAlignment: MainAxisAlignment.start,
                                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                                children: [
                                                                  Expanded(
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.only(left: 8.0,right: 8.0),
                                                                      child: ValueListenableBuilder<int>(
                                                                          valueListenable: _columnValue,
                                                                          builder: (context,columnValue,child) {
                                                                            return Container(
                                                                              child:  RText(
                                                                                text: "$columnValue",
                                                                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                                    fontWeight: FontWeight.w400,
                                                                                    color: Theme.of(context).colorScheme.onPrimary
                                                                                ),
                                                                              ),
                                                                            );
                                                                          }
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    height: 25,
                                                                    width: 18,
                                                                    decoration: BoxDecoration(
                                                                      color: Theme.of(context).dividerColor,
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
                                                                            onTap: _increment,
                                                                            child: Icon(
                                                                              Icons.keyboard_arrow_up ,
                                                                              color: Theme.of(context).colorScheme.onPrimary,
                                                                              size: 11.0, // Custom arrow size
                                                                            )
                                                                        ),
                                                                        InkWell(
                                                                            onTap: _decrement,
                                                                            child: Icon(
                                                                              Icons.keyboard_arrow_down,
                                                                              color: Theme.of(context).colorScheme.onPrimary,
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
                                                            Padding(
                                                              padding: const EdgeInsets.only(top:2.0),
                                                              child: RText(text: "Column(s)",
                                                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                                    fontWeight: FontWeight.w500,
                                                                    fontSize: 13,
                                                                    color: Theme.of(context).colorScheme.onPrimary
                                                                ),
                                                              ),
                                                            ),
                                                            SizedBox(width:10),
                                                            RPopupMenuButton(
                                                              tooltip: "",
                                                              constraints: BoxConstraints.tightFor(width: 177),
                                                              //offset: Offset(0.0, 45),
                                                              padding: EdgeInsets.zero,
                                                              backgroundColor: AppThemes.getCardColor(),
                                                              shape: RoundedRectangleBorder(
                                                                borderRadius: BorderRadius.circular(4.0),
                                                              ),
                                                              onTap: List.generate(typeMenuArray.length, (selectedIndex) {
                                                                return () {
                                                                  // Handle selection
                                                                  print("Selected: ${typeMenuArray[selectedIndex]}");

                                                                  // Example: Update controller or Bloc/callback
                                                                  // selectedColumnTypeNotifier.value = typeMenuArray[selectedIndex];
                                                                };
                                                              }),
                                                              children: List.generate(typeMenuArray.length, (index) {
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
                                                                            // Optional: Add tick icon logic here
                                                                            // child: selected == typeMenuArray[index]
                                                                            //   ? RSVGIcon(...)
                                                                            //   : SizedBox(),
                                                                          ),
                                                                          SizedBox(width: 8.0),
                                                                          Text(
                                                                            typeMenuArray[index],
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
                                                                child: RInputText(
                                                                  readOnly: true,
                                                                  maxLines: 100,
                                                                  labelText: '',
                                                                  isEndContainerShow: true,
                                                                  height: 25,
                                                                  width: 172,
                                                                  contentPadding: const EdgeInsets.only(left: 4.0, top: 4.0, right: 4, bottom: 4),
                                                                  enabled: true,
                                                                  textColor: Theme.of(context).colorScheme.onPrimary,
                                                                  cursorColor: Theme.of(context).colorScheme.onPrimary,
                                                                  bgColor: ColorConstants.transparent,
                                                                  hintTextColor: Theme.of(context).hintColor,
                                                                  borderColor: Theme.of(context).dividerColor,
                                                                  focusColor: Theme.of(context).colorScheme.onPrimary,
                                                                  fontSize: 13,
                                                                  verticalGap: 14,
                                                                  cornerRadius: 4,
                                                                  hintTextString: "",
                                                                  borderWidth: 0,
                                                                  fontWeight: FontWeight.w500,
                                                                  inputType: InputType.Text,
                                                                  isDropDownShow: true,
                                                                  inputTextSuffixShow: false,
                                                                  suffixBoxContraints: const BoxConstraints(minWidth: 18, minHeight: 25),
                                                                  suffixIcon: Padding(
                                                                    padding: EdgeInsets.only(left: 0.0, right: 0.0),
                                                                    child: InkWell(
                                                                      onTap: () {
                                                                        // Taps are ignored by IgnorePointer
                                                                      },
                                                                      child: Container(
                                                                        decoration: BoxDecoration(
                                                                          color: Theme.of(context).dividerColor,
                                                                        ),
                                                                        child: RSVGIcon(
                                                                          imageName: "arrow_down",
                                                                          imagePath: "svg",
                                                                          height: 10.0,
                                                                          width: 10.0,
                                                                          color: Theme.of(context).colorScheme.onPrimary,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  onChange: (val) {},
                                                                  onTab: () {},
                                                                ),
                                                              ),
                                                            ),

                                                            SizedBox(width:14),
                                                            RContainerButton(
                                                              innerPadding: EdgeInsets.only(left: 10,right: 10),
                                                              text: "Go",
                                                              height: 25, // Adjust as needed
                                                              bgColor:  AppThemes.commonTableButtonColor,
                                                              borderRadius: 4.0,
                                                              isIconSvg: false,
                                                              svgIconLeft: Padding(
                                                                padding: const EdgeInsets.only(left:5.0),
                                                                child: RSVGIcon(
                                                                  imageName: "contact_plus",
                                                                  imagePath: "svg",
                                                                  color:Theme.of(context).colorScheme.onPrimary,
                                                                  height: 15,
                                                                  width: 15,
                                                                ),
                                                              ),
                                                              textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                                  fontWeight: FontWeight.w400,
                                                                  color: ColorConstants.white
                                                              ),
                                                              onPressed: () {
                                                                widget.onGoTap!(1);
                                                              },
                                                            ),
                                                            SizedBox(width:14),

                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  )
                                                ]
                                            )
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          );
                        }
                        else {
                          return Container();
                        }

                      }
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




}


