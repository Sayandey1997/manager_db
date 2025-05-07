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
import 'package:quick_diagram/home/editor_dashboard/dynamic_browser_data_source.dart';
import 'package:quick_diagram/home/editor_dashboard/dynamic_insert_data_source.dart';
import 'package:quick_diagram/home/editor_dashboard/dynamic_structure_data_source.dart';
import 'package:quick_diagram/home/editor_dashboard/new_dashboard_insert_view_shimmer.dart';
import 'package:quick_diagram/home/editor_dashboard/new_dashboard_left_panel.dart';
import 'package:quick_diagram/home/editor_dashboard/new_dashboard_structure_view_shimmer.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/helper/enums.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/runtime/column.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';
import 'package:quick_diagram/home/hive_db_provider.dart';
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

class NewDashboardInsertView extends StatefulWidget implements PreferredSizeWidget {
  final void Function(int)? onGoTap;

  const NewDashboardInsertView({super.key, this.onGoTap});

  @override
  State<NewDashboardInsertView> createState() => _NewDashboardInsertViewState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewDashboardInsertViewState extends State<NewDashboardInsertView> {
  final ValueNotifier<int> _columnValue = ValueNotifier<int>(1);
  List<String> typeMenuArray = ["1", "2"];
  late HomeBloc homeBloc;

  @override
  void initState() {
    super.initState();
    homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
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
        child: BlocConsumer<ConnectivityBloc, ConnectivityState>(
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
                return BlocBuilder<HomeBloc, HomeState>(builder: (context, state) {
                  if (state.isInsertDataLoading == true) {
                    return NewDashboardInsertViewShimmer();
                  } else if (state.newDashboardInsertModelList != null &&
                      state.newDashboardInsertModelList!.isNotEmpty) {
                    final allData = state.newDashboardInsertModelList;
                    final nonEmptyData =
                    allData.where((list) => list.isNotEmpty).toList();

                    if (nonEmptyData.isNotEmpty) {
                      return RepaintBoundary(
                        child: ListView.builder(
                          itemCount: nonEmptyData.length,
                          padding: const EdgeInsets.only(bottom: 8.0),
                          itemBuilder: (context, index) {
                            final data = nonEmptyData[index];
                            final dataSource = DynamicInsertDataSource(data, context,index);
                            final columnNames = data.first.toJson().keys.toList();
                        
                            final columns = columnNames
                                .map((name) => GridColumn(
                              columnName: name,
                              columnWidthMode: name == "null"
                                  ? ColumnWidthMode.fitByColumnName
                                  : ColumnWidthMode.fill,
                              label: Container(
                                decoration: BoxDecoration(
                                  color:
                                  Theme.of(context).scaffoldBackgroundColor,
                                  border: Border(
                                    right: BorderSide(
                                      color: Theme.of(context)
                                          .secondaryHeaderColor,
                                      width: .2,
                                    ),
                                  ),
                                ),
                                alignment: Alignment.centerLeft,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0),
                                  child: RText(
                                    text: name.capitalizeFirstCharOnly(),
                                    style: TextStyleTypography
                                        .typoNormalStyle14
                                        .copyWith(
                                      fontWeight: FontWeight.w400,
                                      color: Theme.of(context)
                                          .secondaryHeaderColor,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ))
                                .toList();
                        
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12.0),
                              child: Column(
                                children: [
                                  RepaintBoundary( // ✅ added here
                                    child: Container(
                                      height: 40 + data.length * (35),
                                      child: SfDataGrid(
                                        showVerticalScrollbar: true,
                                        showHorizontalScrollbar: true,
                                        source: dataSource,
                                        columns: columns,
                                        gridLinesVisibility: GridLinesVisibility.none,
                                        headerGridLinesVisibility: GridLinesVisibility.none,
                                        columnWidthMode: ColumnWidthMode.fill,
                                        rowHeight: 35,
                                        headerRowHeight: 35,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 5.0,),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    child: Align(
                                      alignment: Alignment.topRight,
                                      child: RContainerButton(
                                        innerPadding: EdgeInsets.only(left: 10,right: 10),
                                        text: "Go",
                                        height: 30,
                                        width: 57,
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
                                          HomeBloc homeBloc= BlocProvider.of<HomeBloc>(context,listen: false);
                                          var homeState = homeBloc.state;
                                          List<PrimaryKeys> primaryKeyList=[];
                                          primaryKeyList = List<PrimaryKeys>.from(homeState.primaryKeyListMap[tableId]??[]);
                                          print("primaryKeyList:::${primaryKeyList}");
                                          final newDashboardInsertModelLists = List<List<NewDashboardInsertDataModel>>.from(homeState.newDashboardInsertModelList ?? []);
                                          print("newDashboardInsertModelLists:::${newDashboardInsertModelLists}");
                                          List<Map<String, dynamic>> tableRecords = [];

                                          if (newDashboardInsertModelLists.isNotEmpty) {
                                            if (index < newDashboardInsertModelLists.length) {
                                              tableRecords = newDashboardInsertModelLists[index]
                                                  .map((e) => e.toJson())
                                                  .toList();
                                              print("tableRecords:::${tableRecords}");
                                            }
                                          }
                                          final primaryKeyColumn = primaryKeyList.isNotEmpty ? primaryKeyList[0].columnName : "";

                                          Map<String, dynamic> processedTableRecord;

                                          if (browserOperationType == "copy" || browserOperationType == "insert") {
                                            processedTableRecord = {
                                              for (var col in tableRecords)
                                                col['column']: col['column'] == primaryKeyColumn ? 0 : col['value'],
                                            };
                                          } else {
                                            processedTableRecord = {
                                              for (var col in tableRecords)
                                                col['column']: col['value'],
                                            };
                                          }
                                          final processedTableRecords = [processedTableRecord];
                                          print("processedTableRecords:::${processedTableRecords}");

                                          homeBloc.add(
                                            BrowserEditEvent(params: {
                                              "inputData": {
                                                "db_name": dbName,
                                                "table_name": tableName,
                                                "table_id": tableId,
                                                "action_type": browserOperationType,
                                                "primary_key_column": primaryKeyColumn,
                                                "table_records": processedTableRecords
                                              }
                                            }),
                                          );
                                          widget.onGoTap!(0);
                                          browserOperationType="";
                                        },


                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ); // ),
                    } else {
                      return SizedBox(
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
                                  style: TextStyleTypography.typoNormalStyle14
                                      .copyWith(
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
                  } else {
                    return Container();
                  }
                });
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
}
