import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/common_screen/create_database_popup.dart';
import 'package:quick_diagram/home/common_screen/create_table_popup.dart';
import 'package:quick_diagram/home/common_screen/schema_screen.dart';
import 'package:quick_diagram/home/editor_dashboard/create_table_common_view.dart';
import 'package:quick_diagram/home/editor_dashboard/new_dashboard_appbar.dart';
import 'package:quick_diagram/home/editor_dashboard/new_dashboard_bottombar.dart';
import 'package:quick_diagram/home/editor_dashboard/new_dashboard_common_browser_view.dart';
import 'package:quick_diagram/home/editor_dashboard/new_dashboard_common_data_view.dart';
import 'package:quick_diagram/home/editor_dashboard/new_dashboard_common_query_section.dart';
import 'package:quick_diagram/home/editor_dashboard/new_dashboard_common_table.dart';
import 'package:quick_diagram/home/editor_dashboard/new_dashboard_left_panel.dart';
import 'package:quick_diagram/home/editor_dashboard/new_dashboard_structure_view.dart';
import 'package:quick_diagram/home/editor_dashboard/new_dashboard_structure_view1.dart';
import 'package:quick_diagram/home/model/tab_index_data.dart';
import 'package:quick_diagram/home/model/table_model_class.dart';
import 'package:quick_diagram/home/theme/bloc/bloc.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/r_widget/r_container.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_tabbar.dart';
import 'package:quick_diagram/r_widget/r_text.dart';


class NewDashboard extends StatefulWidget {
  const NewDashboard({super.key});

  @override
  State<NewDashboard> createState() => _NewDashboardState();
}

class _NewDashboardState extends State<NewDashboard>
    with TickerProviderStateMixin {
  ValueNotifier<bool> _selectionMax = ValueNotifier<bool>(false);
  final GlobalKey columnKey = GlobalKey();
  final GlobalKey leftPanelRowsKey = GlobalKey();
  ValueNotifier<double> bottomPanelHeight = ValueNotifier<double>(200);
  ValueNotifier<bool> _isBottomPanel = ValueNotifier<bool>(false);
  double rightPanelWidth = 300;
  double appbarSize = 74;
  ValueNotifier<String> selectionLeftTileType = ValueNotifier<String>("");
  ValueNotifier<String> selectionLeftTileName = ValueNotifier<String>("");
  ValueNotifier<TableModelClass?> selectionSchema =
  ValueNotifier<TableModelClass?>(null);
  ValueNotifier<TabIndexData> activeIndex = ValueNotifier(TabIndexData(0,""));
  TabController? tabController;
  late HomeBloc homeBloc;
  ValueNotifier<bool> isHoveredNotifier = ValueNotifier<bool>(false);
  final TextEditingController _searchController = TextEditingController();



  @override
  void initState() {
    super.initState();
    homeBloc= BlocProvider.of<HomeBloc>(context,listen: false);
    homeBloc.add(DatabaseListEvent(params: const {}));
    tabController =
        TabController(vsync: this, length: getTemplateTabsTitle().length);
    tabController?.addListener(
          () {
        if (tabController!.indexIsChanging) return;
        _handleTabSelection(tabController);
      },
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final screenHeight = MediaQuery.of(context).size.height;
      bottomPanelHeight.value = screenHeight - 200;
    });
  }

  List<Tab> getTemplateTabsTitle() {
    return [
      Tab(
        height: 31,
        child: ValueListenableBuilder<TabIndexData>(
          valueListenable: activeIndex,
          builder: (context, activeIndex, child) {
            return Row(
              children: [
                RSVGIcon(
                    imageName: "browser",
                    imagePath: "svg",
                    height: 14.0,
                    width: 14.0,
                    color: activeIndex.index ==0
                        ? Theme.of(context).colorScheme.onPrimary
                        : Theme.of(context).secondaryHeaderColor
                ),
                SizedBox(width: 5.0,),
                RText(
                  text: 'Browse',
                  style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                      fontWeight: FontWeight.w600,
                      color: activeIndex.index == 0
                          ? Theme.of(context).colorScheme.onPrimary
                          : Theme.of(context).secondaryHeaderColor
                  ),
                ),
              ],
            );
          },
        ),
      ),
      Tab(
        height: 31,
        child: ValueListenableBuilder<TabIndexData>(
          valueListenable: activeIndex,
          builder: (context, activeIndex, child) {
            return Row(
              children: [
                RSVGIcon(
                    imageName: "table",
                    imagePath: "svg",
                    height: 14.0,
                    width: 14.0,
                    color: activeIndex.index ==1
                        ? Theme.of(context).colorScheme.onPrimary
                        : Theme.of(context).secondaryHeaderColor
                ),
                SizedBox(width: 5.0,),
                RText(
                  text: 'Table',
                  style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                      fontWeight: FontWeight.w600,
                      color: activeIndex.index ==1
                          ? Theme.of(context).colorScheme.onPrimary
                          : Theme.of(context).secondaryHeaderColor
                  ),
                ),
              ],
            );
          },
        ),
      ),
      Tab(
        height: 31,
        child: ValueListenableBuilder<TabIndexData>(
          valueListenable: activeIndex,
          builder: (context, activeIndex, child) {
            return Row(
              children: [
                RSVGIcon(
                    imageName: "structure",
                    imagePath: "svg",
                    height: 13.0,
                    width: 13.0,
                    color: activeIndex.index ==2
                        ? Theme.of(context).colorScheme.onPrimary
                        : Theme.of(context).secondaryHeaderColor
                ),
                SizedBox(width: 5.0,),
                RText(
                  text: 'Structure',
                  style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                      fontWeight: FontWeight.w600,
                      color: activeIndex.index ==2
                          ? Theme.of(context).colorScheme.onPrimary
                          : Theme.of(context).secondaryHeaderColor
                  ),
                ),
              ],
            );
          },
        ),
      ),
      Tab(
        height: 31,
        child: ValueListenableBuilder<TabIndexData>(
          valueListenable: activeIndex,
          builder: (context, activeIndex, child) {
            return Row(
              children: [
                RSVGIcon(
                    imageName: "sql",
                    imagePath: "svg",
                    height: 13.0,
                    width: 13.0,
                    color: activeIndex.index ==3
                        ? Theme.of(context).colorScheme.onPrimary
                        : Theme.of(context).secondaryHeaderColor
                ),
                SizedBox(width: 5.0,),
                RText(
                  text: 'SQL',
                  style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                      fontWeight: FontWeight.w600,
                      color: activeIndex.index ==3
                          ? Theme.of(context).colorScheme.onPrimary
                          : Theme.of(context).secondaryHeaderColor
                  ),
                ),
              ],
            );
          },
        ),
      ),
      Tab(
        height: 31,
        child: ValueListenableBuilder<TabIndexData>(
          valueListenable: activeIndex,
          builder: (context, activeIndex, child) {
            return Row(
              children: [
                RSVGIcon(
                    imageName: "search2",
                    imagePath: "svg",
                    height: 13.0,
                    width: 13.0,
                    color: activeIndex.index ==4
                        ? Theme.of(context).colorScheme.onPrimary
                        : Theme.of(context).secondaryHeaderColor
                ),
                SizedBox(width: 5.0,),
                RText(
                  text: 'Search',
                  style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                      fontWeight: FontWeight.w600,
                      color: activeIndex.index ==4
                          ? Theme.of(context).colorScheme.onPrimary
                          : Theme.of(context).secondaryHeaderColor
                  ),
                ),
              ],
            );
          },
        ),
      ),
      Tab(
        height: 31,
        child: ValueListenableBuilder<TabIndexData>(
          valueListenable: activeIndex,
          builder: (context, activeIndex, child) {
            return Row(
              children: [
                RSVGIcon(
                    imageName: "insert",
                    imagePath: "svg",
                    height: 13.0,
                    width: 13.0,
                    color: activeIndex.index ==5
                        ? Theme.of(context).colorScheme.onPrimary
                        : Theme.of(context).secondaryHeaderColor
                ),
                SizedBox(width: 5.0,),
                RText(
                  text: 'Insert',
                  style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                      fontWeight: FontWeight.w600,
                      color: activeIndex.index ==5
                          ? Theme.of(context).colorScheme.onPrimary
                          : Theme.of(context).secondaryHeaderColor
                  ),
                ),
              ],
            );
          },
        ),
      ),
      Tab(
        height: 31,
        child: ValueListenableBuilder<TabIndexData>(
          valueListenable: activeIndex,
          builder: (context, activeIndex, child) {
            return Row(
              children: [
                RSVGIcon(
                    imageName: "export",
                    imagePath: "svg",
                    height: 13.0,
                    width: 13.0,
                    color: activeIndex.index ==6
                        ? Theme.of(context).colorScheme.onPrimary
                        : Theme.of(context).secondaryHeaderColor
                ),
                SizedBox(width: 5.0,),
                RText(
                  text: 'Export',
                  style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                      fontWeight: FontWeight.w600,
                      color: activeIndex.index ==6
                          ? Theme.of(context).colorScheme.onPrimary
                          : Theme.of(context).secondaryHeaderColor
                  ),
                ),
              ],
            );
          },
        ),
      ),
      Tab(
        height: 31,
        child: ValueListenableBuilder<TabIndexData>(
          valueListenable: activeIndex,
          builder: (context, activeIndex, child) {
            return Row(
              children: [
                RSVGIcon(
                    imageName: "import",
                    imagePath: "svg",
                    height: 14.0,
                    width: 14.0,
                    color: activeIndex.index ==7
                        ? Theme.of(context).colorScheme.onPrimary
                        : Theme.of(context).secondaryHeaderColor
                ),
                SizedBox(width: 5.0,),
                RText(
                  text: 'Import',
                  style: TextStyleTypography.typoSemiBoldStyle14.copyWith(
                      fontWeight: FontWeight.w600,
                      color: activeIndex.index ==7
                          ? Theme.of(context).colorScheme.onPrimary
                          : Theme.of(context).secondaryHeaderColor
                  ),
                ),
              ],
            );
          },
        ),
      ),

    ];
  }

  void _handleTabSelection(TabController? tabController) {
    print("activeIndex.value.label::${activeIndex.value.label}");
    if(tabController!.index==2 && activeIndex.value.label=="Edit"){
      activeIndex.value = TabIndexData(2, "Edit");
    }
    else{
      activeIndex.value = TabIndexData(tabController.index,"");
    }
    editQueryStatus.value=false;
    if(tabController.index==0){
      homeBloc.add(
        BrowseDataEvent(params: {
          "inputData": {
            "db_name": dbName,
            "table_name": tableName,
            "table_id": tableId,
            "limit": "50",
            "page": "1",
            "custom_query": QueryConstants.queryController.text,
          }
        }),
      );
    }
    else if(tabController.index==2){
      homeBloc.add(
        StructureListEvent(params: {
          "inputData": {
            "db_name": dbName,
            "table_name": tableName,
            "table_id": tableId,
          }
        }),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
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
                          ValueListenableBuilder<double>(
                            valueListenable: leftPanelWidth,
                            builder: (context,leftPanelWidths,child) {
                              return ValueListenableBuilder<bool>(
                                valueListenable: _selectionMax,
                                builder: (context, selectionMax, child) {
                                  return Row(
                                    key: leftPanelRowsKey,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        color: Theme.of(context).colorScheme.background,
                                        width: selectionMax ? 0 : leftPanelWidths,
                                        child: NewDashboardLeftPanel(
                                          onLeftPanelWidthChanged:(changesWidth){
                                            leftPanelWidth.value = changesWidth;
                                          },
                                          onCreateDatabase: (isCreatedDatabase,databaseType) {
                                            showDialog(
                                              barrierDismissible: false,
                                              context: context,
                                              builder: (BuildContext context) {
                                                return CreateDatabasePopup(
                                                  databaseType: databaseType,
                                                  onTap: (value) {
                                                    if(value=="created"){
                                                      activeIndex.value = TabIndexData(0,"");
                                                      tabController!.animateTo(activeIndex.value.index);
                                                    }
                                                  },
                                                );
                                              },
                                            );
                                          },
                                          onCreateTable: (isCreatedTable,node,tableType) {
                                            showDialog(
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
                                            );
                                          },
                                          onTableMenuItemTapped: (value) {
                                            if(value!=null && value.isNotEmpty && value=="Edit"){
                                              activeIndex.value = TabIndexData(2,"Edit");
                                              tabController!.animateTo(2);
                                            }
                                          },
                                          onTableColumnMenuItemTapped:(value){
                                            if(value!=null && value.isNotEmpty && value=="Edit"){
                                              activeIndex.value = TabIndexData(2,"Edit");
                                              tabController!.animateTo(2);
                                            }
                                          },
                                          onTileTapped: (isBottomPanel) {
                                            _isBottomPanel.value = isBottomPanel;
                                          },
                                          searchController: _searchController,
                
                                        ),
                                      ),
                                      SizedBox(
                                        // Use SizedBox instead of Expanded
                                          width: selectionMax
                                              ? MediaQuery.sizeOf(context).width
                                              : (MediaQuery.sizeOf(context).width -
                                              leftPanelWidths)
                                              .clamp(0, double.infinity),
                                          child: ValueListenableBuilder<String>(
                                            valueListenable: selectionLeftTileName,
                                            builder: (context, _selectionLeftTileName, child) {
                                              return _bodyWidget(selectionMax,leftPanelWidths);
                                            },
                                          )),
                                    ],
                                  );
                                },
                              );
                            }
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              NewDashboardBottombar()
            ],
          )),
    );
  }

  Widget _bodyWidget(bool selectionMax, double leftPanelWidths) {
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
                              //isCreateTable.value = isCreatedTable;
                            },
                            onMaxTapped: (onMax) {
                              _selectionMax.value = onMax!;
                            },
                            leftPanelWidth: leftPanelWidths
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
          child: ValueListenableBuilder<bool>(
              valueListenable: _isBottomPanel,
              builder: (context, bottomPanelVisible, child) {
              return Visibility(
                visible: bottomPanelVisible,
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
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(left:0.0, right:15.0),
                                              child: _customTabView(context),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 35.0),
                                    child: Container(
                                        width: double.infinity,
                                        height: height,
                                        decoration: BoxDecoration(
                                          color: Theme.of(context).scaffoldBackgroundColor,
                                        ),
                                        child: Column(
                                          key: columnKey,
                                          children: [
                                            ValueListenableBuilder<TabIndexData>(
                                              valueListenable: activeIndex,
                                              builder: (context, activeIndex, child) {
                                                return activeIndex.index == 0?Expanded(child: NewDashboardCommonBrowse()):
                                                  activeIndex.index == 1?Expanded(child: CreateTableCommonView()):
                                                  activeIndex.index == 2 && activeIndex.label=="Edit"?Expanded(child: NewDashboardCommonTableView()):
                                                  activeIndex.index == 2?Expanded(child: NewDashboardStructureView()):
                                                  activeIndex.index == 3?Expanded(child: NewdashboardCommonQuerySection()):
                                                  RContainer(
                                                    decoration: BoxDecoration(
                                                      color: Theme.of(context).scaffoldBackgroundColor,
                                                    ),
                                                  );

                                              },
                                            ),
                                          ],
                                        )),
                                  ),
                                  GestureDetector(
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
              );
            }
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
              newHeight.clamp(200, MediaQuery.of(context).size.height - 200);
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

}
