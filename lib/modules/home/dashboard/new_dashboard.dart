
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
import 'package:sql_manager/modules/home/common_screen/create_table_popup.dart';
import 'package:sql_manager/modules/home/common_screen/measure_size.dart';
import 'package:sql_manager/modules/home/dashboard/new_dashboard_appbar.dart';
import 'package:sql_manager/modules/home/dashboard/new_dashboard_common_appbar.dart';
import 'package:sql_manager/modules/home/dashboard/new_dashboard_common_query_section.dart';
import 'package:sql_manager/modules/home/dashboard/new_dashboard_rightpanel.dart';
import 'package:sql_manager/modules/home/common_screen/schema_screen.dart';
import 'package:sql_manager/modules/home/common_screen/table_details_screen.dart';
import 'package:sql_manager/modules/home/dashboard/new_dashboard_left_panel.dart';
import 'package:sql_manager/modules/home/model/column_model_class.dart';
import 'package:sql_manager/modules/home/model/database_model.dart';
import 'package:sql_manager/modules/home/theme/bloc/bloc.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_checkBox.dart';
import 'package:sql_manager/r_widget/r_common_overlay.dart';
import 'package:sql_manager/r_widget/r_container_button.dart';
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
  ValueNotifier<DatabaseModel?> selectionSchema =
  ValueNotifier<DatabaseModel?>(null);

  final ScrollController _verticalColumnScrollController = ScrollController();
  final ScrollController _horizontalColumnScrollController = ScrollController();

  Offset typeMouseOffset = Offset.zero;
  OverlayEntry? overlayTypeMenu;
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

  Offset defaultMouseOffset = Offset.zero;
  OverlayEntry? overlayDefaultMenu;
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

  Offset attributeMouseOffset = Offset.zero;
  OverlayEntry? overlayAttributeMenu;
  List<String> attributeMenuArray = [
    "BINARY",
    "UNSIGNED",
    "UNSIGNED ZEROFILL",
    "on update CURRENT_TIMESTAMP",
    "COMPRESSED=zlib"
  ];

  Offset indexMouseOffset = Offset.zero;
  OverlayEntry? overlayIndexMenu;
  List<String> indexMenuArray = [
    "PRIMARY",
    "UNIQUE",
    "INDEX",
    "FULLTEXT",
    "SPATIAL"
  ];

  Offset virtualityMouseOffset = Offset.zero;
  OverlayEntry? overlayVirtualityMenu;
  List<String> virtualityMenuArray = ["VIRTUAL", "STORED"];
  List<String> moveColumnTypes = [
    "AFTER",
    "First",
  ];
  Offset mediaTypeMouseOffset = Offset.zero;
  OverlayEntry? overlayMediaTypeMenu;
  List<String> mediaTypeMenuArray = [
    "image/jpeg",
    "text/plain",
    "application/octedstream",
    "image/png",
    "text/octetstream"
  ];

  Offset displayTransformationMouseOffset = Offset.zero;
  OverlayEntry? overlayDisplayTransformationMenu;
  List<String> displayTransformationMenuArray = [
    "image/jpeg",
    "text/plain",
    "application/octedstream",
    "image/png",
    "text/octetstream"
  ];

  Offset inputTransformationMouseOffset = Offset.zero;
  OverlayEntry? overlayInputTransformationMenu;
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
  List<Map<int, GlobalKey>> globalKeyList = [];

  ValueNotifier<bool> isHoveredNotifier = ValueNotifier<bool>(false);


  @override
  void initState() {
    super.initState();
    homeBloc= BlocProvider.of<HomeBloc>(context,listen: false);
    _verticalColumnScrollController.addListener(_onVerticalScroll);
    _horizontalColumnScrollController.addListener(_onHorizontalScroll);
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
    if (overlayTypeMenu != null) {
      if (overlayTypeMenu!.mounted) {
        overlayTypeMenu!.remove();
      }
    }
    if (overlayDefaultMenu != null) {
      if (overlayDefaultMenu!.mounted) {
        overlayDefaultMenu!.remove();
      }
    }
    if (overlayAttributeMenu != null) {
      if (overlayAttributeMenu!.mounted) {
        overlayAttributeMenu!.remove();
      }
    }
    if (overlayIndexMenu != null) {
      if (overlayIndexMenu!.mounted) {
        overlayIndexMenu!.remove();
      }
    }
    if (overlayVirtualityMenu != null) {
      if (overlayVirtualityMenu!.mounted) {
        overlayVirtualityMenu!.remove();
      }
    }
    if (overlayMediaTypeMenu != null) {
      if (overlayMediaTypeMenu!.mounted) {
        overlayMediaTypeMenu!.remove();
      }
    }
    if (overlayDisplayTransformationMenu != null) {
      if (overlayDisplayTransformationMenu!.mounted) {
        overlayDisplayTransformationMenu!.remove();
      }
    }
    if (overlayInputTransformationMenu != null) {
      if (overlayInputTransformationMenu!.mounted) {
        overlayInputTransformationMenu!.remove();
      }
    }
  }

  void _onVerticalScroll() {
    if (_verticalColumnScrollController.position.userScrollDirection ==
        ScrollDirection.forward) {
      if (overlayTypeMenu != null) {
        if (overlayTypeMenu!.mounted) {
          overlayTypeMenu!.remove();
          overlayTypeMenu = null;
        }
      }
      if (overlayDefaultMenu != null) {
        if (overlayDefaultMenu!.mounted) {
          overlayDefaultMenu!.remove();
          overlayDefaultMenu = null;
        }
      }
      if (overlayAttributeMenu != null) {
        if (overlayAttributeMenu!.mounted) {
          overlayAttributeMenu!.remove();
          overlayAttributeMenu = null;
        }
      }
      if (overlayIndexMenu != null) {
        if (overlayIndexMenu!.mounted) {
          overlayIndexMenu!.remove();
          overlayIndexMenu = null;
        }
      }
      if (overlayVirtualityMenu != null) {
        if (overlayVirtualityMenu!.mounted) {
          overlayVirtualityMenu!.remove();
          overlayVirtualityMenu = null;
        }
      }
      if (overlayMediaTypeMenu != null) {
        if (overlayMediaTypeMenu!.mounted) {
          overlayMediaTypeMenu!.remove();
          overlayMediaTypeMenu = null;
        }
      }
      if (overlayDisplayTransformationMenu != null) {
        if (overlayDisplayTransformationMenu!.mounted) {
          overlayDisplayTransformationMenu!.remove();
          overlayDisplayTransformationMenu = null;
        }
      }
      if (overlayInputTransformationMenu != null) {
        if (overlayInputTransformationMenu!.mounted) {
          overlayInputTransformationMenu!.remove();
          overlayInputTransformationMenu = null;
        }
      }
    } else if (_verticalColumnScrollController.position.userScrollDirection ==
        ScrollDirection.reverse) {
      if (overlayTypeMenu != null) {
        if (overlayTypeMenu!.mounted) {
          overlayTypeMenu!.remove();
          overlayTypeMenu = null;
        }
      }
      if (overlayDefaultMenu != null) {
        if (overlayDefaultMenu!.mounted) {
          overlayDefaultMenu!.remove();
          overlayDefaultMenu = null;
        }
      }
      if (overlayAttributeMenu != null) {
        if (overlayAttributeMenu!.mounted) {
          overlayAttributeMenu!.remove();
          overlayAttributeMenu = null;
        }
      }
      if (overlayIndexMenu != null) {
        if (overlayIndexMenu!.mounted) {
          overlayIndexMenu!.remove();
          overlayIndexMenu = null;
        }
      }
      if (overlayVirtualityMenu != null) {
        if (overlayVirtualityMenu!.mounted) {
          overlayVirtualityMenu!.remove();
          overlayVirtualityMenu = null;
        }
      }
      if (overlayMediaTypeMenu != null) {
        if (overlayMediaTypeMenu!.mounted) {
          overlayMediaTypeMenu!.remove();
          overlayMediaTypeMenu = null;
        }
      }
      if (overlayDisplayTransformationMenu != null) {
        if (overlayDisplayTransformationMenu!.mounted) {
          overlayDisplayTransformationMenu!.remove();
          overlayDisplayTransformationMenu = null;
        }
      }
      if (overlayInputTransformationMenu != null) {
        if (overlayInputTransformationMenu!.mounted) {
          overlayInputTransformationMenu!.remove();
          overlayInputTransformationMenu = null;
        }
      }
    }
  }

  void _onHorizontalScroll() {
    if (_horizontalColumnScrollController.position.userScrollDirection ==
        ScrollDirection.forward) {
      if (overlayTypeMenu != null) {
        if (overlayTypeMenu!.mounted) {
          overlayTypeMenu!.remove();
          overlayTypeMenu = null;
        }
      }
      if (overlayDefaultMenu != null) {
        if (overlayDefaultMenu!.mounted) {
          overlayDefaultMenu!.remove();
          overlayDefaultMenu = null;
        }
      }
      if (overlayAttributeMenu != null) {
        if (overlayAttributeMenu!.mounted) {
          overlayAttributeMenu!.remove();
          overlayAttributeMenu = null;
        }
      }
      if (overlayIndexMenu != null) {
        if (overlayIndexMenu!.mounted) {
          overlayIndexMenu!.remove();
          overlayIndexMenu = null;
        }
      }
      if (overlayVirtualityMenu != null) {
        if (overlayVirtualityMenu!.mounted) {
          overlayVirtualityMenu!.remove();
          overlayVirtualityMenu = null;
        }
      }
      if (overlayMediaTypeMenu != null) {
        if (overlayMediaTypeMenu!.mounted) {
          overlayMediaTypeMenu!.remove();
          overlayMediaTypeMenu = null;
        }
      }
      if (overlayDisplayTransformationMenu != null) {
        if (overlayDisplayTransformationMenu!.mounted) {
          overlayDisplayTransformationMenu!.remove();
          overlayDisplayTransformationMenu = null;
        }
      }
      if (overlayInputTransformationMenu != null) {
        if (overlayInputTransformationMenu!.mounted) {
          overlayInputTransformationMenu!.remove();
          overlayInputTransformationMenu = null;
        }
      }
    } else if (_horizontalColumnScrollController.position.userScrollDirection ==
        ScrollDirection.reverse) {
      if (overlayTypeMenu != null) {
        if (overlayTypeMenu!.mounted) {
          overlayTypeMenu!.remove();
          overlayTypeMenu = null;
        }
      }
      if (overlayDefaultMenu != null) {
        if (overlayDefaultMenu!.mounted) {
          overlayDefaultMenu!.remove();
          overlayDefaultMenu = null;
        }
      }
      if (overlayAttributeMenu != null) {
        if (overlayAttributeMenu!.mounted) {
          overlayAttributeMenu!.remove();
          overlayAttributeMenu = null;
        }
      }
      if (overlayIndexMenu != null) {
        if (overlayIndexMenu!.mounted) {
          overlayIndexMenu!.remove();
          overlayIndexMenu = null;
        }
      }
      if (overlayVirtualityMenu != null) {
        if (overlayVirtualityMenu!.mounted) {
          overlayVirtualityMenu!.remove();
          overlayVirtualityMenu = null;
        }
      }
      if (overlayMediaTypeMenu != null) {
        if (overlayMediaTypeMenu!.mounted) {
          overlayMediaTypeMenu!.remove();
          overlayMediaTypeMenu = null;
        }
      }
      if (overlayDisplayTransformationMenu != null) {
        if (overlayDisplayTransformationMenu!.mounted) {
          overlayDisplayTransformationMenu!.remove();
          overlayDisplayTransformationMenu = null;
        }
      }
      if (overlayInputTransformationMenu != null) {
        if (overlayInputTransformationMenu!.mounted) {
          overlayInputTransformationMenu!.remove();
          overlayInputTransformationMenu = null;
        }
      }
    }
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
                                  onCreateTable: (isCreatedTable) {
                                    showDialog(
                                      barrierDismissible: false,
                                      context: context,
                                      builder: (BuildContext context) {
                                        return CreateTablePopup(
                                          onTap: (value) {},
                                        );
                                      },
                                    );
                                  }, onTileTapped:
                                  (type, name, node, isCreatedTable) {
                                selectionLeftTileType.value = type!;
                                selectionLeftTileName.value = name!;
                                selectionSchema.value = node;
                                isCreateTable.value = isCreatedTable;
                              }),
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
                              if (overlayTypeMenu != null) {
                                if (overlayTypeMenu!.mounted) {
                                  overlayTypeMenu!.remove();
                                }
                              }
                              if (overlayDefaultMenu != null) {
                                if (overlayDefaultMenu!.mounted) {
                                  overlayDefaultMenu!.remove();
                                }
                              }
                              if (overlayAttributeMenu != null) {
                                if (overlayAttributeMenu!.mounted) {
                                  overlayAttributeMenu!.remove();
                                }
                              }
                              if (overlayIndexMenu != null) {
                                if (overlayIndexMenu!.mounted) {
                                  overlayIndexMenu!.remove();
                                }
                              }
                              if (overlayVirtualityMenu != null) {
                                if (overlayVirtualityMenu!.mounted) {
                                  overlayVirtualityMenu!.remove();
                                }
                              }
                              if (overlayMediaTypeMenu != null) {
                                if (overlayMediaTypeMenu!.mounted) {
                                  overlayMediaTypeMenu!.remove();
                                }
                              }
                              if (overlayDisplayTransformationMenu != null) {
                                if (overlayDisplayTransformationMenu!.mounted) {
                                  overlayDisplayTransformationMenu!.remove();
                                }
                              }
                              if (overlayInputTransformationMenu != null) {
                                if (overlayInputTransformationMenu!.mounted) {
                                  overlayInputTransformationMenu!.remove();
                                }
                              }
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
    _verticalColumnScrollController.removeListener(_onVerticalScroll);
    _verticalColumnScrollController.dispose();
    _horizontalColumnScrollController.removeListener(_onVerticalScroll);
    _horizontalColumnScrollController.dispose();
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
                      if(state.tableModelClassList.isNotEmpty){
                        for(int i = 0 ; i < state.tableModelClassList[0].columnModelClass.length; i++){
                          Map<int, GlobalKey> globalKeyMap = {};
                          for(int j = 0; j < 17; j ++){
                            globalKeyMap[j] = GlobalKey();
                          }
                          globalKeyList.add(globalKeyMap);
                        }
                      }

                      return  state.tableModelClassList.isEmpty ? SizedBox() :
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (int i = 0; i < state.tableModelClassList[0].columnModelClass.length; i++) ...[
                            Padding(
                              padding: EdgeInsets.only(left: 17.0, right: 17.0, top: 17, bottom: i ==state.tableModelClassList[0].columnModelClass.length-1?17:2),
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
                                        controller: TextEditingController(text: state.tableModelClassList[0].columnModelClass[i].columnName)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[0].columnModelClass[i].columnName.length)),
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
                                          ColumnModelClass newClass = state.tableModelClassList[0].columnModelClass[i].copyWith(columnName: value);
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
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(top:6.0,left: 7.0),
                                            child: RSVGIcon(
                                              imageName: "information",
                                              imagePath: "svg",
                                              width: 12,
                                              height: 12,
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
                                          ColumnModelClass newClass = state.tableModelClassList[0]
                                              .columnModelClass[i]
                                              .copyWith(columnType: typeMenuArray[selectedIndex]);
                                          homeBloc.add(UpdateTableColumn(newClass));
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(typeMenuArray.length, (index) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: index,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior:customScrollConfigBeh(context),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        (typeMenuArray[index] ==
                                                            state.tableModelClassList[0].columnModelClass[i].columnType)?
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
                                              ),
                                            );
                                          });
                                        },
                                        child: IgnorePointer(
                                          ignoring: true,
                                          child: RInputText(
                                            key: globalKeyList[i][1],
                                            readOnly: true,
                                            maxLines: 100,
                                            controller: TextEditingController(text: state.tableModelClassList[0].columnModelClass[i].columnType),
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
                                              child: MouseRegion(
                                                onHover: (event) {
                                                  typeMouseOffset = event.position;
                                                },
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
                                            child: RSVGIcon(
                                              imageName: "information",
                                              imagePath: "svg",
                                              width: 12,
                                              height: 12,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                          )
                                        ],
                                      ),
                                      const SizedBox(height: 9),
                                      RInputText(
                                        labelText: '',
                                        maxLines: 1,
                                        controller:TextEditingController(text: state.tableModelClassList[0].columnModelClass[i].columnLength)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[0].columnModelClass[i].columnLength.length)),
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
                                          ColumnModelClass newClass = state.tableModelClassList[0].columnModelClass[i].copyWith(columnLength: value);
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
                                            child: RSVGIcon(
                                              imageName: "information",
                                              imagePath: "svg",
                                              width: 12,
                                              height: 12,
                                                color: Theme.of(context).colorScheme.onPrimary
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
                                          ColumnModelClass newClass = state.tableModelClassList[0]
                                              .columnModelClass[i]
                                              .copyWith(columnDefault: defaultMenuArray[selectedIndex]);
                                          homeBloc.add(UpdateTableColumn(newClass));
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(defaultMenuArray.length, (index) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: index,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior:customScrollConfigBeh(context),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                         (defaultMenuArray[index] ==
                                                            state.tableModelClassList[0].columnModelClass[i].columnDefault)?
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
                                                          defaultMenuArray[index],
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
                                            key: globalKeyList[i][3],
                                            readOnly: true,
                                            maxLines: 100,
                                            controller: TextEditingController(
                                              text: state.tableModelClassList[0].columnModelClass[i].columnDefault,
                                            )..selection = TextSelection.fromPosition(
                                              TextPosition(
                                                offset: state.tableModelClassList[0].columnModelClass[i].columnDefault.length,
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
                                              child: MouseRegion(
                                                onHover: (event) {
                                                  defaultMouseOffset = event.position;
                                                },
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
                                          ColumnModelClass newClass = state.tableModelClassList[0]
                                              .columnModelClass[i]
                                              .copyWith(columnCollation: collationTypes[selectedIndex]);
                                          homeBloc.add(UpdateTableColumn(newClass));
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(collationTypes.length, (index) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: index,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior:customScrollConfigBeh(context),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        (collationTypes[index] ==
                                                            state.tableModelClassList[0].columnModelClass[i].columnCollation)?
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
                                                          collationTypes[index],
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
                                              controller: TextEditingController(text: state.tableModelClassList[0].columnModelClass[i].columnCollation),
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
                                          ColumnModelClass newClass = state.tableModelClassList[0]
                                              .columnModelClass[i]
                                              .copyWith(columnAttributes: attributeMenuArray[selectedIndex]);
                                          homeBloc.add(UpdateTableColumn(newClass));
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(attributeMenuArray.length, (index) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: index,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior:customScrollConfigBeh(context),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        (attributeMenuArray[index] ==
                                                            state.tableModelClassList[0].columnModelClass[i].columnAttributes)?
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
                                                          collationTypes[index],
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
                                              controller: TextEditingController(text: state.tableModelClassList[0].columnModelClass[i].columnAttributes),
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
                                                child: MouseRegion(
                                                  onHover: (event) {
                                                    attributeMouseOffset = event.position;
                                                  },
                                                  child: InkWell(
                                                    onTap:(){
                                                      //showAttributeMenuOverlay(attributeMouseOffset, attributeMenuArray, attributeController);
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
                                                value: state.tableModelClassList[0].columnModelClass[i].columnNull, //  aiController.text.toLowerCase() == 'true',
                                                onChanged: (value) {
                                                  ColumnModelClass newClass = state.tableModelClassList[0].columnModelClass[i].copyWith(columnNull: value);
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
                                          ColumnModelClass newClass = state.tableModelClassList[0]
                                              .columnModelClass[i]
                                              .copyWith(columnIndex: indexMenuArray[selectedIndex]);
                                          homeBloc.add(UpdateTableColumn(newClass));
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(indexMenuArray.length, (index) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: index,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior:customScrollConfigBeh(context),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        (indexMenuArray[index] ==
                                                            state.tableModelClassList[0].columnModelClass[i].columnIndex)?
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
                                                          indexMenuArray[index],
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
                                              controller: TextEditingController(text: state.tableModelClassList[0].columnModelClass[i].columnIndex),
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
                                                child: MouseRegion(
                                                  onHover: (event) {
                                                    indexMouseOffset = event.position;
                                                  },
                                                  child: InkWell(
                                                    onTap:(){
                                                      //showIndexMenuOverlay(indexMouseOffset, indexMenuArray, indexController);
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
                                              value: state.tableModelClassList[0].columnModelClass[i].columnAI, //  aiController.text.toLowerCase() == 'true',
                                              onChanged: (value) {
                                                ColumnModelClass newClass = state.tableModelClassList[0].columnModelClass[i].copyWith(columnAI: value);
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
                                        controller: TextEditingController(text: state.tableModelClassList[0].columnModelClass[i].columnComment)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[0].columnModelClass[i].columnComment.length)),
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
                                          ColumnModelClass newClass = state.tableModelClassList[0].columnModelClass[i].copyWith(columnComment: value);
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
                                          ColumnModelClass newClass = state.tableModelClassList[0]
                                              .columnModelClass[i]
                                              .copyWith(columnVirtuality: virtualityMenuArray[selectedIndex]);
                                          homeBloc.add(UpdateTableColumn(newClass));
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(virtualityMenuArray.length, (index) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: index,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior:customScrollConfigBeh(context),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        (virtualityMenuArray[index] ==
                                                            state.tableModelClassList[0].columnModelClass[i].columnVirtuality)?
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
                                                          virtualityMenuArray[index],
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
                                              controller: TextEditingController(text: state.tableModelClassList[0].columnModelClass[i].columnVirtuality),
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
                                                child: MouseRegion(
                                                  onHover: (event) {
                                                    virtualityMouseOffset = event.position;
                                                  },
                                                  child: InkWell(
                                                    onTap:(){
                                                      //showVirtualityMenuOverlay(virtualityMouseOffset, virtualityMenuArray, virtualityController);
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
                                          ColumnModelClass newClass = state.tableModelClassList[0]
                                              .columnModelClass[i]
                                              .copyWith(columnMoveType: moveColumnTypes[selectedIndex]);
                                          homeBloc.add(UpdateTableColumn(newClass));
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(moveColumnTypes.length, (index) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: index,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior:customScrollConfigBeh(context),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        (moveColumnTypes[index] ==
                                                            state.tableModelClassList[0].columnModelClass[i].columnMoveType)?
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
                                                          moveColumnTypes[index],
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
                                              controller: TextEditingController(text: state.tableModelClassList[0].columnModelClass[i].columnMoveType),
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
                                          ColumnModelClass newClass = state.tableModelClassList[0]
                                              .columnModelClass[i]
                                              .copyWith(columnMediaType: mediaTypeMenuArray[selectedIndex]);
                                          homeBloc.add(UpdateTableColumn(newClass));
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(mediaTypeMenuArray.length, (index) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: index,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior:customScrollConfigBeh(context),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        (mediaTypeMenuArray[index] ==
                                                            state.tableModelClassList[0].columnModelClass[i].columnMediaType)?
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
                                                          mediaTypeMenuArray[index],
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
                                              controller: TextEditingController(text: state.tableModelClassList[0].columnModelClass[i].columnMediaType),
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
                                                child: MouseRegion(
                                                  onHover: (event) {
                                                    mediaTypeMouseOffset = event.position;
                                                  },
                                                  child: InkWell(
                                                    onTap:(){
                                                      //showMediaTypeMenuOverlay(mediaTypeMouseOffset, mediaTypeMenuArray, moveMediaTypeController);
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
                                          ColumnModelClass newClass = state.tableModelClassList[0]
                                              .columnModelClass[i]
                                              .copyWith(columnDisplayTransformation: displayTransformationMenuArray[selectedIndex]);
                                          homeBloc.add(UpdateTableColumn(newClass));
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(displayTransformationMenuArray.length, (index) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: index,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior:customScrollConfigBeh(context),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        (displayTransformationMenuArray[index] ==
                                                            state.tableModelClassList[0].columnModelClass[i].columnDisplayTransformation)?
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
                                                          displayTransformationMenuArray[index],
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
                                              controller: TextEditingController(text: state.tableModelClassList[0].columnModelClass[i].columnDisplayTransformation),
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
                                            child: RSVGIcon(
                                              imageName: "information",
                                              imagePath: "svg",
                                              width: 12,
                                              height: 12,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                          )
                                        ],
                                      ),
                                      const SizedBox(height: 9),
                                      RInputText(
                                        labelText: '',
                                        controller: TextEditingController(text: state.tableModelClassList[0].columnModelClass[i].columnDisplayTransformationOption)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[0].columnModelClass[i].columnDisplayTransformationOption.length)),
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
                                          ColumnModelClass newClass = state.tableModelClassList[0].columnModelClass[i].copyWith(columnDisplayTransformationOption: value);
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
                                          ColumnModelClass newClass = state.tableModelClassList[0]
                                              .columnModelClass[i]
                                              .copyWith(columnInputTransformation: inputTransformationMenuArray[selectedIndex]);
                                          homeBloc.add(UpdateTableColumn(newClass));
                                        },
                                        color: AppThemes.getCardColor(),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        itemBuilder: (BuildContext context) {
                                          return List.generate(inputTransformationMenuArray.length, (index) {
                                            return PopupMenuItem<int>(
                                              height: 25,
                                              value: index,
                                              padding: EdgeInsets.zero, // Remove item padding
                                              child: Container(
                                                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 8), // Minimal padding
                                                child: ScrollConfiguration(
                                                  behavior:customScrollConfigBeh(context),
                                                  child: SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        (inputTransformationMenuArray[index] ==
                                                            state.tableModelClassList[0].columnModelClass[i].columnInputTransformation)?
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
                                                          inputTransformationMenuArray[index],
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
                                              controller: TextEditingController(text: state.tableModelClassList[0].columnModelClass[i].columnInputTransformation),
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
                                            child: RSVGIcon(
                                              imageName: "information",
                                              imagePath: "svg",
                                              width: 12,
                                              height: 12,
                                                color: Theme.of(context).colorScheme.onPrimary
                                            ),
                                          )
                                        ],
                                      ),
                                      const SizedBox(height: 9),
                                      RInputText(
                                        labelText: '',
                                        controller: TextEditingController(text: state.tableModelClassList[0].columnModelClass[i].columnInputTransformationOption)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[0].columnModelClass[i].columnInputTransformationOption.length)),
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
                                          ColumnModelClass newClass = state.tableModelClassList[0].columnModelClass[i].copyWith(columnInputTransformationOption: value);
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
