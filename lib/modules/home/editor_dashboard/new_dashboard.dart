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
import 'package:sql_manager/modules/home/common_screen/common_tooltip.dart';
import 'package:sql_manager/modules/home/common_screen/create_table_popup.dart';
import 'package:sql_manager/modules/home/common_screen/schema_screen.dart';
import 'package:sql_manager/modules/home/editor_dashboard/new_dashboard_appbar.dart';
import 'package:sql_manager/modules/home/editor_dashboard/new_dashboard_common_query_section.dart';
import 'package:sql_manager/modules/home/editor_dashboard/new_dashboard_left_panel.dart';
import 'package:sql_manager/modules/home/model/column_model_class.dart';
import 'package:sql_manager/modules/home/model/database_model.dart';
import 'package:sql_manager/modules/home/model/table_model_class.dart';
import 'package:sql_manager/modules/home/theme/bloc/bloc.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/modules/home/tooltip/models/just_the_controller.dart';
import 'package:sql_manager/r_widget/r_checkBox.dart';
import 'package:sql_manager/r_widget/r_input_text.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_tabbar.dart';
import 'package:sql_manager/r_widget/r_text.dart';

class NewDashboard extends StatefulWidget {
  const NewDashboard({super.key});

  @override
  State<NewDashboard> createState() => _NewDashboardState();
}

class _NewDashboardState extends State<NewDashboard>
    with TickerProviderStateMixin {
  ValueNotifier<bool> _selectionMax = ValueNotifier<bool>(false);
  final GlobalKey columnKey = GlobalKey();
  ValueNotifier<double> bottomPanelHeight = ValueNotifier<double>(200);
  ValueNotifier<bool> isCreateTable = ValueNotifier<bool>(false);

  double leftPanelWidth = 300;
  double rightPanelWidth = 300;
  double appbarSize = 74;
  ValueNotifier<String> selectionLeftTileType = ValueNotifier<String>("");
  ValueNotifier<String> selectionLeftTileName = ValueNotifier<String>("");
  ValueNotifier<TableModelClass?> selectionSchema =
  ValueNotifier<TableModelClass?>(null);

  final ScrollController _verticalColumnScrollController = ScrollController();
  final ScrollController _horizontalColumnScrollController = ScrollController();

  List<String> typeMenuArray = [
    "INT",
    "VARCHAR",
    "TEXT",
    "DATE",
    "TINYINT",
    "SMALLINT",
    "MEDIUMINT",
    "BIGINT",
    "DECIMAL",
    "FLOAT",
    "DOUBLE",
    "REAL",
    "BIT",
    "BOOLEAN",
    "SERIAL",
    "DATE",
    "DATETIME",
    "TIMESTAMP",
    "TIME",
    "YEAR",
    "CHAR",
    "TINYTEXT",
    "TEXT",
    "MEDIUMTEXT",
    "LONGTEXT",
    "BINARY",
    "VARBINARY",
    "TINYBLOB",
    "BLOB",
    "MEDIUMBLOB",
    "LONGBLOB",
    "ENUM",
    "SET",
    "GEOMETRY",
    "POINT",
    "LINESTRING",
    "POLYGON",
    "MULTIPOINT",
    "MULTILINESTRING",
    "MULTIPOLYGON",
    "GEOMETRYCOLLECTION",
    "JSON"
  ];
  List<String> defaultMenuArray = [
    "NONE",
    "as defined:",
    "NULL",
    "CURRENT_TIMESTAMP"
  ];
  List<String> collationTypes = [
    "utf8_general_ci",
    "utf8_bin",
    "utf8_unicode_ci",
    "utf8mb4_general_ci",
    "utf8mb4_unicode_ci",
    "utf8mb4_bin",
    "utf8mb4_0900_ai_ci",
    "latin1_general_ci",
    "latin1_general_cs",
    "latin1_swedish_ci",
    "binary"
  ];
  List<String> attributeMenuArray = [
    "BINARY",
    "UNSIGNED",
    "UNSIGNED ZEROFILL",
    "on update CURRENT_TIMESTAMP",
    "COMPRESSED=zlib"
  ];

  List<String> indexMenuArray = [
    "PRIMARY",
    "UNIQUE",
    "INDEX",
    "FULLTEXT",
    "SPATIAL"
  ];

  List<String> virtualityMenuArray = ["VIRTUAL", "STORED"];
  List<String> moveColumnTypes = [
    "AFTER",
    "First",
  ];
  List<String> mediaTypeMenuArray = [
    "image/png", "image/jpeg", "video/mp4"
  ];
  List<String> displayTransformationMenuArray = [
    "image/jpeg",
    "text/plain",
    "application/octedstream",
    "image/png",
    "text/octetstream"
  ];
  List<String> inputTransformationMenuArray = [
    "image/jpeg",
    "text/plain",
    "application/octedstream",
    "image/png",
    "text/octetstream"
  ];

  ValueNotifier<int> activeIndex = ValueNotifier(0);
  TabController? tabController;
  ScrollController tabBarController2 = ScrollController();

  late HomeBloc homeBloc;


  ValueNotifier<bool> isHoveredNotifier = ValueNotifier<bool>(false);

  final TextEditingController _searchController = TextEditingController();

  // Controller to manage tooltips
  final Map<int, JustTheController> _tooltipControllers = {};
  JustTheController? _activeTooltipController;

  // Method to get or create a tooltip controller for a given index
  JustTheController _getTooltipController(int index) {
    return _tooltipControllers.putIfAbsent(index, () => JustTheController());
  }

  var typeTooltipText = "selection type";
  String defaultTooltipText="For default values, please enter just a single value, without backslash escaping or quotes, using this format: a";
  String valueTooltipText = '''Please enter the values for transformation options using this format: 'a', 100, b, 'c'...
If you ever need to put a backslash ("\\") or a single quote ("'") amongst those values, precede it with a backslash (for example '\\xyz' or 'a\\'b').''';



  @override
  void initState() {
    super.initState();
    homeBloc= BlocProvider.of<HomeBloc>(context,listen: false);
    tabController =
        TabController(vsync: this, length: getTemplateTabsTitle().length);
  }

  List<Tab> getTemplateTabsTitle() {
    return [
      Tab(
        height: 31,
        child: ValueListenableBuilder<int>(
          valueListenable: activeIndex,
          builder: (context, activeIndex, child) {
            return RText(
              text: 'Query',
              style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                fontWeight: FontWeight.w600,
                color: activeIndex == 0
                    ? Theme.of(context).colorScheme.onPrimary
                    : Theme.of(context).secondaryHeaderColor
              ),
            );
          },
        ),
      ),
      Tab(
        height: 31,
        child: ValueListenableBuilder<int>(
          valueListenable: activeIndex,
          builder: (context, activeIndex, child) {
            return RText(
              text: 'Table',
              style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                fontWeight: FontWeight.w600,
                color: activeIndex == 1
                    ? Theme.of(context).colorScheme.onPrimary
                    : Theme.of(context).secondaryHeaderColor
              ),
            );
          },
        ),
      ),
    ];
  }

  void _handleTabSelection(TabController? tabController) {
    activeIndex.value = tabController!.index;
  }


  @override
  Widget build(BuildContext context) {
    tabController?.addListener(
          () {
        _handleTabSelection(tabController);
      },
    );
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
          appBar: NewDashboardAppbar(
            onCreateTable: (isCreatedTable) {
              isCreateTable.value = isCreatedTable;
            },
            onSearchController: (searchController,searchValue){
              _searchController.text = searchValue;
            },
          ),
          body: Container(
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
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              color: Theme.of(context).colorScheme.background,
                              width: selectionMax ? 0 : leftPanelWidth,
                              child: NewDashboardLeftPanel(
                                  onCreateTable: (isCreatedTable,node,tableType) {
                                    showDialog(
                                      barrierDismissible: false,
                                      context: context,
                                      builder: (BuildContext context) {
                                        return CreateTablePopup(
                                          node: node,
                                          tableType: tableType,
                                          onTap: (value) {},
                                        );
                                      },
                                    );
                                  },
                                  onTileTapped: (type, name, node, isCreatedTable) {
                                selectionLeftTileType.value = type!;
                                selectionLeftTileName.value = name!;
                                selectionSchema.value = node;
                                isCreateTable.value = isCreatedTable;
                              },
                                  searchController: _searchController,

                              ),
                            ),
                            SizedBox(
                              // Use SizedBox instead of Expanded
                                width: selectionMax
                                    ? MediaQuery.sizeOf(context).width
                                    : (MediaQuery.sizeOf(context).width -
                                    leftPanelWidth)
                                    .clamp(0, double.infinity),
                                child: ValueListenableBuilder<String>(
                                  valueListenable: selectionLeftTileName,
                                  builder: (context, _selectionLeftTileName, child) {
                                    return _bodyWidget(selectionMax);
                                  },
                                )),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          )),
    );
  }

  Widget _bodyWidget(bool selectionMax) {
    return Stack(
      children: [
        Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(context.read<ThemeBloc>().state.themeData== AppThemes.darkTheme ? "assets/icons/db_background_common.png" : "assets/icons/db_background_common.png",
                        fit: BoxFit.cover),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      switchInCurve: Curves.easeInOut,
                      switchOutCurve: Curves.easeInOut,
                      child: Builder(
                        builder: (context) {
                          return SchemaScreen(
                            onCreateTable: (isCreatedTable) {
                              isCreateTable.value = isCreatedTable;
                            },
                            onMaxTapped: (onMax) {
                              _selectionMax.value = onMax!;
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        Visibility(
          visible: !selectionMax,
          child: ValueListenableBuilder<double>(
            valueListenable: bottomPanelHeight,
            builder: (context, height, child) {
              WidgetsBinding.instance
                  .addPostFrameCallback((_) => updatePanelHeight());
              return Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Stack(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 3.0),
                              child: Container(
                                width: double.infinity,
                                height: height,
                                decoration: BoxDecoration(
                                  color: Theme.of(context).dividerColor,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _customTabView(context),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 35.0),
                              child: Container(
                                  width: double.infinity,
                                  height: height,
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).backgroundColor,
                                  ),
                                  child: Column(
                                    key: columnKey,
                                    children: [
                                      ValueListenableBuilder<int>(
                                        valueListenable: activeIndex,
                                        builder: (context, activeIndex, child) {
                                          return activeIndex == 0
                                              ? Expanded(
                                              child:
                                              NewdashboardCommonQuerySection())
                                              : Expanded(
                                              child: createCommonTable(
                                                isCreateTable: true,
                                              ));
                                        },
                                      ),
                                    ],
                                  )),
                            ),
                            GestureDetector(
                              onVerticalDragUpdate: (details) {
                                // Update height while dragging
                                double newHeight = bottomPanelHeight.value -
                                    details.primaryDelta!;
                                newHeight = newHeight.clamp(
                                    64,
                                    MediaQuery.sizeOf(context).height -
                                        200); // Min 100px, Max 500px
                                bottomPanelHeight.value = newHeight;
                              },
                              child: Align(
                                alignment: Alignment.topRight,
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 35.0),
                                  child: Container(
                                    width: 44,
                                    height: 6,
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).indicatorColor,
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  void updatePanelHeight() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final RenderBox? renderBox =
      columnKey.currentContext?.findRenderObject() as RenderBox?;
      if (renderBox != null) {
        double newHeight = renderBox.size.height;
        if (bottomPanelHeight.value != newHeight) {
          bottomPanelHeight.value =
              newHeight.clamp(64, MediaQuery.of(context).size.height - 200);
        }
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    tabController?.dispose();
  }

  Widget _customTabView(BuildContext context) {
    return DefaultTabController(
      length: tabController!.length,
      child: RTab(
        labelPadding: const EdgeInsets.only(left: 16.0, right: 0.0),
        listTabs: getTemplateTabsTitle(),
        tabController: tabController,
        scrollable: true,
        tabAlignment: TabAlignment.start,
        indicator: UnderlineTabIndicator(
          // Thin blue underline
          borderSide:
          BorderSide(width: 2.0, color: AppThemes.commonTabIndicatorColor,),
        ),
      ),
    );
  }





  Widget createCommonTable({required bool isCreateTable}) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).backgroundColor,
      ),
      constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height / 3), // Set a max height
      child: ScrollConfiguration(
        behavior: MyCustomScrollBehavior(),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          controller: _verticalColumnScrollController,
          child: ScrollConfiguration(
            behavior: MyCustomScrollBehavior(),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              controller: _horizontalColumnScrollController,
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BlocBuilder<HomeBloc, HomeState>(builder: (context, state) {
                      //int index=0;
                      int index=-1;
                      if(state.tableModelClassList.isNotEmpty){
                        if(state.selectedSchemaTableModel!=null){
                          index = state.tableModelClassList.indexWhere((element) => element.tableId == state.selectedSchemaTableModel!.tableId);
                          //if (index== -1) index = 0;
                        }
                      }

                      return  state.tableModelClassList.isEmpty || state.tableModelClassList==null || index==-1 ? SizedBox() :
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (int i = 0; i < state.tableModelClassList[index??0].columnModelClass.length; i++) ...[
                            Padding(
                              padding: EdgeInsets.only(left: 17.0, right: 17.0, top: 17, bottom: i ==state.tableModelClassList[index??0].columnModelClass.length-1?17:2),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      RText(
                                        text: "Name",
                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                          fontWeight: FontWeight.w400,
                                          color: Theme.of(context).colorScheme.onPrimary
                                        ),
                                      ),
                                      const SizedBox(height: 9),
                                      RInputText(
                                        labelText: '',
                                        controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnName)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[index??0].columnModelClass[i].columnName.length)),
                                        maxLines: 1,
                                        isEndContainerShow: true,
                                        height: 40,
                                        width: 120,
                                        textColor: Theme.of(context).colorScheme.onPrimary,
                                        contentPadding: const EdgeInsets.only(
                                            left: 4.0,
                                            top: 4.0,
                                            right: 4,
                                            bottom: 4),
                                        enabled: true,
                                        cursorColor: Theme.of(context).colorScheme.onPrimary,
                                        bgColor: ColorConstants.transparent,
                                        hintTextColor: Theme.of(context).hintColor,
                                        fontSize: 13,
                                        verticalGap: 14,
                                        cornerRadius: 4,
                                        hintTextString: "Name",
                                        borderWidth: 0,
                                        borderColor: Theme.of(context).dividerColor,
                                        focusColor: Theme.of(context).colorScheme.onPrimary,
                                        fontWeight: FontWeight.w500,
                                        inputType: InputType.Text,
                                        isDropDownShow: false,
                                        inputTextSuffixShow: false,
                                        onEditingComplete: () {},
                                        onValued: (val) {},
                                        onChange: (String value) async {
                                          ColumnModelClass newClass = state.tableModelClassList[index??0].columnModelClass[i].copyWith(columnName: value);
                                          BlocProvider.of<HomeBloc>(context).add(UpdateTableColumn(newClass));
                                        },
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 16,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          RText(
                                            text: "Type",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                          )
                                        ],
                                      ),
                                      const SizedBox(height: 9),
                                      PopupMenuButton<int>(
                                        tooltip: "",
                                        constraints: BoxConstraints.tightFor(width: 125,height: 200),
                                        offset: Offset(0.0, 45),
                                        padding: EdgeInsets.zero, // Remove default button padding
                                        onSelected: (int selectedIndex) {
                                          ColumnModelClass newClass = state.tableModelClassList[index??0]
                                              .columnModelClass[i]
                                              .copyWith(columnType: typeMenuArray[selectedIndex]);
                                          homeBloc.add(UpdateTableColumn(newClass));
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(typeMenuArray.length, (indexes) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: indexes,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior:customScrollConfigBeh(context),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        (typeMenuArray[indexes] ==
                                                            state.tableModelClassList[index??0].columnModelClass[i].columnType)?
                                                        Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                          child: RSVGIcon(
                                                            imageName: "tick",
                                                            imagePath: "svg",
                                                            height: 12.0,
                                                            width: 12.0,
                                                            color: Theme.of(context).colorScheme.onPrimary,
                                                          ),
                                                        )
                                                            : Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                        ),
                                                        SizedBox(width: 8.0,),
                                                        Text(
                                                          typeMenuArray[indexes],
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
                                          child: RInputText(
                                            readOnly: true,
                                            maxLines: 100,
                                            controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnType),
                                            labelText: '',
                                            isEndContainerShow: true,
                                            height: 40,
                                            width: 120,
                                            contentPadding: const EdgeInsets.only(
                                                left: 4.0, top: 4.0, right: 4, bottom: 4),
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
                                            suffixIcon: Padding(
                                              padding: EdgeInsets.only(left: 14.0, right: 8.0),
                                              child: InkWell(
                                                onTap:(){

                                                },
                                                child: RSVGIcon(
                                                  imageName: "arrow_down",
                                                  imagePath: "svg",
                                                  height: 16.0,
                                                  width: 16.0,
                                                  color: Theme.of(context).colorScheme.onPrimary,
                                                ),
                                              ),
                                            ),
                                            onChange: (val) {

                                            },
                                            onTab: (){

                                            },
                                          )
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 16,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          RText(
                                            text: "Length/Values",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(top:6.0,left: 7.0),
                                            child: InkWell(
                                              onHover: (hovered) {
                                                if (hovered) {
                                                  // Hide the previously active tooltip
                                                  if (_activeTooltipController != null && _activeTooltipController != _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}1"))) {
                                                    _activeTooltipController?.hideTooltip();
                                                  }
                                                  _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}1")).showTooltip();
                                                  _activeTooltipController = _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}1")); // Set the active tooltip controller
                                                } else {
                                                  // Hide the tooltip if the mouse is not hovering
                                                  _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}1")).hideTooltip();
                                                  if (_activeTooltipController == _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}1"))) {
                                                    _activeTooltipController = null; // Clear the active tooltip controller
                                                  }
                                                }
                                              },
                                              child: CommonToolTip(
                                                key: ValueKey('tooltip_length${state.tableModelClassList[index].columnModelClass[i].columnId}1'),
                                                controller: _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}1")),
                                                text: valueTooltipText,
                                                maxWidth: 200.0,
                                                child: RSVGIcon(
                                                    imageName: "information",
                                                    imagePath: "svg",
                                                    width: 12,
                                                    height: 12,
                                                    color: Theme.of(context).colorScheme.onPrimary
                                                ),
                                              ),
                                            )
                                          )
                                        ],
                                      ),
                                      const SizedBox(height: 9),
                                      RInputText(
                                        labelText: '',
                                        maxLines: 1,
                                        controller:TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnLength)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[index??0].columnModelClass[i].columnLength.length)),
                                        isEndContainerShow: true,
                                        height: 40,
                                        width: 120,
                                        textColor: Theme.of(context).colorScheme.onPrimary,
                                        cursorColor: Theme.of(context).colorScheme.onPrimary,
                                        bgColor: ColorConstants.transparent,
                                        hintTextColor: Theme.of(context).hintColor,
                                        borderColor: Theme.of(context).dividerColor,
                                        focusColor: Theme.of(context).colorScheme.onPrimary,
                                        contentPadding: const EdgeInsets.only(
                                            left: 4.0, top: 4.0, right: 4, bottom: 4),
                                        enabled: true,
                                        fontSize: 13,
                                        verticalGap: 14,
                                        cornerRadius: 4,
                                        hintTextString: "Length/Values",
                                        borderWidth: 0,
                                        fontWeight: FontWeight.w500,
                                        inputType: InputType.Text,
                                        isDropDownShow: false,
                                        inputTextSuffixShow: false,
                                        onEditingComplete: () {},
                                        onValued: (val) {},
                                        onChange: (String value) async {
                                          ColumnModelClass newClass = state.tableModelClassList[index??0].columnModelClass[i].copyWith(columnLength: value);
                                          BlocProvider.of<HomeBloc>(context).add(UpdateTableColumn(newClass));
                                        },
                                      )

                                    ],
                                  ),
                                  SizedBox(width: 16,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          RText(
                                            text: "Default",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(top:6.0,left: 7.0),
                                            child: InkWell(
                                              onHover: (hovered) {
                                                if (hovered) {
                                                  // Hide the previously active tooltip
                                                  if (_activeTooltipController != null && _activeTooltipController != _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}2"))) {
                                                    _activeTooltipController?.hideTooltip();
                                                  }
                                                  _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}2")).showTooltip();
                                                  _activeTooltipController = _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}2")); // Set the active tooltip controller
                                                } else {
                                                  // Hide the tooltip if the mouse is not hovering
                                                  _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}2")).hideTooltip();
                                                  if (_activeTooltipController == _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}2"))) {
                                                    _activeTooltipController = null; // Clear the active tooltip controller
                                                  }
                                                }
                                              },
                                              child: CommonToolTip(
                                                key: ValueKey('tooltip_default${state.tableModelClassList[index].columnModelClass[i].columnId}2'),
                                                controller: _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}2")),
                                                text: defaultTooltipText,
                                                maxWidth: 200.0,
                                                child: RSVGIcon(
                                                    imageName: "information",
                                                    imagePath: "svg",
                                                    width: 12,
                                                    height: 12,
                                                    color: Theme.of(context).colorScheme.onPrimary
                                                ),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      const SizedBox(height: 9),
                                      PopupMenuButton<int>(
                                        tooltip: "",
                                        constraints: BoxConstraints.tightFor(width: 125),
                                        offset: Offset(0.0, 45),
                                        padding: EdgeInsets.zero, // Remove default button padding
                                        onSelected: (int selectedIndex) {
                                          ColumnModelClass newClass = state.tableModelClassList[index??0]
                                              .columnModelClass[i]
                                              .copyWith(columnDefault: defaultMenuArray[selectedIndex]);
                                          homeBloc.add(UpdateTableColumn(newClass));
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(defaultMenuArray.length, (indexes) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: indexes,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior:customScrollConfigBeh(context),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                         (defaultMenuArray[indexes] ==
                                                            state.tableModelClassList[index??0].columnModelClass[i].columnDefault)?
                                                         Container(
                                                           height: 12.0,
                                                           width: 12.0,
                                                           child: RSVGIcon(
                                                             imageName: "tick",
                                                             imagePath: "svg",
                                                             height: 12.0,
                                                             width: 12.0,
                                                             color: Theme.of(context).colorScheme.onPrimary,
                                                           ),
                                                         )
                                                             : Container(
                                                           height: 12.0,
                                                           width: 12.0,
                                                         ),
                                                        SizedBox(width: 8.0,),
                                                        Text(
                                                          defaultMenuArray[indexes],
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
                                          child: RInputText(
                                            readOnly: true,
                                            maxLines: 100,
                                            controller: TextEditingController(
                                              text: state.tableModelClassList[index??0].columnModelClass[i].columnDefault,
                                            )..selection = TextSelection.fromPosition(
                                              TextPosition(
                                                offset: state.tableModelClassList[index??0].columnModelClass[i].columnDefault.length,
                                              ),
                                            ),
                                            labelText: '',
                                            isEndContainerShow: true,
                                            height: 40,
                                            width: 120,
                                            textColor: Theme.of(context).colorScheme.onPrimary,
                                            cursorColor: Theme.of(context).colorScheme.onPrimary,
                                            bgColor: ColorConstants.transparent,
                                            hintTextColor: Theme.of(context).hintColor,
                                            borderColor: Theme.of(context).dividerColor,
                                            focusColor: Theme.of(context).colorScheme.onPrimary,
                                            contentPadding: const EdgeInsets.all(4), // Reduce padding inside input
                                            enabled: true,
                                            fontSize: 13,
                                            verticalGap: 14,
                                            cornerRadius: 4,
                                            hintTextString: "",
                                            borderWidth: 0,
                                            fontWeight: FontWeight.w500,
                                            inputType: InputType.Text,
                                            isDropDownShow: false,
                                            inputTextSuffixShow: false,
                                            suffixIcon: Padding(
                                              padding: EdgeInsets.only(left: 14.0, right: 8.0),
                                              child: InkWell(
                                                onTap: () {},
                                                child: RSVGIcon(
                                                  imageName: "arrow_down",
                                                  imagePath: "svg",
                                                  height: 16.0,
                                                  width: 16.0,
                                                  color: Theme.of(context).colorScheme.onPrimary,
                                                ),
                                              ),
                                            ),
                                            onChange: (val) {},
                                            onTab: () {},
                                          ),
                                        ),
                                      ),

                                    ],
                                  ),
                                  SizedBox(width: 16,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          RText(
                                            text: "Collation",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 9),
                                      PopupMenuButton<int>(
                                        tooltip: "",
                                        constraints: BoxConstraints.tightFor(width: 125,height: 200),
                                        offset: Offset(0.0, 45),
                                        padding: EdgeInsets.zero, // Remove default button padding
                                        onSelected: (int selectedIndex) {
                                          ColumnModelClass newClass = state.tableModelClassList[index??0]
                                              .columnModelClass[i]
                                              .copyWith(columnCollation: collationTypes[selectedIndex]);
                                          homeBloc.add(UpdateTableColumn(newClass));
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(collationTypes.length, (indexes) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: indexes,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior:customScrollConfigBeh(context),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        (collationTypes[indexes] ==
                                                            state.tableModelClassList[index??0].columnModelClass[i].columnCollation)?
                                                        Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                          child: RSVGIcon(
                                                            imageName: "tick",
                                                            imagePath: "svg",
                                                            height: 12.0,
                                                            width: 12.0,
                                                            color: Theme.of(context).colorScheme.onPrimary,
                                                          ),
                                                        )
                                                            : Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                        ),
                                                        SizedBox(width: 8.0,),
                                                        Text(
                                                          collationTypes[indexes],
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
                                            child: RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnCollation),
                                              labelText: '',
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 120,
                                              textColor: Theme.of(context).colorScheme.onPrimary,
                                              cursorColor: Theme.of(context).colorScheme.onPrimary,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: Theme.of(context).hintColor,
                                              borderColor: Theme.of(context).dividerColor,
                                              focusColor: Theme.of(context).colorScheme.onPrimary,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              fontWeight: FontWeight.w500,
                                              inputType: InputType.Text,
                                              isDropDownShow: false,
                                              inputTextSuffixShow: false,
                                              suffixIcon: Padding(
                                                padding: EdgeInsets.only(left: 14.0, right: 8.0),
                                                child: InkWell(
                                                  onTap:(){},
                                                  child: RSVGIcon(
                                                    imageName: "arrow_down",
                                                    imagePath: "svg",
                                                    height: 16.0,
                                                    width: 16.0,
                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){},
                                            )
                                        ),
                                      ),

                                    ],
                                  ),
                                  SizedBox(width: 16,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          RText(
                                            text: "Attributes",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 9),
                                      PopupMenuButton<int>(
                                        tooltip: "",
                                        constraints: BoxConstraints.tightFor(width: 125),
                                        offset: Offset(0.0, 45),
                                        padding: EdgeInsets.zero, // Remove default button padding
                                        onSelected: (int selectedIndex) {
                                          ColumnModelClass newClass = state.tableModelClassList[index??0]
                                              .columnModelClass[i]
                                              .copyWith(columnAttributes: attributeMenuArray[selectedIndex]);
                                          homeBloc.add(UpdateTableColumn(newClass));
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(attributeMenuArray.length, (indexes) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: indexes,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior:customScrollConfigBeh(context),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        (attributeMenuArray[indexes] ==
                                                            state.tableModelClassList[index??0].columnModelClass[i].columnAttributes)?
                                                        Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                          child: RSVGIcon(
                                                            imageName: "tick",
                                                            imagePath: "svg",
                                                            height: 12.0,
                                                            width: 12.0,
                                                            color: Theme.of(context).colorScheme.onPrimary,
                                                          ),
                                                        )
                                                            : Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                        ),
                                                        SizedBox(width: 8.0,),
                                                        Text(
                                                          collationTypes[indexes],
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
                                            child: RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              labelText: '',
                                              controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnAttributes),
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 120,
                                              textColor: Theme.of(context).colorScheme.onPrimary,
                                              cursorColor: Theme.of(context).colorScheme.onPrimary,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: Theme.of(context).hintColor,
                                              borderColor: Theme.of(context).dividerColor,
                                              focusColor: Theme.of(context).colorScheme.onPrimary,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              fontWeight: FontWeight.w500,
                                              inputType: InputType.Text,
                                              isDropDownShow: false,
                                              inputTextSuffixShow: false,
                                              suffixIcon: Padding(
                                                padding: EdgeInsets.only(left: 14.0, right: 8.0),
                                                child: InkWell(
                                                  onTap:(){},
                                                  child: RSVGIcon(
                                                    imageName: "arrow_down",
                                                    imagePath: "svg",
                                                    height: 16.0,
                                                    width: 16.0,
                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){},
                                            )
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 16,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          RText(
                                            text: "Null",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 9),
                                      Padding(
                                        padding: const EdgeInsets.only(top:8.0),
                                        child: BlocBuilder<HomeBloc,HomeState>(
                                            builder: (context,state) {
                                              return RCheckBox(
                                                value: state.tableModelClassList[index??0].columnModelClass[i].columnNull, //  aiController.text.toLowerCase() == 'true',
                                                onChanged: (value) {
                                                  ColumnModelClass newClass = state.tableModelClassList[index??0].columnModelClass[i].copyWith(columnNull: value);
                                                  BlocProvider.of<HomeBloc>(context).add(UpdateTableColumn(newClass));
                                                },
                                                width: 20,
                                                height: 20,
                                                border: true,
                                                selectionColor: Theme.of(context).dividerColor,
                                                unSelectionBorderColor: Theme.of(context).dividerColor,
                                                selectionTickColor:Theme.of(context).colorScheme.onPrimary,
                                              );
                                            }
                                        ),
                                      )
                                    ],
                                  ),
                                  SizedBox(width: 16,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          RText(
                                            text: "Index",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 9),
                                      PopupMenuButton<int>(
                                        tooltip: "",
                                        constraints: BoxConstraints.tightFor(width: 125),
                                        offset: Offset(0.0, 45),
                                        padding: EdgeInsets.zero, // Remove default button padding
                                        onSelected: (int selectedIndex) {
                                          ColumnModelClass newClass = state.tableModelClassList[index??0]
                                              .columnModelClass[i]
                                              .copyWith(columnIndex: indexMenuArray[selectedIndex]);
                                          homeBloc.add(UpdateTableColumn(newClass));
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(indexMenuArray.length, (indexes) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: indexes,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior:customScrollConfigBeh(context),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        (indexMenuArray[indexes] ==
                                                            state.tableModelClassList[index??0].columnModelClass[i].columnIndex)?
                                                        Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                          child: RSVGIcon(
                                                            imageName: "tick",
                                                            imagePath: "svg",
                                                            height: 12.0,
                                                            width: 12.0,
                                                            color: Theme.of(context).colorScheme.onPrimary,
                                                          ),
                                                        )
                                                            : Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                        ),
                                                        SizedBox(width: 8.0,),
                                                        Text(
                                                          indexMenuArray[indexes],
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
                                            child: RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              labelText: '',
                                              controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnIndex),
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 120,
                                              textColor: Theme.of(context).colorScheme.onPrimary,
                                              cursorColor: Theme.of(context).colorScheme.onPrimary,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: Theme.of(context).hintColor,
                                              borderColor: Theme.of(context).dividerColor,
                                              focusColor: Theme.of(context).colorScheme.onPrimary,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              fontWeight: FontWeight.w500,
                                              inputType: InputType.Text,
                                              isDropDownShow: false,
                                              inputTextSuffixShow: false,
                                              suffixIcon: Padding(
                                                padding: EdgeInsets.only(left: 14.0, right: 8.0),
                                                child: InkWell(
                                                  onTap:(){},
                                                  child: RSVGIcon(
                                                    imageName: "arrow_down",
                                                    imagePath: "svg",
                                                    height: 16.0,
                                                    width: 16.0,
                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){},
                                            )
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 16,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          RText(
                                            text: "A_I",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 9),
                                      Padding(
                                        padding: const EdgeInsets.only(top:8.0),
                                        child: BlocBuilder<HomeBloc,HomeState>(
                                          builder: (context,state) {
                                            return RCheckBox(
                                              value: state.tableModelClassList[index??0].columnModelClass[i].columnAI, //  aiController.text.toLowerCase() == 'true',
                                              onChanged: (value) {
                                                ColumnModelClass newClass = state.tableModelClassList[index??0].columnModelClass[i].copyWith(columnAI: value);
                                                BlocProvider.of<HomeBloc>(context).add(UpdateTableColumn(newClass));
                                              },
                                              width: 20,
                                              height: 20,
                                              border: true,
                                              selectionColor: Theme.of(context).dividerColor,
                                              unSelectionBorderColor: Theme.of(context).dividerColor,
                                              selectionTickColor:Theme.of(context).colorScheme.onPrimary,
                                            );
                                          }
                                        ),
                                      )
                                    ],
                                  ),
                                  SizedBox(width: 16,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      RText(
                                        text: "Comment",
                                        style: TextStyleTypography.typoNormalStyle14.copyWith(
                                          fontWeight: FontWeight.w400,
                                            color: Theme.of(context).colorScheme.onPrimary
                                        ),
                                      ),
                                      const SizedBox(height: 9),
                                      RInputText(
                                        labelText: '',
                                        controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnComment)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[index??0].columnModelClass[i].columnComment.length)),
                                        maxLines: 1,
                                        isEndContainerShow: true,
                                        height: 40,
                                        width: 349,
                                        textColor: Theme.of(context).colorScheme.onPrimary,
                                        cursorColor: Theme.of(context).colorScheme.onPrimary,
                                        bgColor: ColorConstants.transparent,
                                        hintTextColor: Theme.of(context).hintColor,
                                        borderColor: Theme.of(context).dividerColor,
                                        focusColor: Theme.of(context).colorScheme.onPrimary,
                                        contentPadding: const EdgeInsets.only(
                                            left: 4.0, top: 4.0, right: 4, bottom: 4),
                                        enabled: true,
                                        fontSize: 13,
                                        verticalGap: 14,
                                        cornerRadius: 4,
                                        hintTextString: "Comment",
                                        borderWidth: 0,
                                        fontWeight: FontWeight.w500,
                                        inputType: InputType.Text,
                                        isDropDownShow: false,
                                        inputTextSuffixShow: false,
                                        onEditingComplete: () {},
                                        onValued: (val) {},
                                        onChange: (String value) async {
                                          ColumnModelClass newClass = state.tableModelClassList[index??0].columnModelClass[i].copyWith(columnComment: value);
                                          BlocProvider.of<HomeBloc>(context).add(UpdateTableColumn(newClass));
                                        },
                                      )
                                    ],
                                  ),
                                  SizedBox(width: 16,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          RText(
                                            text: "Virtuality",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 9),
                                      PopupMenuButton<int>(
                                        tooltip: "",
                                        constraints: BoxConstraints.tightFor(width: 125),
                                        offset: Offset(0.0, 45),
                                        padding: EdgeInsets.zero, // Remove default button padding
                                        onSelected: (int selectedIndex) {
                                          ColumnModelClass newClass = state.tableModelClassList[index??0]
                                              .columnModelClass[i]
                                              .copyWith(columnVirtuality: virtualityMenuArray[selectedIndex]);
                                          homeBloc.add(UpdateTableColumn(newClass));
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(virtualityMenuArray.length, (indexes) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: indexes,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior:customScrollConfigBeh(context),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        (virtualityMenuArray[indexes] ==
                                                            state.tableModelClassList[index??0].columnModelClass[i].columnVirtuality)?
                                                        Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                          child: RSVGIcon(
                                                            imageName: "tick",
                                                            imagePath: "svg",
                                                            height: 12.0,
                                                            width: 12.0,
                                                            color: Theme.of(context).colorScheme.onPrimary,
                                                          ),
                                                        )
                                                            : Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                        ),
                                                        SizedBox(width: 8.0,),
                                                        Text(
                                                          virtualityMenuArray[indexes],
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
                                            child: RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              labelText: '',
                                              controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnVirtuality),
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 120,
                                              textColor: Theme.of(context).colorScheme.onPrimary,
                                              cursorColor: Theme.of(context).colorScheme.onPrimary,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: Theme.of(context).hintColor,
                                              borderColor: Theme.of(context).dividerColor,
                                              focusColor: Theme.of(context).colorScheme.onPrimary,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              fontWeight: FontWeight.w500,
                                              inputType: InputType.Text,
                                              isDropDownShow: false,
                                              inputTextSuffixShow: false,
                                              suffixIcon: Padding(
                                                padding: EdgeInsets.only(left: 14.0, right: 8.0),
                                                child: InkWell(
                                                  onTap:(){},
                                                  child: RSVGIcon(
                                                    imageName: "arrow_down",
                                                    imagePath: "svg",
                                                    height: 16.0,
                                                    width: 16.0,
                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){},
                                            )
                                        ),
                                      ),

                                    ],
                                  ),
                                  SizedBox(width: 16,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          RText(
                                            text: "Move Column",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 9),
                                      PopupMenuButton<int>(
                                        tooltip: "",
                                        constraints: BoxConstraints.tightFor(width: 125),
                                        offset: Offset(0.0, 45),
                                        padding: EdgeInsets.zero, // Remove default button padding
                                        onSelected: (int selectedIndex) {
                                          ColumnModelClass newClass = state.tableModelClassList[index??0]
                                              .columnModelClass[i]
                                              .copyWith(columnMoveType: moveColumnTypes[selectedIndex]);
                                          homeBloc.add(UpdateTableColumn(newClass));
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(moveColumnTypes.length, (indexes) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: indexes,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior:customScrollConfigBeh(context),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        (moveColumnTypes[indexes] ==
                                                            state.tableModelClassList[index??0].columnModelClass[i].columnMoveType)?
                                                        Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                          child: RSVGIcon(
                                                            imageName: "tick",
                                                            imagePath: "svg",
                                                            height: 12.0,
                                                            width: 12.0,
                                                            color: Theme.of(context).colorScheme.onPrimary,
                                                          ),
                                                        )
                                                            : Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                        ),
                                                        SizedBox(width: 8.0,),
                                                        Text(
                                                          moveColumnTypes[indexes],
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
                                            child:  RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              labelText: '',
                                              controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnMoveType),
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 120,
                                              textColor: Theme.of(context).colorScheme.onPrimary,
                                              cursorColor: Theme.of(context).colorScheme.onPrimary,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: Theme.of(context).hintColor,
                                              borderColor: Theme.of(context).dividerColor,
                                              focusColor: Theme.of(context).colorScheme.onPrimary,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              fontWeight: FontWeight.w500,
                                              inputType: InputType.Text,
                                              isDropDownShow: false,
                                              inputTextSuffixShow: false,
                                              suffixIcon: Padding(
                                                padding: EdgeInsets.only(left: 14.0, right: 8.0),
                                                child: InkWell(
                                                  onTap:(){},
                                                  child: RSVGIcon(
                                                    imageName: "arrow_down",
                                                    imagePath: "svg",
                                                    height: 16.0,
                                                    width: 16.0,
                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){},
                                            )
                                        ),
                                      ),

                                    ],
                                  ),
                                  SizedBox(width: 16,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          RText(
                                            text: "Media Type",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 9),
                                      PopupMenuButton<int>(
                                        tooltip: "",
                                        constraints: BoxConstraints.tightFor(width: 125),
                                        offset: Offset(0.0, 45),
                                        padding: EdgeInsets.zero, // Remove default button padding
                                        onSelected: (int selectedIndex) {
                                          ColumnModelClass newClass = state.tableModelClassList[index??0]
                                              .columnModelClass[i]
                                              .copyWith(columnMediaType: mediaTypeMenuArray[selectedIndex]);
                                          homeBloc.add(UpdateTableColumn(newClass));
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(mediaTypeMenuArray.length, (indexes) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: indexes,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior:customScrollConfigBeh(context),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        (mediaTypeMenuArray[indexes] ==
                                                            state.tableModelClassList[index??0].columnModelClass[i].columnMediaType)?
                                                        Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                          child: RSVGIcon(
                                                            imageName: "tick",
                                                            imagePath: "svg",
                                                            height: 12.0,
                                                            width: 12.0,
                                                            color: Theme.of(context).colorScheme.onPrimary,
                                                          ),
                                                        )
                                                            : Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                        ),
                                                        SizedBox(width: 8.0,),
                                                        Text(
                                                          mediaTypeMenuArray[indexes],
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
                                            child:RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              labelText: '',
                                              controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnMediaType),
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 120,
                                              textColor: Theme.of(context).colorScheme.onPrimary,
                                              cursorColor: Theme.of(context).colorScheme.onPrimary,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: Theme.of(context).hintColor,
                                              borderColor: Theme.of(context).dividerColor,
                                              focusColor: Theme.of(context).colorScheme.onPrimary,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              fontWeight: FontWeight.w500,
                                              inputType: InputType.Text,
                                              isDropDownShow: false,
                                              inputTextSuffixShow: false,
                                              suffixIcon: Padding(
                                                padding: EdgeInsets.only(left: 14.0, right: 8.0),
                                                child: InkWell(
                                                  onTap:(){},
                                                  child: RSVGIcon(
                                                    imageName: "arrow_down",
                                                    imagePath: "svg",
                                                    height: 16.0,
                                                    width: 16.0,
                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){},
                                            )
                                        ),
                                      ),

                                    ],
                                  ),
                                  SizedBox(width: 16,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          RText(
                                            text: "Browser display transformation",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 9),
                                      PopupMenuButton<int>(
                                        tooltip: "",
                                        constraints: BoxConstraints.tightFor(width: 218),
                                        offset: Offset(0.0, 45),
                                        padding: EdgeInsets.zero, // Remove default button padding
                                        onSelected: (int selectedIndex) {
                                          ColumnModelClass newClass = state.tableModelClassList[index??0]
                                              .columnModelClass[i]
                                              .copyWith(columnDisplayTransformation: displayTransformationMenuArray[selectedIndex]);
                                          homeBloc.add(UpdateTableColumn(newClass));
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(displayTransformationMenuArray.length, (indexes) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: indexes,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior:customScrollConfigBeh(context),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        (displayTransformationMenuArray[indexes] ==
                                                            state.tableModelClassList[index??0].columnModelClass[i].columnDisplayTransformation)?
                                                        Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                          child: RSVGIcon(
                                                            imageName: "tick",
                                                            imagePath: "svg",
                                                            height: 12.0,
                                                            width: 12.0,
                                                            color: Theme.of(context).colorScheme.onPrimary,
                                                          ),
                                                        )
                                                            : Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                        ),
                                                        SizedBox(width: 8.0,),
                                                        Text(
                                                          displayTransformationMenuArray[indexes],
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
                                            child:RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              labelText: '',
                                              controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnDisplayTransformation),
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 213,
                                              textColor: Theme.of(context).colorScheme.onPrimary,
                                              cursorColor: Theme.of(context).colorScheme.onPrimary,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: Theme.of(context).hintColor,
                                              borderColor: Theme.of(context).dividerColor,
                                              focusColor: Theme.of(context).colorScheme.onPrimary,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              fontWeight: FontWeight.w500,
                                              inputType: InputType.Text,
                                              isDropDownShow: false,
                                              inputTextSuffixShow: false,
                                              suffixIcon: Padding(
                                                padding: EdgeInsets.only(left: 14.0, right: 8.0),
                                                child: InkWell(
                                                  onTap:(){},
                                                  child: RSVGIcon(
                                                    imageName: "arrow_down",
                                                    imagePath: "svg",
                                                    height: 16.0,
                                                    width: 16.0,
                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){},
                                            )
                                        ),
                                      ),

                                    ],
                                  ),
                                  SizedBox(width: 16,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          RText(
                                            text: "Browser display transformation options",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(top:6.0,left: 7.0),
                                            child: InkWell(
                                              onHover: (hovered) {
                                                if (hovered) {
                                                  // Hide the previously active tooltip
                                                  if (_activeTooltipController != null && _activeTooltipController != _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}3"))) {
                                                    _activeTooltipController?.hideTooltip();
                                                  }
                                                  _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}3")).showTooltip();
                                                  _activeTooltipController = _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}3")); // Set the active tooltip controller
                                                } else {
                                                  // Hide the tooltip if the mouse is not hovering
                                                  _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}3")).hideTooltip();
                                                  if (_activeTooltipController == _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}3"))) {
                                                    _activeTooltipController = null; // Clear the active tooltip controller
                                                  }
                                                }
                                              },
                                              child: CommonToolTip(
                                                key: ValueKey('tooltip_display_option${state.tableModelClassList[index].columnModelClass[i].columnId}3'),
                                                controller: _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}3")),
                                                text: valueTooltipText,
                                                maxWidth: 200.0,
                                                child: RSVGIcon(
                                                    imageName: "information",
                                                    imagePath: "svg",
                                                    width: 12,
                                                    height: 12,
                                                    color: Theme.of(context).colorScheme.onPrimary
                                                ),
                                              ),
                                            )
                                          )
                                        ],
                                      ),
                                      const SizedBox(height: 9),
                                      RInputText(
                                        labelText: '',
                                        controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnDisplayTransformationOption)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[index??0].columnModelClass[i].columnDisplayTransformationOption.length)),
                                        maxLines: 1,
                                        isEndContainerShow: true,
                                        height: 40,
                                        width: 282,
                                        textColor: Theme.of(context).colorScheme.onPrimary,
                                        cursorColor: Theme.of(context).colorScheme.onPrimary,
                                        bgColor: ColorConstants.transparent,
                                        hintTextColor: Theme.of(context).hintColor,
                                        borderColor: Theme.of(context).dividerColor,
                                        focusColor: Theme.of(context).colorScheme.onPrimary,
                                        contentPadding: const EdgeInsets.only(
                                            left: 4.0, top: 4.0, right: 4, bottom: 4),
                                        enabled: true,
                                        fontSize: 13,
                                        verticalGap: 14,
                                        cornerRadius: 4,
                                        hintTextString: "",
                                        borderWidth: 0,
                                        fontWeight: FontWeight.w500,
                                        inputType: InputType.Text,
                                        isDropDownShow: false,
                                        inputTextSuffixShow: false,
                                        onEditingComplete: () {},
                                        onValued: (val) {},
                                        onChange: (String value) async {
                                          ColumnModelClass newClass = state.tableModelClassList[index??0].columnModelClass[i].copyWith(columnDisplayTransformationOption: value);
                                          BlocProvider.of<HomeBloc>(context).add(UpdateTableColumn(newClass));
                                        },
                                      )
                                    ],
                                  ),
                                  SizedBox(width: 16,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          RText(
                                            text: "Input transformation",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 9),
                                      PopupMenuButton<int>(
                                        tooltip: "",
                                        constraints: BoxConstraints.tightFor(width: 140),
                                        offset: Offset(0.0, 45),
                                        padding: EdgeInsets.zero, // Remove default button padding
                                        onSelected: (int selectedIndex) {
                                          ColumnModelClass newClass = state.tableModelClassList[index??0]
                                              .columnModelClass[i]
                                              .copyWith(columnInputTransformation: inputTransformationMenuArray[selectedIndex]);
                                          homeBloc.add(UpdateTableColumn(newClass));
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(inputTransformationMenuArray.length, (indexes) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: indexes,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior:customScrollConfigBeh(context),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        (inputTransformationMenuArray[indexes] ==
                                                            state.tableModelClassList[index??0].columnModelClass[i].columnInputTransformation)?
                                                        Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                          child: RSVGIcon(
                                                            imageName: "tick",
                                                            imagePath: "svg",
                                                            height: 12.0,
                                                            width: 12.0,
                                                            color: Theme.of(context).colorScheme.onPrimary,
                                                          ),
                                                        )
                                                            : Container(
                                                          height: 12.0,
                                                          width: 12.0,
                                                        ),
                                                        SizedBox(width: 8.0,),
                                                        Text(
                                                          inputTransformationMenuArray[indexes],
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
                                            child:RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              labelText: '',
                                              controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnInputTransformation),
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 135,
                                              textColor: Theme.of(context).colorScheme.onPrimary,
                                              cursorColor: Theme.of(context).colorScheme.onPrimary,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: Theme.of(context).hintColor,
                                              borderColor: Theme.of(context).dividerColor,
                                              focusColor: Theme.of(context).colorScheme.onPrimary,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              fontWeight: FontWeight.w500,
                                              inputType: InputType.Text,
                                              isDropDownShow: false,
                                              inputTextSuffixShow: false,
                                              suffixIcon: Padding(
                                                padding: EdgeInsets.only(left: 14.0, right: 8.0),
                                                child: InkWell(
                                                  onTap:(){},
                                                  child: RSVGIcon(
                                                    imageName: "arrow_down",
                                                    imagePath: "svg",
                                                    height: 16.0,
                                                    width: 16.0,
                                                    color: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){},
                                            )
                                        ),
                                      ),

                                    ],
                                  ),
                                  SizedBox(width: 16,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          RText(
                                            text: "Input transformation options",
                                            style: TextStyleTypography.typoNormalStyle14.copyWith(
                                              fontWeight: FontWeight.w400,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(top:6.0,left: 7.0),
                                            child: InkWell(
                                              onHover: (hovered) {
                                                if (hovered) {
                                                  // Hide the previously active tooltip
                                                  if (_activeTooltipController != null && _activeTooltipController != _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}4"))) {
                                                    _activeTooltipController?.hideTooltip();
                                                  }
                                                  _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}4")).showTooltip();
                                                  _activeTooltipController = _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}4")); // Set the active tooltip controller
                                                } else {
                                                  // Hide the tooltip if the mouse is not hovering
                                                  _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}4")).hideTooltip();
                                                  if (_activeTooltipController == _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}4"))) {
                                                    _activeTooltipController = null; // Clear the active tooltip controller
                                                  }
                                                }
                                              },
                                              child: CommonToolTip(
                                                key: ValueKey('tooltip_input_option${state.tableModelClassList[index].columnModelClass[i].columnId}4'),
                                                controller: _getTooltipController(int.parse("${state.tableModelClassList[index].columnModelClass[i].columnId}4")),
                                                text: valueTooltipText,
                                                maxWidth: 200.0,
                                                child: RSVGIcon(
                                                    imageName: "information",
                                                    imagePath: "svg",
                                                    width: 12,
                                                    height: 12,
                                                    color: Theme.of(context).colorScheme.onPrimary
                                                ),
                                              ),
                                            )
                                          )
                                        ],
                                      ),
                                      const SizedBox(height: 9),
                                      RInputText(
                                        labelText: '',
                                        controller: TextEditingController(text: state.tableModelClassList[index??0].columnModelClass[i].columnInputTransformationOption)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[index??0].columnModelClass[i].columnInputTransformationOption.length)),
                                        maxLines: 1,
                                        isEndContainerShow: true,
                                        height: 40,
                                        width: 216,
                                        textColor: Theme.of(context).colorScheme.onPrimary,
                                        cursorColor: Theme.of(context).colorScheme.onPrimary,
                                        bgColor: ColorConstants.transparent,
                                        hintTextColor: Theme.of(context).hintColor,
                                        borderColor: Theme.of(context).dividerColor,
                                        focusColor: Theme.of(context).colorScheme.onPrimary,
                                        contentPadding: const EdgeInsets.only(
                                            left: 4.0, top: 4.0, right: 4, bottom: 4),
                                        enabled: true,
                                        fontSize: 13,
                                        verticalGap: 14,
                                        cornerRadius: 4,
                                        hintTextString: "",
                                        borderWidth: 0,
                                        fontWeight: FontWeight.w500,
                                        inputType: InputType.Text,
                                        isDropDownShow: false,
                                        inputTextSuffixShow: false,
                                        onEditingComplete: () {},
                                        onValued: (val) {},
                                        onChange: (String value) async {
                                          ColumnModelClass newClass = state.tableModelClassList[index??0].columnModelClass[i].copyWith(columnInputTransformationOption: value);
                                          BlocProvider.of<HomeBloc>(context).add(UpdateTableColumn(newClass));
                                        },
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            )
                          ],
                        ],
                      );
                    }),
                  ]),
            ),
          ),
        ),
      ),
    );
  }



}
