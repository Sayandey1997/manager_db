import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/common_all/commonwidget/mouse_scroll_behaviour.dart';
import 'package:sql_manager/common_all/commonwidget/scrollConfigBehvior.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/bloc/home_bloc.dart';
import 'package:sql_manager/modules/home/bloc/home_event.dart';
import 'package:sql_manager/modules/home/bloc/home_state.dart';
import 'package:sql_manager/modules/home/model/column_model_class.dart';
import 'package:sql_manager/modules/home/model/database_model.dart';
import 'package:sql_manager/modules/home/model/table_column_height_width_model.dart';
import 'package:sql_manager/modules/home/model/table_model_class.dart';
import 'package:sql_manager/modules/home/model/table_position_model.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_common_overlay.dart';
import 'package:sql_manager/r_widget/r_container.dart';
import 'package:sql_manager/r_widget/r_container_button.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';

import '../common_screen/hex_color.dart';



ValueNotifier<int> selectedItemId = ValueNotifier<int>(-1);
class NewDashboardLeftPanel extends StatefulWidget {
  final Function(bool isCreateTable,TableModelClass? node, String tableType)? onCreateTable;
  TextEditingController? searchController = TextEditingController();
  NewDashboardLeftPanel({super.key,this.onTileTapped, this.onCreateTable, this.searchController});

  final void Function(String?,String?, TableModelClass, bool)? onTileTapped;

  @override
  State<NewDashboardLeftPanel> createState() => _NewDashboardLeftPanelState();
}

class _NewDashboardLeftPanelState extends State<NewDashboardLeftPanel> {
  HomeBloc? homeBloc;
  ValueNotifier<List<TableModelClass>> filteredDatabasesNotifier = ValueNotifier<List<TableModelClass>>([]);
  //TextEditingController searchController = TextEditingController();
  List<TableModelClass> databases = [];
  OverlayEntry? overlayColumnMenu;
  OverlayEntry? overlayTableMenu;
  OverlayEntry? overlayColorTag;
  Offset mouseOffset = Offset.zero;
  Offset tableMenuMouseOffset = Offset.zero;
  Offset colorTagMouseOffset = Offset.zero;
  final ScrollController _scrollController = ScrollController();
  List<String> tableMenuArray = ['Edit', 'Rename', 'Clone', 'Drop'];
  List<String> columnMenuArray = ['Drop', 'Rename', 'Clone'];
  ValueNotifier<bool> isExpanded = ValueNotifier<bool>(false);
  final Map<int, GlobalKey> itemKeys = {};
  final Map<int, GlobalKey> subItemKeys = {};

  @override
  void initState() {
    super.initState();
    homeBloc = BlocProvider.of<HomeBloc>(context);
    _scrollController.addListener(_onScroll);
  }
  void _onScroll() {
    if (_scrollController.position.userScrollDirection == ScrollDirection.forward) {
      if (overlayColumnMenu != null) {
        if (overlayColumnMenu!.mounted) {
          overlayColumnMenu!.remove();
        }
        overlayColumnMenu = null;
      }
      if (overlayTableMenu != null) {
        if (overlayTableMenu!.mounted) {
          overlayTableMenu!.remove();
        }
      }
      if (overlayColorTag != null) {
        if (overlayColorTag!.mounted) {
          overlayColorTag!.remove();
        }
      }
    } else if (_scrollController.position.userScrollDirection == ScrollDirection.reverse) {
      if (overlayColumnMenu != null) {
        if (overlayColumnMenu!.mounted) {
          overlayColumnMenu!.remove();
        }
        overlayColumnMenu = null;
      }
      if (overlayTableMenu != null) {
        if (overlayTableMenu!.mounted) {
          overlayTableMenu!.remove();
        }
      }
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
        return node.tableName
            .toLowerCase()
            .contains(widget.searchController!.text.toLowerCase());
      }).toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: (){
              if (overlayColumnMenu != null) {
                if (overlayColumnMenu!.mounted) {
                  overlayColumnMenu!.remove();
                }
                overlayColumnMenu = null;
              }
            },
            child: RContainer(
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
              child: Column(
                children: [
                  /*Visibility(
                    visible: false,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 11.0, right: 11.0, top: 23),
                      child: RInputText(
                        labelText: '',
                        controller: searchController,
                        prefixIcon: Padding(
                          padding: const EdgeInsets.only(left: 12.0, right: 8.0),
                          child: RSVGIcon(
                            imageName: "icon_search",
                            imagePath: "svg",
                            height: 18.0,
                            width: 18.0,
                            color: ColorConstants.black22,
                          ),
                        ),
                        prefixBoxContraints: const BoxConstraints(
                          minWidth: 24,
                          minHeight: 24,
                        ),
                        isEndContainerShow: true,
                        height: 40,
                        width: 275,
                        textColor: ColorConstants.black22,
                        color: ColorConstants.black4,
                        contentPadding: const EdgeInsets.only(
                            left: 14.0, top: 4.0, right: 14, bottom: 4),
                        enabled: true,
                        cursorColor: ColorConstants.black4,
                        bgColor: ColorConstants.black11,
                        hintTextColor: ColorConstants.black22,
                        fontSize: 14,
                        verticalGap: 14,
                        cornerRadius: 4,
                        hintTextString: "Search",
                        borderWidth: 0,
                        borderColor: ColorConstants.black0,
                        focusColor: ColorConstants.black0,
                        fontWeight: FontWeight.w400,
                        inputType: InputType.Text,
                        isDropDownShow: false,
                        inputTextSuffixShow: false,
                        onChange: (val) {},
                      ),
                    ),
                  ),*/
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
                          const SizedBox(width: 12),


                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 23,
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
                                    padding: const EdgeInsets.only(left: 18.0, right: 18.0),
                                    child: Row(
                                      children: [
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
                                          child: Container(
                                            child: RText(
                                              text: "Database Name",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                color: AppThemes.commonExpansionTileTextColor, // Custom text color
                                                fontWeight: FontWeight.w500,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 15,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 33.0, right: 8.0),
                                    child: Row(
                                      children: [
                                        RSVGIcon(
                                          imageName: "tables_icon",
                                          imagePath: "svg",
                                          height: 17.0,
                                          width: 17.0,
                                          color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Expanded(
                                          child: Container(
                                            child: RText(
                                              text: "Tables",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                color: AppThemes.commonExpansionTileTextColor, // Custom text color
                                                fontWeight: FontWeight.w500,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        ),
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

                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  BlocBuilder<HomeBloc, HomeState>(
                                      buildWhen: (previous, current) => previous.tableModelClassList != current.tableModelClassList,
                                      builder: (context,state) {
                                        if (state.tableModelClassList!=null && state.tableModelClassList.isNotEmpty) {
                                          var data = state.tableModelClassList;
                                          databases = List.from(data);  // Directly assign without fromJson
                                          filteredDatabasesNotifier.value = List.from(databases);
                                          if(widget.searchController!=null){
                                            widget.searchController!.addListener(_filterSearchResults);
                                          }

                                          return Expanded(
                                            child: ValueListenableBuilder<List<TableModelClass>>(
                                              valueListenable: filteredDatabasesNotifier,
                                              builder: (context, filteredDatabases, _) {
                                                return ListView.builder(
                                                  controller: _scrollController,
                                                  padding: EdgeInsets.zero,
                                                  itemCount: filteredDatabases.length,
                                                  itemBuilder: (context, index) {
                                                    int itemId = int.parse(filteredDatabases[index].tableId); // Use unique ID
                                                    // Assign GlobalKey for main items
                                                    itemKeys.putIfAbsent(itemId, () => GlobalKey());

                                                    return Column(
                                                      children: [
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
                                                                  Padding(
                                                                    padding: const EdgeInsets.only(left:20.0),
                                                                    child: _buildCustomExpansionTile(filteredDatabases[index], index, filteredDatabases[index],filteredDatabases),
                                                                  ),
                                                                ],
                                                              )
                                                          ),
                                                        ),
                                                      ],
                                                    );
                                                  },
                                                );
                                              },
                                            ),
                                          );
                                        } else if (state.errorMessage!=null) {
                                          return Container();
                                        } else {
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
        ),
      ],
    );
  }


  Widget _buildCustomExpansionTile(TableModelClass node, int index, TableModelClass parentNode, List<TableModelClass> rawFilterDatabase) {
    if (node.columnModelClass != null && node.columnModelClass.isNotEmpty) {
      return BlocBuilder<HomeBloc,HomeState>(
          buildWhen: (previous, current) =>
          previous.tableHoverNodes != current.tableHoverNodes,
          builder: (context,states) {
            print("states.tableHoverNodes[int.parse(node.tableId)] ${states.tableHoverNodes[int.parse(node.tableId)]}");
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
                                print("onEnter");
                                context.read<HomeBloc>().add(HoverTableEvent(int.parse(node.tableId), true));
                              },
                              onExit: (event){
                                print("onExit");
                                context.read<HomeBloc>().add(HoverTableEvent(int.parse(node.tableId), false));
                              },
                              child: InkWell(
                                onTap: () {
                                  for(int i=0; i<rawFilterDatabase.length; i++){
                                    if(rawFilterDatabase[i].columnModelClass!=null){
                                      for(int j=0; j<rawFilterDatabase[i].columnModelClass.length; j++){
                                        BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(-1, rawFilterDatabase[i]));
                                      }
                                    }
                                  }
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
                                                BlocProvider.of<HomeBloc>(context).add(SelectTableEvent(selectedSchemaTableModel: node));
                                              },
                                              child: Icon(
                                                isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                                                color: AppThemes.commonExpansionTileTextColor,
                                                size: 24.0, // Custom arrow size
                                              ),
                                            ),
                                            SizedBox(width:5.0),

                                            PopupMenuButton<int>(
                                              tooltip: "",
                                              constraints: BoxConstraints.tightFor(width: 258),
                                              offset: Offset(-238, 38),
                                              padding: EdgeInsets.zero, // Remove default button padding
                                              onSelected: (int selectedIndex) {
                                                print("update::::");
                                                if(selectedIndex==0){
                                                  widget.onCreateTable!(true,node,"update");
                                                }
                                                else if(selectedIndex==1){
                                                  widget.onCreateTable!(true,node,"rename");
                                                }
                                                else if(selectedIndex==2){
                                                  List<ColumnModelClass> newList = [];
                                                  for (int i = 0; i < int.parse(node.numberOfColumn); i++) {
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
                                                  if(node!=null){
                                                    TableModelClass tableModelClass = TableModelClass(
                                                        tableName: node.tableName,
                                                        numberOfColumn: node.numberOfColumn,
                                                        bg_color: "",
                                                        tableId: DateTime.now().millisecondsSinceEpoch.toString(),
                                                        columnModelClass: newList);

                                                    var homeState = BlocProvider.of<HomeBloc>(context, listen: false).state;
                                                    TablePositionModel tablePositionmodel= TablePositionModel(positionOffset: Offset(0.0,0.0), tableId: tableModelClass.tableId);
                                                    var positions = [...homeState.tablePositions, tablePositionmodel];
                                                    BlocProvider.of<HomeBloc>(context).add(TablePositionsEvent(positions));

                                                    TableColumnHeightWidthModel tableColumnHeightWidthModel= TableColumnHeightWidthModel(tableColumnHeightWidth: Size(202, 202),tableId: tableModelClass.tableId);
                                                    var tableColumnHeightWidth = [...homeState.tableColumnHeightWidth, tableColumnHeightWidthModel];
                                                    BlocProvider.of<HomeBloc>(context).add(TableColumnHeightWidthEvent(tableColumnHeightWidth));

                                                    BlocProvider.of<HomeBloc>(context)
                                                        .add(CreateNewTable(tableModelClass));
                                                  }

                                                }
                                                else if(selectedIndex==3){
                                                  var homeState = BlocProvider.of<HomeBloc>(context, listen: false).state;
                                                  var positions = [...homeState.tablePositions];
                                                  var tableHeightWidth = [...homeState.tableColumnHeightWidth];

                                                  List<ColumnModelClass> newList = [];
                                                  for (int i = 0; i < int.parse(node.numberOfColumn); i++) {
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
                                                  if(node!=null){
                                                    TableModelClass tableModelClass = TableModelClass(
                                                        tableName: node.tableName,
                                                        numberOfColumn: node.numberOfColumn,
                                                        bg_color: "",
                                                        tableId: node.tableId,
                                                        columnModelClass: newList);
                                                    BlocProvider.of<HomeBloc>(context)
                                                        .add(RemoveTable(tableModelClass));


                                                    if(positions.any((element) => element.tableId == node.tableId)){
                                                      TablePositionModel tablePosition = positions.firstWhere((element) => element.tableId == node.tableId);

                                                      BlocProvider.of<HomeBloc>(context)
                                                          .add(RemoveTablePosition(tablePosition));
                                                    }
                                                    if(tableHeightWidth.any((element) => element.tableId == node.tableId)){
                                                      TableColumnHeightWidthModel tableColumnHeightWidthModel = tableHeightWidth.firstWhere((element) => element.tableId == node.tableId);

                                                      BlocProvider.of<HomeBloc>(context)
                                                          .add(RemoveTableColumnHeightWidth(tableColumnHeightWidthModel));
                                                    }



                                                  }
                                                }
                                              },
                                              color: AppThemes.getCardColor(),
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(4.0),
                                              ),
                                              itemBuilder: (BuildContext context) {
                                                return List.generate(tableMenuArray.length, (index) {
                                                  return PopupMenuItem<int>(
                                                    height: 25,
                                                    value: index,
                                                    padding: EdgeInsets.zero, // Remove item padding
                                                    child: Container(
                                                      padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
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
                                                              SizedBox(width: 8.0,),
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
                                                    ),
                                                  );
                                                });
                                              },
                                              child: IgnorePointer(
                                                  ignoring: true,
                                                  child: MouseRegion(
                                                    onHover: (event) {
                                                      tableMenuMouseOffset = event.position;
                                                    },
                                                    child: InkWell(
                                                      onTap:(){
                                                        //_showCustomPopupMenu(context, itemKeys[int.parse(node.tableId)]);
                                                      },
                                                      child: Container(
                                                        key: itemKeys[int.parse(node.tableId)],
                                                        decoration: BoxDecoration(
                                                          color: ColorConstants.transparent,
                                                          borderRadius: BorderRadius.circular(4),
                                                        ),
                                                        child: Padding(
                                                          padding: const EdgeInsets.only(left:4.0, top:4.0, bottom: 4.0),
                                                          child: RSVGIcon(
                                                            imageName: "vertical_dot",
                                                            imagePath: "svg",
                                                            height: 14.0,
                                                            width: 5.0,
                                                            color: AppThemes.commonExpansionTileTextColor, // Custom icon color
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
                                              print("rawFilterDatabase::${selectedState.selectedRowId}");
                                              int? selectedRowId = selectedState.selectedRowId??-1;
                                            return InkWell(
                                              onTap: () {
                                                if (overlayColumnMenu != null) {
                                                  if (overlayColumnMenu!.mounted) {
                                                    overlayColumnMenu!.remove();
                                                  }
                                                  overlayColumnMenu = null;
                                                }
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

                                                            isHovered || selectedRowId == int.parse(rawFilterDatabase[index].columnModelClass[index1].columnId)?
                                                            Row(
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
                                                                PopupMenuButton<int>(
                                                                  tooltip: "",
                                                                  constraints: BoxConstraints.tightFor(width: 248),
                                                                  offset: Offset(-228, 38),
                                                                  padding: EdgeInsets.zero, // Remove default button padding
                                                                  onSelected: (int selectedIndex) {
                                                                  },
                                                                  color: AppThemes.getCardColor(),
                                                                  shape: RoundedRectangleBorder(
                                                                    borderRadius: BorderRadius.circular(4.0),
                                                                  ),
                                                                  itemBuilder: (BuildContext context) {
                                                                    return List.generate(columnMenuArray.length, (index) {
                                                                      return PopupMenuItem<int>(
                                                                        height: 25,
                                                                        value: index,
                                                                        padding: EdgeInsets.zero, // Remove item padding
                                                                        child: Container(
                                                                          padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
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
                                                                                  SizedBox(width: 8.0,),
                                                                                  Text(
                                                                                    columnMenuArray[index],
                                                                                    style: TextStyle(
                                                                                      fontSize: 12,
                                                                                      color: Theme.of(context).colorScheme.onPrimary,
                                                                                    ),
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    });
                                                                  },
                                                                  child: IgnorePointer(
                                                                    ignoring: true,
                                                                    child: MouseRegion(
                                                                      onHover: (event) {
                                                                        tableMenuMouseOffset = event.position;
                                                                      },
                                                                      child: InkWell(
                                                                        onTap:(){
                                                                          //_showCustomColumnPopupMenu(context, subItemKeys[int.parse(rawFilterDatabase[index].columnModelClass[index1].columnId)]);
                                                                        },
                                                                        child: Container(
                                                                          key: subItemKeys[int.parse(rawFilterDatabase[index].columnModelClass[index1].columnId)],
                                                                          decoration: BoxDecoration(
                                                                            color: ColorConstants.transparent,
                                                                            borderRadius: BorderRadius.circular(4),
                                                                          ),
                                                                          child: Padding(
                                                                            padding: const EdgeInsets.only(left:4.0, top:4.0, bottom: 4.0),
                                                                            child: RSVGIcon(
                                                                              imageName: "vertical_dot",
                                                                              imagePath: "svg",
                                                                              height: 14.0,
                                                                              width: 8.0,
                                                                              color: AppThemes.commonExpansionTileTextColor, // Custom icon color
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                SizedBox(width:5.0),
                                                              ],
                                                            )
                                                                :
                                                            Container()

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
    }
    else{
      return Container();
    }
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
            print("Overlay closed");
          },
        );
  }

}



