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
import 'package:quick_diagram/home/editor_dashboard/insert_view/dynamic_insert_data_source.dart';
import 'package:quick_diagram/home/editor_dashboard/insert_view/new_dashboard_insert_view_shimmer.dart';
import 'package:quick_diagram/home/editor_dashboard/new_dashboard_left_panel.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/helper/callbackargs.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/helper/enums.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';
import 'package:quick_diagram/home/model/new_column_model.dart';
import 'package:quick_diagram/home/model/new_dashboard_insert_model.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/network_connectivity/connectivity_bloc.dart';
import 'package:quick_diagram/network_connectivity/connectivity_state.dart';
import 'package:quick_diagram/r_widget/r_container_button.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';


import '../syncfusion_flutter_data_table/datagrid_widget/runtime/column.dart';
RowHeightDetails? rowHeightDetailed;
class NewDashboardInsertView extends StatefulWidget implements PreferredSizeWidget {
  final void Function(int)? onGoTap;

  const NewDashboardInsertView({super.key, this.onGoTap});

  @override
  State<NewDashboardInsertView> createState() => _NewDashboardInsertViewState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewDashboardInsertViewState extends State<NewDashboardInsertView> with AutomaticKeepAliveClientMixin {
  late HomeBloc homeBloc;
  final Map<int, Map<int, TextEditingController>> controllersPerTable = {};
  ScrollController _scrollController=ScrollController();
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
  }
  @override
  void dispose() {
    controllersPerTable.forEach((tableIndex, controllers) {
      controllers.forEach((key, controller) => controller.dispose());
    });
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      body: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        height: double.infinity,
        width: double.infinity,
        child: BlocConsumer<ConnectivityBloc, ConnectivityState>(
          listener: (context, state) {
            if (state is ConnectivityLoadSuccess && !state.isConnected) {
              showToastMessage(context, false, "No Network Connection");
            }
          },
          builder: (context, state) {
            if (state is ConnectivityLoadSuccess && state.isConnected) {
              return BlocBuilder<HomeBloc, HomeState>(
                buildWhen: (prev, curr) =>
                prev.isInsertDataLoading != curr.isInsertDataLoading ||
                    prev.newDashboardInsertModelList != curr.newDashboardInsertModelList,
                builder: (context, state) {
                  if (state.isInsertDataLoading == true) {
                    return const NewDashboardInsertViewShimmer();
                  }

                  final allData = state.newDashboardInsertModelList ?? [];

                  print("allData.length: ${allData.length}");

                  if (allData.isEmpty) {
                    return _NoDataFoundView();
                  }

                  return ListView.builder(
                    controller: _scrollController,
                    itemCount: allData.length+1,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 8.0,right:10),
                    itemBuilder: (context, index) {
                      if(index == allData.length) {
                        if(allData.length == 1) {
                          return Container();
                        }
                        return Padding(
                          padding: const EdgeInsets.only(right: 8.0,top: 5.0),
                          child: Align(
                            alignment: Alignment.topRight,
                            child: RContainerButton(
                              innerPadding: const EdgeInsets.symmetric(horizontal: 10),
                              text: "Go All",
                              height: 30,
                              width: 115,
                              bgColor: AppThemes.commonTableButtonColor,
                              borderRadius: 4.0,
                              isIconSvg: false,
                              svgIconLeft: const Padding(
                                padding: EdgeInsets.only(left: 5.0),
                                child: RSVGIcon(
                                  imageName: "contact_plus",
                                  imagePath: "svg",
                                  height: 15,
                                  width: 15,
                                ),
                              ),
                              textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                fontWeight: FontWeight.w400,
                                color: ColorConstants.white,
                              ),
                              onPressed: () {
                                final homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
                                final homeState = homeBloc.state;

                                final newDashboardInsertModelLists = List<List<NewDashboardInsertDataModel>>.from(
                                  homeState.newDashboardInsertModelList ?? [],
                                );

                                final tableId = Constants.tableId;
                                final dbName = Constants.dbName;
                                final tableName = Constants.tableName;

                                final allProcessedRecords = <Map<String, dynamic>>[];

                                controllersPerTable.forEach((tableIndex, controllerMap) {
                                  final tableData = newDashboardInsertModelLists.length > tableIndex
                                      ? newDashboardInsertModelLists[tableIndex]
                                      : [];

                                  if (tableData.isEmpty) return;

                                  final primaryKeyList = List<PrimaryKeys>.from(
                                    homeState.primaryKeyListMap[tableId] ?? [],
                                  );

                                  final primaryKeyColumn = primaryKeyList.isNotEmpty ? primaryKeyList[0].columnName : "";

                                  final tableRecords = tableData.map((e) => e.toJson()).toList();

                                  final processedTableRecord = <String, dynamic>{
                                    for (var i = 0; i < tableRecords.length; i++)
                                      tableRecords[i]['column']: browserOperationType == "copy" || browserOperationType == "insert"
                                          ? (tableRecords[i]['column'] == primaryKeyColumn ? 0 : controllerMap[i]?.text ?? '')
                                          : controllerMap[i]?.text ?? '',
                                  };

                                  allProcessedRecords.add(processedTableRecord);
                                });

                                print("ALL processedTableRecords: $allProcessedRecords");
                                final primaryKeyList = List<PrimaryKeys>.from(
                                  homeState.primaryKeyListMap[tableId] ?? [],
                                );

                                final primaryKeyColumn = primaryKeyList.isNotEmpty ? primaryKeyList[0].columnName : "";
                                homeBloc.add(BrowserEditEvent(params: {
                                  "inputData": {
                                    "db_name": dbName,
                                    "table_name": tableName,
                                    "table_id": tableId,
                                    "action_type": browserOperationType,
                                    "primary_key_column": primaryKeyColumn.toString(), // you can pass null or single pk if applicable
                                    "table_records": allProcessedRecords
                                  }
                                }));

                                if (widget.onGoTap != null) widget.onGoTap!(0);
                                browserOperationType = "";
                              },

                            ),
                          ),
                        );
                      }
                      controllersPerTable.putIfAbsent(index, () => {});
                      return Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.onSurface,
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 15.0),
                          child: _InsertDataGridItem(
                            data: allData[index],
                            index: index,
                            onGoTap: widget.onGoTap,
                            height: MediaQuery.sizeOf(context).height-300,
                            controllers: controllersPerTable[index]!,
                          ),
                        ),
                      );

                    },
                  );
                },
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}

class _InsertDataGridItem extends StatelessWidget {
  final List<NewDashboardInsertDataModel> data;
  final int index;
  final void Function(int)? onGoTap;
  final double height;
  final Map<int, TextEditingController> controllers;

  const _InsertDataGridItem({
    Key? key,
    required this.data,
    required this.index,
    this.onGoTap, required this.height, required this.controllers,
  }) : super(key: key);

  List<GridColumn> _buildColumns(List<String> columnNames, BuildContext context) {
    return columnNames
        .map((name) => GridColumn(
      columnName: name,
      columnWidthMode: name == "null" ? ColumnWidthMode.fitByColumnName : ColumnWidthMode.fill,
      label: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: RText(
          text: name.capitalizeFirstCharOnly(),
          style: TextStyleTypography.typoNormalStyle14.copyWith(
            fontWeight: FontWeight.w400,
            color: Theme.of(context).secondaryHeaderColor,
          ),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    ))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return const SizedBox();

    final columnNames = data.first.toJson().keys.toList();
    final dataSource = DynamicInsertDataSource(data, context, index, controllers,);
    final columns = _buildColumns(columnNames, context);
    print("dataSource.data.length: ${data.length}");
    return Column(
      children: [
        SizedBox(
          height: height,
          child: SfDataGrid(
            showVerticalScrollbar: true,
            showHorizontalScrollbar: true,
            source: dataSource,
            columns: columns,
            gridLinesVisibility: GridLinesVisibility.none,
            headerGridLinesVisibility: GridLinesVisibility.none,
            columnWidthMode: ColumnWidthMode.fill,
            headerRowHeight: 35,
            onQueryRowHeight: (details) {
              return dataSource.getRowHeight(details.rowIndex);
            },
          ),
        ),
        const SizedBox(height: 5),
        Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: Align(
            alignment: Alignment.topRight,
            child: RContainerButton(
              innerPadding: const EdgeInsets.symmetric(horizontal: 10),
              text: "Go",
              height: 30,
              width: 57,
              bgColor: AppThemes.commonTableButtonColor,
              borderRadius: 4.0,
              isIconSvg: false,
              svgIconLeft: const Padding(
                padding: EdgeInsets.only(left: 5.0),
                child: RSVGIcon(
                  imageName: "contact_plus",
                  imagePath: "svg",
                  height: 15,
                  width: 15,
                ),
              ),
              textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                fontWeight: FontWeight.w400,
                color: ColorConstants.white,
              ),
              onPressed: () {

                print("controllers.values: ${controllers.values}");
                controllers.forEach((index, controller) {
                  print('Controller $index value: ${controller.text}');
                });

                final homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
                final homeState = homeBloc.state;
                final primaryKeyList = List<PrimaryKeys>.from(homeState.primaryKeyListMap[Constants.tableId] ?? []);
                final newDashboardInsertModelLists = List<List<NewDashboardInsertDataModel>>.from(
                  homeState.newDashboardInsertModelList ?? [],
                );

                List<Map<String, dynamic>> tableRecords = [];
                if (newDashboardInsertModelLists.isNotEmpty && index < newDashboardInsertModelLists.length) {
                  tableRecords = newDashboardInsertModelLists[index].map((e) => e.toJson()).toList();
                }

                final primaryKeyColumn = primaryKeyList.isNotEmpty ? primaryKeyList[0].columnName : "";

                Map<String, dynamic> processedTableRecord;
                if (browserOperationType == "copy" || browserOperationType == "insert") {
                  processedTableRecord = {
                    for (var i = 0; i < tableRecords.length; i++)
                      tableRecords[i]['column']:
                      tableRecords[i]['column'] == primaryKeyColumn
                          ? 0
                          : controllers[i]?.text ?? '',
                  };
                } else {
                  processedTableRecord = {
                    for (var i = 0; i < tableRecords.length; i++)
                      tableRecords[i]['column']: controllers[i]?.text ?? '',
                  };
                }


                final processedTableRecords = [processedTableRecord];
                print("processedTableRecords: $processedTableRecords");

                homeBloc.add(BrowserEditEvent(params: {
                  "inputData": {
                    "db_name": Constants.dbName,
                    "table_name": Constants.tableName,
                    "table_id": Constants.tableId,
                    "action_type": browserOperationType,
                    "primary_key_column": primaryKeyColumn,
                    "table_records": processedTableRecords
                  }
                }));

                if (onGoTap != null) onGoTap!(0);
                browserOperationType = "";
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _NoDataFoundView extends StatelessWidget {
  const _NoDataFoundView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width - leftPanelWidth.value,
      child: Padding(
        padding: const EdgeInsets.only(top: 100.0),
        child: Align(
          alignment: Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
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
    );
  }
}
