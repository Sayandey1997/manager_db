import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/bloc/home_bloc.dart';
import 'package:kuick_diagram/home/bloc/home_event.dart';
import 'package:kuick_diagram/home/bloc/home_state.dart';
import 'package:kuick_diagram/home/editor_dashboard/browser_view/dynamic_browser_data_source.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/new_dashboard_left_panel.dart';
import 'package:kuick_diagram/home/editor_dashboard/search_view/dynamic_search_data_source.dart';
import 'package:kuick_diagram/home/editor_dashboard/search_view/model/NewDashboardSearchDataModel.dart';
import 'package:kuick_diagram/home/editor_dashboard/search_view/new_dashboard_common_search_view_shimmer.dart';
import 'package:kuick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/helper/enums.dart';
import 'package:kuick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_column_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/insert_view/model/new_dashboard_insert_model.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_bloc.dart';
import 'package:kuick_diagram/network_connectivity/connectivity_state.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_container_button.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';


import '../../../project_dashboard/main_boards/dashboard_project_card.dart';
import '../syncfusion_flutter_data_table/datagrid_widget/runtime/column.dart';

class NewDashboardCommonSearchView extends StatefulWidget implements PreferredSizeWidget {
  final void Function(int, String)? onGoTap;

  const NewDashboardCommonSearchView({super.key, this.onGoTap});

  @override
  State<NewDashboardCommonSearchView> createState() => _NewDashboardCommonSearchViewState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewDashboardCommonSearchViewState extends State<NewDashboardCommonSearchView>{
  late HomeBloc homeBloc;
  final Map<int, Map<int, TextEditingController>> controllersPerTable = {};
  final Map<int, Map<int, TextEditingController>> controllersOperatorPerTable = {};


  Map<String, List<String>> integerOperatorMenu = {};
  List<Map<String, dynamic>> integerOperatorMenuArray = [];
  Map<String, List<String>> stringOperatorMenu = {};
  List<Map<String, dynamic>> stringOperatorMenuArray = [];


  @override
  void initState() {
    super.initState();
    homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
  }
  @override
  void dispose() {
    super.dispose();
    controllersPerTable.forEach((tableIndex, controllers) {
      controllers.forEach((key, controller) => controller.dispose());
    });
    controllersOperatorPerTable.forEach((tableIndex, controllers) {
      controllers.forEach((key, controller) => controller.dispose());
    });

  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Container(
        color: AppThemes.color2,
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
                prev.isSearchDataLoading != curr.isSearchDataLoading ||
                    prev.newDashboardSearchModelList != curr.newDashboardSearchModelList,
                builder: (context, state) {
                  if(state.createTableDropdownList!=null){
                    integerOperatorMenu = {};
                    integerOperatorMenuArray = [];
                    stringOperatorMenu = {};
                    stringOperatorMenuArray = [];
                    for(int index=0; index<state.createTableDropdownList!.length; index++){
                      var type=state.createTableDropdownList![index].option;
                      var value= state.createTableDropdownList![index].value;
                      if(type=="IntegerOperators"){
                        if (value != null && value.common != null && value.common!.isNotEmpty) {
                          integerOperatorMenu[""] = value.common!;
                        }

                        if (value != null && value.groups != null && value.groups!.isNotEmpty) {
                          for (int groupIndex = 0; groupIndex < value.groups!.length; groupIndex++) {
                            final group = value.groups![groupIndex];
                            final groupLabel = group.label ?? "";
                            final types = group.value ?? [];
                            if (groupLabel.isNotEmpty && types.isNotEmpty) {
                              integerOperatorMenu[groupLabel] = types;
                            }
                          }
                        }

                        // Flatten into array
                        integerOperatorMenu.forEach((group, types) {
                          if (group.isNotEmpty) {
                            integerOperatorMenuArray.add({'label': group, 'isGroup': true});
                          }

                          for (var type in types) {
                            integerOperatorMenuArray.add({'label': type, 'isGroup': false});
                          }
                        });
                      }
                      else  if(type=="StringOperators"){
                        if (value != null && value.common != null && value.common!.isNotEmpty) {
                          stringOperatorMenu[""] = value.common!;
                        }

                        if (value != null && value.groups != null && value.groups!.isNotEmpty) {
                          for (int groupIndex = 0; groupIndex < value.groups!.length; groupIndex++) {
                            final group = value.groups![groupIndex];
                            final groupLabel = group.label ?? "";
                            final types = group.value ?? [];
                            if (groupLabel.isNotEmpty && types.isNotEmpty) {
                              stringOperatorMenu[groupLabel] = types;
                            }
                          }
                        }

                        // Flatten into array
                        stringOperatorMenu.forEach((group, types) {
                          if (group.isNotEmpty) {
                            stringOperatorMenuArray.add({'label': group, 'isGroup': true});
                          }

                          for (var type in types) {
                            stringOperatorMenuArray.add({'label': type, 'isGroup': false});
                          }
                        });
                      }
                    }
                  }



                  if (state.isSearchDataLoading == true) {
                    return const NewDashboardCommonSearchViewShimmer();
                  }

                  final allData = state.newDashboardSearchModelList ?? [];


                  if (allData.isEmpty) {
                    return _NoDataFoundView();
                  }

                  return SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: ScrollConfiguration(
                      behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
                      child: RepaintBoundary(
                        child: ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: allData.length,
                          padding: const EdgeInsets.only(bottom: 8.0,right:10),
                          itemBuilder: (context, index) {
                            controllersPerTable.putIfAbsent(index, () => {});
                            controllersOperatorPerTable.putIfAbsent(index, () => {});
                            return RepaintBoundary(
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 15.0),
                                child: _InsertDataGridItem(
                                  data: allData[index],
                                  index: index,
                                  onGoTap: widget.onGoTap,
                                  controllers: controllersPerTable[index]!,
                                  integerOperatorMenuArray: integerOperatorMenuArray,
                                  controllerOperator: controllersOperatorPerTable[index]!,
                                  stringOperatorMenuArray: stringOperatorMenuArray
                                ),
                              ),
                            );

                          },
                        ),
                      ),
                    ),
                  );
                },
              );
            }
            return _NoDataFoundView();
          },
        ),
      ),
    );
  }
}

class _InsertDataGridItem extends StatelessWidget {
  final List<NewDashboardSearchDataModel> data;
  final int index;
  final void Function(int, String)? onGoTap;
  final Map<int, TextEditingController> controllers;
  final List<Map<String, dynamic>> integerOperatorMenuArray;
  final Map<int, TextEditingController> controllerOperator;
  final List<Map<String, dynamic>> stringOperatorMenuArray;

  const _InsertDataGridItem({
    Key? key,
    required this.data,
    required this.index,
    this.onGoTap, required this.controllers, required this.integerOperatorMenuArray, required this.controllerOperator, required this.stringOperatorMenuArray,
  }) : super(key: key);

  List<GridColumn> _buildColumns(List<String> columnNames, BuildContext context) {
    return List.generate(columnNames.length, (index) {
      final name = columnNames[index];
      final isPreviousLast = index >= columnNames.length - 2;
      final isLast = index >= columnNames.length - 1;

      return GridColumn(
        columnName: name,
        width: isPreviousLast ? 175 : isLast ? 213 : double.nan,
        columnWidthMode: isPreviousLast || isLast ? ColumnWidthMode.none : ColumnWidthMode.fill,
        label: Container(
          decoration: BoxDecoration(
            color: AppThemes.color2,
            border: Border(
              right: BorderSide(
                color: AppThemes.color5,
                width: 1,
              ),
            ),
          ),
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.only(left: 12.0, right: 8.0),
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
      );
    });
  }


  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return const SizedBox();

    final columnNames = data.first.toJson().keys.toList();
    final dataSource = DynamicSearchDataSource(data, context, index, controllers,integerOperatorMenuArray, controllerOperator, stringOperatorMenuArray);
    final columns = _buildColumns(columnNames, context);

    return Column(
      children: [
        SfDataGrid(
          shrinkWrapRows: true,
          showVerticalScrollbar: false,
          showHorizontalScrollbar: false,
          isScrollbarAlwaysShown: false,
          verticalScrollPhysics: const NeverScrollableScrollPhysics(),
          horizontalScrollPhysics: const NeverScrollableScrollPhysics(),
          source: dataSource,
          columns: columns,
          gridLinesVisibility: GridLinesVisibility.none,
          headerGridLinesVisibility: GridLinesVisibility.none,
          columnWidthMode: ColumnWidthMode.fill,
          headerRowHeight: 44,
          onQueryRowHeight: (details) {
            return details.rowIndex == 0
                ? 44.0
                :
              dataSource.getRowHeight(details.rowIndex);
          },
        ),
        const SizedBox(height: 17),
        BlocListener<HomeBloc, HomeState>(
          listenWhen: (previous, current) => previous.isStructureEditErrorMap[Constants.tableId] != current.isStructureEditErrorMap[Constants.tableId],
          listener: (context, state) {
            final isError = state.isStructureEditErrorMap[Constants.tableId] ?? false;
            print("isError::${isError}");
            if (isError==false) {
              if (onGoTap != null) onGoTap!(0,"search");

            }
          },
          child: BlocBuilder<HomeBloc, HomeState>(
              buildWhen: (previous, current) =>
              previous.isBrowseLoadingMap != current.isBrowseLoadingMap ||
                  previous.browseDataMap != current.browseDataMap,
              builder: (context, state) {
                final isLoading = state.isBrowseLoadingMap[Constants.tableId] ?? false;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: isLoading?
                    RContainer(
                        height: 30,
                        width: 57,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppThemes.appBlueColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(AppThemes.notificationCountColor,),
                          ),
                        )
                    ):
                    HoverBuilder(
                      builder: (isHovered) {
                        return RContainerButton(
                          innerPadding: const EdgeInsets.symmetric(horizontal: 10),
                          text: "Go",
                          height: 30,
                          width: 57,
                          bgColor: isHovered? AppThemes.blueHoverColor : AppThemes.appBlueColor,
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
                            color: AppThemes.notificationCountColor,
                          ),
                          onPressed: () {
                            final homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
                            final homeState = homeBloc.state;

                            final newDashboardSearchModelLists = List<List<NewDashboardSearchDataModel>>.from(
                              homeState.newDashboardSearchModelList ?? [],
                            );
                            List<Map<String, dynamic>> tableRecords = [];
                            if (newDashboardSearchModelLists.isNotEmpty && index < newDashboardSearchModelLists.length) {
                              tableRecords = newDashboardSearchModelLists[index].map((e) => e.toJson()).toList();

                              for (int i = 0; i < tableRecords.length && i < controllerOperator.length; i++) {
                                tableRecords[i]['operator'] = controllerOperator[i]?.text ?? '';
                                tableRecords[i]['value'] = controllers[i]?.text ?? '';
                              }
                            }
                            print("processedTableRecord::${tableRecords}");


                            homeBloc.add(SearchDataEvent(params: {
                              "inputData": {
                                "db_name": Constants.dbName,
                                "table_name": Constants.tableName,
                                "table_id": Constants.tableId,
                                "conditions": tableRecords,
                                "page": 1,
                                "limit": 25
                              }
                            }));
                          },
                        );
                      }
                    ),
                  ),
                );
              }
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
                color: AppThemes.color8,
              ),
              const SizedBox(height: 20),
              RText(
                text: "No Data Found",
                style: TextStyleTypography.typoNormalStyle14.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: AppThemes.color8,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
