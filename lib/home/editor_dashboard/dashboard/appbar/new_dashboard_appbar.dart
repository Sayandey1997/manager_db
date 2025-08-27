import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/common_all/common_function.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:kuick_diagram/Common/helper/navigation_helper.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/Common/common_all/theme_switch.dart';
import 'package:kuick_diagram/home/bloc/home_bloc.dart';
import 'package:kuick_diagram/home/bloc/home_event.dart';
import 'package:kuick_diagram/home/editor_dashboard/common_view/change_save_popup.dart';
import 'package:kuick_diagram/home/schema_screen/model/dot_pan_end_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/node_tap_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/table_position_model.dart';
import 'package:kuick_diagram/home/schema_screen/schema_screen.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/home/theme/bloc/event.dart';
import 'package:kuick_diagram/home/theme/bloc/state.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_input_text.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';



class NewDashboardAppbar extends StatefulWidget implements PreferredSizeWidget {
  final Function(TextEditingController searchController, String searchValue)? onSearchController;
  final Function(bool isCreateTable)? onCreateTable;
  const NewDashboardAppbar({super.key, this.onCreateTable, this.onSearchController});

  @override
  State<NewDashboardAppbar> createState() => _NewDashboardAppbarState();

  @override
  Size get preferredSize => const Size.fromHeight(55);
}

class _NewDashboardAppbarState extends State<NewDashboardAppbar> {
  HomeBloc? homeBloc;
  ScrollController appBarController1= ScrollController();
  ScrollController appBarController2= ScrollController();
  TextEditingController searchController = TextEditingController();
  final GlobalKey _profileKeyDropDown = GlobalKey();
  List<String> items = ["Item 1"];
  OverlayEntry? _profileOverlayEntry;
  var headers, token, userId, prj, email, password, userName, keyImageUrl;

  @override
  void initState() {
    super.initState();
    homeBloc = BlocProvider.of<HomeBloc>(context);

  }

  @override
  void dispose(){
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Set item width and max items for calculation
    const double itemWidth = 34; // Example width per item
    const int maxItemsToShow = 3;
    // Calculate dynamic width
    double dynamicWidth = (items.length > maxItemsToShow ? maxItemsToShow : items.length) * itemWidth;
    return BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
        return Container(
          decoration: BoxDecoration(
            color: AppThemes.color1,
            border: Border(
              bottom: BorderSide(
                color: AppThemes.color4,
                width: 1.0, // thickness of the border
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                flex: 4,
                child: ScrollConfiguration(
                  behavior: MyCustomScrollBehavior(),
                  child: SingleChildScrollView(
                    controller: appBarController1,
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        InkWell(
                          splashColor: ColorConstants.transparent,
                          focusColor: ColorConstants.transparent,
                          hoverColor: ColorConstants.transparent,
                          highlightColor: ColorConstants.transparent,
                          onTap: (){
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
                                      homeBloc!.add(DatabaseDetailsEvent(params: {
                                        "inputData": {
                                          "db_name": Constants.schemaDbName,
                                          "db_id": Constants.schemaDbId,
                                        }
                                      }));
                                      Navigator.pop(context);
                                      CustomNavigationHelper.router.pushReplacement(
                                        CustomNavigationHelper.diagramDashboardPath,
                                      );
                                    },
                                    onOKTap: () {
                                      initialPositions = currentPositions;
                                      schemaDesignSave();
                                      CustomNavigationHelper.router.pushReplacement(
                                        CustomNavigationHelper.diagramDashboardPath,
                                      );
                                    },
                                  );
                                },
                              );
                            } else {
                              CustomNavigationHelper.router.pushReplacement(
                                CustomNavigationHelper.diagramDashboardPath,
                              );
                            }
                          },
                          child: RContainer(
                              marginLeft: 18,
                              marginRight: 21,
                              child: RSVGIcon(
                                imageName: "icon_home",
                                imagePath: "svg",
                                height: 24.0,
                                width: 24.0,
                                color: AppThemes.color9,
                              )),
                        ),
                        RText(text: "Database Manager", style: TextStyleTypography.typoBoldStyle16.copyWith(fontWeight: FontWeight.w700, fontSize: 16),  color: AppThemes.color9,),
                      ],
                    ),
                  ),
                ),
              ),

              Expanded(
                flex: 6,
                child: SizedBox(
                  height: 60.0,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: ScrollConfiguration(
                      behavior: MyCustomScrollBehavior(),
                      child: SingleChildScrollView(
                        controller: appBarController2,
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 11.0, right: 11.0,),
                              child: HoverBuilder(
                                builder: (isHovered) {
                                  return RInputText(
                                    labelText: '',
                                    controller: searchController,
                                    suffixIcon: Padding(
                                      padding: EdgeInsets.only(left: 12.0, right: 8.0),
                                      child: RSVGIcon(
                                        imageName: "icon_search",
                                        imagePath: "svg",
                                        height: 16.0,
                                        width: 16.0,
                                        color: AppThemes.color8,
                                      ),
                                    ),
                                    suffixBoxContraints: const BoxConstraints(
                                      minWidth: 36,
                                      minHeight: 31,
                                    ),
                                    isEndContainerShow: true,
                                    height: 31,
                                    width: 300,
                                    textColor: AppThemes.color9,
                                    contentPadding: const EdgeInsets.only(
                                        left: 14.0, top: 4.0, right: 14, bottom: 4),
                                    enabled: true,
                                    cursorColor: AppThemes.color9,
                                    bgColor: ColorConstants.transparent,
                                    hintTextColor: AppThemes.color8,
                                    fontSize: 12,
                                    verticalGap: 14,
                                    cornerRadius: 4,
                                    hintTextString: "Search",
                                    borderWidth: 0.5,
                                    borderColor: isHovered? AppThemes.blueHoverColor : AppThemes.color8,
                                    focusColor: isHovered? AppThemes.blueHoverColor : AppThemes.color8,
                                    borderType: BorderType.Default,
                                    textFieldDecorationFilled: true,
                                    isSetting: true,
                                    fontWeight: FontWeight.w400,
                                    inputType: InputType.Text,
                                    isDropDownShow: false,
                                    inputTextSuffixShow: false,
                                    onChange: (val) {
                                      if(widget.onSearchController!=null){
                                        widget.onSearchController!(searchController,val);
                                      }
                                    },
                                  );
                                }
                              ),
                            ),
                            ThemeSwitch(
                              onToggle: (isOn) {
                                context.read<ThemeBloc>().add(ToggleThemeEvent());
                              },
                              isOn: context.read<ThemeBloc>().state.themeData==AppThemes.darkTheme,

                            ),
                            HoverBuilder(
                                builder: (isHovered) {
                                return InkWell(
                                  splashColor: ColorConstants.transparent,
                                  focusColor: ColorConstants.transparent,
                                  hoverColor: ColorConstants.transparent,
                                  highlightColor: ColorConstants.transparent,
                                  onTap: (){},
                                  child: Stack(
                                    children: [
                                      RContainer(
                                        width: 36,
                                        height: 31,
                                        bgColor: isHovered? AppThemes.color7 : ColorConstants.transparent,
                                        borderRadius: 4.0,
                                        paddingLeft: 10,
                                        paddingRight: 10,
                                        paddingBottom: 7,
                                        paddingTop: 7,
                                        child: RSVGIcon(
                                          imageName: "icon_notification",
                                          imagePath: "svg",
                                          height: 22.0,
                                          width: 22.0,
                                          color:AppThemes.color8,
                                        ),
                                      ),
                                      Positioned(
                                        right: 2,
                                        top: -2,
                                        child: RContainer(
                                          padding: 4,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color:  AppThemes.fixColor3,
                                          ),
                                          child: RText(
                                            text: '2',
                                            style: TextStyleTypography.typoBoldStyle16.copyWith(fontWeight: FontWeight.w500, fontSize: 12),
                                            color: AppThemes.fixColor1,
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                );
                              }
                            ),
                            SizedBox(
                              width: 4,
                            ),
                            HoverBuilder(
                              builder: (isHovered) {
                                return Container(
                                  width: 31,
                                  height: 31,
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4),
                                    color: isHovered ? AppThemes.color7 : ColorConstants.transparent,
                                  ),
                                  child: Center(
                                    child: RSVGIcon(
                                      imageName: '9_dot_menu',
                                      color: AppThemes.color8,
                                      imagePath: "svg",
                                      height: 16,
                                      width: 16,
                                    ),
                                  ),
                                );
                              }
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            HoverBuilder(
                              builder: (isHovered) {
                                return Container(
                                  height: 31,
                                  padding: EdgeInsets.only(left: 3, right: 6),
                                  decoration:  BoxDecoration(
                                    borderRadius: BorderRadius.circular(4),
                                    color: isHovered? AppThemes.color7:ColorConstants.transparent, // Switch handle color
                                  ),
                                  child: InkWell(
                                    splashColor: ColorConstants.transparent,
                                    focusColor: ColorConstants.transparent,
                                    hoverColor: ColorConstants.transparent,
                                    highlightColor: ColorConstants.transparent,
                                    onTap: () {},
                                    child: Row(
                                      key: _profileKeyDropDown,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        // const SizedBox(
                                        //   width: 12.0,
                                        // ),
                                        RContainer(
                                          width: dynamicWidth,
                                          height: 31,
                                          child: ListView.builder(
                                            scrollDirection: Axis.horizontal,
                                            itemCount: items.length,
                                            physics:const NeverScrollableScrollPhysics(),
                                            itemBuilder: (context, index) {
                                              return RContainer(
                                                child: contributionWidget(context, index, items.length),
                                              );
                                            },
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 2.0,
                                        ),
                                        RSVGIcon(
                                          imageName: "icon_arrow_down",
                                          imagePath: "svg",
                                          height: 8.0,
                                          width: 10.0,
                                          color:AppThemes.color8,
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }
                            ),
                            const SizedBox(
                              width: 18.0,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              )

            ],
          ),
        );
      }
    );
  }

  Widget contributionWidget(BuildContext context, int index, int listSize) {
    Color? batchBgColor;
    Color? batchTextColor;
    if(!checkEmpty(userName)){
      BatchColor getColor=batchColor(userName[0].toString());
      batchBgColor=getColor.bgColor;
      batchTextColor=getColor.textColor;
    }
    return Row(
      children: [
        ClipOval(
          child: HoverBuilder(
              builder: (isHovered) {
              return Container(
                color: isHovered? AppThemes.profileShade : AppThemes.profileShade, // Apply color here instead of RContainer
                child: RContainer(
                  height: 30.0,
                  width: 30.0,
                  child: Align(
                    alignment: Alignment.center,
                    child: RSVGIcon(
                      imageName: "n_image",
                      imagePath: "svg",
                      height: 15.0,
                      width: 10,
                    ),
                  ),
                ),
              );
            }
          ),
        ),
        if (index != listSize)
          const SizedBox(
            width: 6.0,
          ),
      ],
    );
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
}


