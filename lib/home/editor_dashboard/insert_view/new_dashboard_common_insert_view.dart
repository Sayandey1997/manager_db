import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/common_all/common_function.dart';
import 'package:quick_diagram/Common/helper/hover_builder.dart';
import 'package:quick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/bloc/home_state.dart';
import 'package:quick_diagram/home/editor_dashboard/browser_view/dynamic_browser_data_source.dart';
import 'package:quick_diagram/home/editor_dashboard/insert_view/dynamic_insert_data_source.dart';
import 'package:quick_diagram/home/editor_dashboard/insert_view/new_dashboard_insert_view_shimmer.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/left_panel/new_dashboard_left_panel.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/helper/callbackargs.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/helper/enums.dart';
import 'package:quick_diagram/home/editor_dashboard/syncfusion_flutter_data_table/datagrid_widget/sfdatagrid.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/model/column_model_class.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/left_panel/model/new_column_model.dart';
import 'package:quick_diagram/home/editor_dashboard/insert_view/model/new_dashboard_insert_model.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/network_connectivity/connectivity_bloc.dart';
import 'package:quick_diagram/network_connectivity/connectivity_state.dart';
import 'package:quick_diagram/r_widget/r_container.dart';
import 'package:quick_diagram/r_widget/r_container_button.dart';
import 'package:quick_diagram/r_widget/r_input_text.dart';
import 'package:quick_diagram/r_widget/r_popupmenubutton.dart';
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

  List<String> defaultMenuArray = [
    "Save",
    "Insert as new row",
    "Insert as new row and ignore errors",
    "Show insert query"
  ];
  List<String> conditionMenuArray = [
    "Go back to previous page",
    "Insert another new row",
    "Go back to this page",
    "Edit next row",
  ];
  final TextEditingController _defaultMenuArrayController = TextEditingController();
  final TextEditingController _conditionMenuArrayController = TextEditingController();

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
   /* _defaultMenuArrayController.text = defaultMenuArray[0];
    _conditionMenuArrayController.text = conditionMenuArray[0];*/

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
                prev.isInsertDataLoading != curr.isInsertDataLoading ||
                    prev.newDashboardInsertModelList != curr.newDashboardInsertModelList,
                builder: (context, state) {
                  if (state.isInsertDataLoading == true) {
                    return const NewDashboardInsertViewShimmer();
                  }

                  final allData = state.newDashboardInsertModelList ?? [];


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
                          itemCount: allData.length+1,
                          padding: const EdgeInsets.only(bottom: 8.0,right:10),
                          itemBuilder: (context, index) {
                            if(index == allData.length) {
                              if(allData.length == 1) {
                                return Container();
                              }
                              return Column(
                                children: [
                                 /* Container(
                                    width: MediaQuery.of(context).size.width-leftPanelWidth.value,
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).colorScheme.onSurface,
                                    ),
                                    child: ScrollConfiguration(
                                      behavior: MyCustomScrollBehavior(),
                                      child: SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Padding(
                                            padding: const EdgeInsets.only(top:7.0,bottom:7,left: 25),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                SizedBox(width:10),
                                                RPopupMenuButton(
                                                  tooltip: "",
                                                  constraints: BoxConstraints.tightFor(width: 264),
                                                  padding: EdgeInsets.zero,
                                                  backgroundColor: AppThemes.getCardColor(),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(4.0),
                                                  ),
                                                  onTap: List.generate(defaultMenuArray.length, (selectedIndex) {
                                                    return () {
                                                      _defaultMenuArrayController.text=defaultMenuArray[selectedIndex].toString();
                                                    };
                                                  }),

                                                  children: List.generate(defaultMenuArray.length, (index) {
                                                    return Container(
                                                      width: double.infinity,
                                                      alignment: Alignment.centerLeft,
                                                      padding: EdgeInsets.symmetric(horizontal: 8),
                                                      child: ScrollConfiguration(
                                                        behavior: MyCustomScrollBehavior(),
                                                        child: SingleChildScrollView(
                                                          scrollDirection: Axis.horizontal,
                                                          child: Row(
                                                            children: [
                                                              Text(
                                                                defaultMenuArray[index].toString(),
                                                                style: TextStyle(
                                                                  fontSize: 12,
                                                                  color: Theme.of(context).colorScheme.onPrimary,
                                                                ),
                                                                textAlign: TextAlign.left,
                                                              )
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  }),

                                                  child: IgnorePointer(
                                                    ignoring: true,
                                                    child: RInputText(
                                                      controller: _defaultMenuArrayController,
                                                      readOnly: true,
                                                      maxLines: 100,
                                                      labelText: '',
                                                      isEndContainerShow: true,
                                                      height: 25,
                                                      width: 259,
                                                      contentPadding: const EdgeInsets.only(
                                                          left: 4.0, top: 4.0, right: 4, bottom: 4),
                                                      enabled: true,
                                                      textColor: Theme.of(context).colorScheme.onPrimary,
                                                      cursorColor: Theme.of(context).colorScheme.onPrimary,
                                                      bgColor: ColorConstants.transparent,
                                                      textFieldDecorationFilled: true,
                                                      fillColor: Theme.of(context).scaffoldBackgroundColor,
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
                                                      suffixBoxContraints: const BoxConstraints(
                                                        minWidth: 20,
                                                        minHeight: 30,
                                                      ),
                                                      suffixIcon: Padding(
                                                        padding: EdgeInsets.only(left: 0.0, right: 0.0),
                                                        child: InkWell(
                                                          onTap: () {
                                                            // This tap won't fire due to IgnorePointer above,
                                                            // but if you remove IgnorePointer, you can use this
                                                          },
                                                          child: RSVGIcon(
                                                            imageName: "arrow_down",
                                                            imagePath: "svg",
                                                            height: 12.0,
                                                            width: 12.0,
                                                            color: Theme.of(context).secondaryHeaderColor,
                                                          ),
                                                        ),
                                                      ),
                                                      onChange: (val) {},
                                                      onTab: () {},
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width:39),
                                                Padding(
                                                  padding: const EdgeInsets.only(top:2.0),
                                                  child: RText(text: "and then",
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
                                                  constraints: BoxConstraints.tightFor(width: 273),
                                                  padding: EdgeInsets.zero,
                                                  backgroundColor: AppThemes.getCardColor(),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(4.0),
                                                  ),
                                                  onTap: List.generate(conditionMenuArray.length, (selectedIndex) {
                                                    return () {
                                                      _conditionMenuArrayController.text=conditionMenuArray[selectedIndex].toString();
                                                    };
                                                  }),

                                                  children: List.generate(conditionMenuArray.length, (index) {
                                                    return Container(
                                                      width: double.infinity,
                                                      alignment: Alignment.centerLeft,
                                                      padding: EdgeInsets.symmetric(horizontal: 8),
                                                      child: ScrollConfiguration(
                                                        behavior: MyCustomScrollBehavior(),
                                                        child: SingleChildScrollView(
                                                          scrollDirection: Axis.horizontal,
                                                          child: Row(
                                                            children: [
                                                              Text(
                                                                conditionMenuArray[index].toString(),
                                                                style: TextStyle(
                                                                  fontSize: 12,
                                                                  color: Theme.of(context).colorScheme.onPrimary,
                                                                ),
                                                                textAlign: TextAlign.left,
                                                              )
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  }),

                                                  child: IgnorePointer(
                                                    ignoring: true,
                                                    child: RInputText(
                                                      controller: _conditionMenuArrayController,
                                                      readOnly: true,
                                                      maxLines: 100,
                                                      labelText: '',
                                                      isEndContainerShow: true,
                                                      height: 25,
                                                      width: 268,
                                                      contentPadding: const EdgeInsets.only(
                                                          left: 4.0, top: 4.0, right: 4, bottom: 4),
                                                      enabled: true,
                                                      textColor: Theme.of(context).colorScheme.onPrimary,
                                                      cursorColor: Theme.of(context).colorScheme.onPrimary,
                                                      bgColor: ColorConstants.transparent,
                                                      textFieldDecorationFilled: true,
                                                      fillColor: Theme.of(context).scaffoldBackgroundColor,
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
                                                      suffixBoxContraints: const BoxConstraints(
                                                        minWidth: 20,
                                                        minHeight: 30,
                                                      ),
                                                      suffixIcon: Padding(
                                                        padding: EdgeInsets.only(left: 0.0, right: 0.0),
                                                        child: InkWell(
                                                          onTap: () {
                                                            // This tap won't fire due to IgnorePointer above,
                                                            // but if you remove IgnorePointer, you can use this
                                                          },
                                                          child: RSVGIcon(
                                                            imageName: "arrow_down",
                                                            imagePath: "svg",
                                                            height: 12.0,
                                                            width: 12.0,
                                                            color: Theme.of(context).secondaryHeaderColor,
                                                          ),
                                                        ),
                                                      ),
                                                      onChange: (val) {},
                                                      onTab: () {},
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width:14),

                                              ],
                                            ),
                                          )
                                      ),
                                    ),
                                  ),*/
                                  Container(
                                    width: MediaQuery.of(context).size.width-leftPanelWidth.value,
                                    alignment: Alignment.centerRight,
                                    child: ScrollConfiguration(
                                      behavior: MyCustomScrollBehavior(),
                                      child: SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Padding(
                                            padding: const EdgeInsets.only(top:7.0,bottom:7,left: 25),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              crossAxisAlignment: CrossAxisAlignment.end,
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets.only(right: 8.0,top: 5.0),
                                                  child: Align(
                                                    alignment: Alignment.topRight,
                                                    child: HoverBuilder(
                                                        builder: (isHovered) {
                                                          return RContainerButton(
                                                            /*isLoading: isLoading,
                                                            loadingWidget: const SizedBox(
                                                              height: 20,
                                                              width: 20,
                                                              child: CircularProgressIndicator(
                                                                strokeWidth: 2,
                                                                valueColor: AlwaysStoppedAnimation<Color>(ColorConstants.white),
                                                              ),
                                                            ),*/
                                                            innerPadding: EdgeInsets.only(left: 10,right: 10),
                                                            text: "Preview SQL",
                                                            height: 30,
                                                            width: 186,
                                                            decoration: BoxDecoration(
                                                              color: ColorConstants.transparent,
                                                              border: Border.all(
                                                                color: isHovered? AppThemes.color9 : AppThemes.color8,
                                                                width: 1, // Border width
                                                              ),
                                                              borderRadius: BorderRadius.circular(4),
                                                            ),
                                                            borderRadius: 4.0,
                                                            isIconSvg: false,
                                                            svgIconLeft: Padding(
                                                              padding: const EdgeInsets.only(left:5.0),
                                                              child: RSVGIcon(
                                                                imageName: "contact_plus",
                                                                imagePath: "svg",
                                                                color: AppThemes.color8,
                                                                height: 15,
                                                                width: 15,
                                                              ),
                                                            ),
                                                            textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                              fontWeight: FontWeight.w400,
                                                              color: isHovered? AppThemes.color9:AppThemes.color8,
                                                            ),
                                                            onPressed: () {

                                                            },
                                                          );
                                                        }
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets.only(right: 8.0,top: 5.0),
                                                  child: Align(
                                                    alignment: Alignment.topRight,
                                                    child: HoverBuilder(
                                                        builder: (isHovered) {
                                                          return RContainerButton(
                                                            innerPadding: EdgeInsets.only(left: 10,right: 10),
                                                            text: "Back",
                                                            height: 30,
                                                            width: 112,
                                                            decoration: BoxDecoration(
                                                              color: ColorConstants.transparent,
                                                              border: Border.all(
                                                                color: isHovered? AppThemes.color9 : AppThemes.color8,
                                                                width: 1, // Border width
                                                              ),
                                                              borderRadius: BorderRadius.circular(4),
                                                            ),
                                                            borderRadius: 4.0,
                                                            isIconSvg: false,
                                                            svgIconLeft: Padding(
                                                              padding: const EdgeInsets.only(left:5.0),
                                                              child: RSVGIcon(
                                                                imageName: "contact_plus",
                                                                imagePath: "svg",
                                                                color: AppThemes.color8,
                                                                height: 15,
                                                                width: 15,
                                                              ),
                                                            ),
                                                            textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                              fontWeight: FontWeight.w400,
                                                              color: isHovered? AppThemes.color9:AppThemes.color8,
                                                            ),
                                                            onPressed: () {
                                                              if (widget.onGoTap != null) widget.onGoTap!(0);
                                                              browserOperationType = "";
                                                            },
                                                          );
                                                        }
                                                    )
                                                  ),
                                                ),
                                                BlocListener<HomeBloc, HomeState>(
                                                  listenWhen: (previous, current) => previous.isStructureEditErrorMap[Constants.tableId] != current.isStructureEditErrorMap[Constants.tableId],
                                                  listener: (context, state) {
                                                    final isError = state.isStructureEditErrorMap[Constants.tableId] ?? false;
                                                    print("isError::${isError}");
                                                    if (isError==false) {
                                                      if (widget.onGoTap != null) widget.onGoTap!(0);
                                                      browserOperationType = "";
                                                    }
                                                  },
                                                  child: BlocBuilder<HomeBloc, HomeState>(
                                                      buildWhen: (previous, current) =>
                                                      previous.isBrowseLoadingMap != current.isBrowseLoadingMap ||
                                                          previous.browseDataMap != current.browseDataMap,
                                                      builder: (context, state) {
                                                        final isLoading = state.isBrowseLoadingMap[Constants.tableId] ?? false;
                                                        return HoverBuilder(
                                                          builder: (isHovered) {
                                                            return Padding(
                                                              padding: const EdgeInsets.only(right: 8.0,top: 5.0),
                                                              child: Align(
                                                                alignment: Alignment.topRight,
                                                                child: isLoading?
                                                                RContainer(
                                                                    height: 30,
                                                                    width: 57,
                                                                    alignment: Alignment.center,
                                                                    decoration: BoxDecoration(
                                                                      color: isHovered?AppThemes.blueHoverColor:AppThemes.appBlueColor,
                                                                      borderRadius: BorderRadius.circular(4),
                                                                    ),
                                                                    child: SizedBox(
                                                                      height: 20,
                                                                      width: 20,
                                                                      child: CircularProgressIndicator(
                                                                        strokeWidth: 2,
                                                                        valueColor: AlwaysStoppedAnimation<Color>(AppThemes.notificationCountColor),
                                                                      ),
                                                                    )
                                                                ):
                                                                RContainerButton(
                                                                  innerPadding: const EdgeInsets.symmetric(horizontal: 10),
                                                                  text: "Go",
                                                                  height: 30,
                                                                  width: 57,
                                                                  bgColor:isHovered?AppThemes.blueHoverColor:AppThemes.appBlueColor,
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
                                                                    color: AppThemes.notificationCountColor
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
                                                                      print("primaryKeyList[0].columnName>>${primaryKeyList[0].columnName}");

                                                                      final tableRecords = tableData.map((e) => e.toJson()).toList();

                                                                      final processedTableRecord = <String, dynamic>{
                                                                        for (var i = 0; i < tableRecords.length; i++)
                                                                          tableRecords[i]['column']: browserOperationType == "copy" || browserOperationType == "insert"
                                                                              ? controllerMap[i]?.text ?? ''
                                                                              : controllerMap[i]?.text ?? '',
                                                                          /*tableRecords[i]['column']: browserOperationType == "copy" || browserOperationType == "insert"
                                                                              ? (tableRecords[i]['column'] == primaryKeyColumn ? 0 : controllerMap[i]?.text ?? '')
                                                                              : controllerMap[i]?.text ?? '',*/
                                                                      };

                                                                      allProcessedRecords.add(processedTableRecord);
                                                                    });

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

                                                                  },
                                                                ),
                                                              ),
                                                            );
                                                          }
                                                        );
                                                      }
                                                  ),
                                                ),
                                              ],
                                            ),
                                          )
                                      ),
                                    ),
                                  )

                                ],
                              );
                            }
                            controllersPerTable.putIfAbsent(index, () => {});
                            return RepaintBoundary(
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 15.0),
                                child: _InsertDataGridItem(
                                  data: allData[index],
                                  index: index,
                                  onGoTap: widget.onGoTap,
                                  controllers: controllersPerTable[index]!,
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
  final Map<int, TextEditingController> controllers;

  const _InsertDataGridItem({
    Key? key,
    required this.data,
    required this.index,
    this.onGoTap, required this.controllers,
  }) : super(key: key);

  List<GridColumn> _buildColumns(List<String> columnNames, BuildContext context) {
    return columnNames
        .map((name) => GridColumn(
      columnName: name,
      columnWidthMode: name == "null" ? ColumnWidthMode.fitByColumnName : ColumnWidthMode.fill,
      //columnWidthMode: ColumnWidthMode.fill,
      label: Container(
        decoration: BoxDecoration(
          color: AppThemes.color2,
          border: Border(
            right: BorderSide(color: AppThemes.color5, width: .2), // Vertical divider color

          ),
        ),
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: 12.0, right: 8.0),
        child: RText(
          text: name.capitalizeFirstCharOnly(),
          style: TextStyleTypography.typoNormalStyle14.copyWith(
            fontWeight: FontWeight.w400,
            color:  AppThemes.color9,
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
          headerRowHeight: 35,
          onQueryRowHeight: (details) {
            return dataSource.getRowHeight(details.rowIndex);
          },
        ),
        const SizedBox(height: 5),
        BlocListener<HomeBloc, HomeState>(
          listenWhen: (previous, current) => previous.isStructureEditErrorMap[Constants.tableId] != current.isStructureEditErrorMap[Constants.tableId],
          listener: (context, state) {
            final isError = state.isStructureEditErrorMap[Constants.tableId] ?? false;
            print("isError::${isError}");
            if (isError==false) {
              if (onGoTap != null) onGoTap!(0);
              browserOperationType = "";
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
                  HoverBuilder(
                      builder: (isHovered) {
                        return RContainer(
                            height: 30,
                            width: 57,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: isHovered?AppThemes.blueHoverColor:AppThemes.appBlueColor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(AppThemes.notificationCountColor),
                              ),
                            )
                        );
                      }
                  ):
                  HoverBuilder(
                      builder: (isHovered) {
                        return RContainerButton(
                          innerPadding: const EdgeInsets.symmetric(horizontal: 10),
                          text: "Go",
                          height: 30,
                          width: 57,
                          bgColor: isHovered?AppThemes.blueHoverColor:AppThemes.appBlueColor,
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
                            final primaryKeyList = List<PrimaryKeys>.from(homeState.primaryKeyListMap[Constants.tableId] ?? []);
                            final newDashboardInsertModelLists = List<List<NewDashboardInsertDataModel>>.from(
                              homeState.newDashboardInsertModelList ?? [],
                            );

                            List<Map<String, dynamic>> tableRecords = [];
                            if (newDashboardInsertModelLists.isNotEmpty && index < newDashboardInsertModelLists.length) {
                              tableRecords = newDashboardInsertModelLists[index].map((e) => e.toJson()).toList();
                            }

                            final primaryKeyColumn = primaryKeyList.isNotEmpty ? primaryKeyList[0].columnName : "";
                            print("primaryKeyList[0].columnName>>${primaryKeyList[0].columnName}");
                            Map<String, dynamic> processedTableRecord;
                            if (browserOperationType == "copy" || browserOperationType == "insert") {
                              processedTableRecord = {
                                for (var i = 0; i < tableRecords.length; i++)
                                  tableRecords[i]['column']: controllers[i]?.text ?? '',
                                  /*tableRecords[i]['column'] == primaryKeyColumn
                                      ? 0
                                      : controllers[i]?.text ?? '',*/
                              };
                            } else {
                              processedTableRecord = {
                                for (var i = 0; i < tableRecords.length; i++)
                                  tableRecords[i]['column']: controllers[i]?.text ?? '',
                              };
                            }


                            final processedTableRecords = [processedTableRecord];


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
                color:  AppThemes.color8,
              ),
              const SizedBox(height: 20),
              RText(
                text: "No Data Found",
                style: TextStyleTypography.typoNormalStyle14.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color:  AppThemes.color8,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
