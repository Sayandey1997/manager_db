
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/common_all/commonwidget/mouse_scroll_behaviour.dart';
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
    "VARCHAR",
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
                                      RInputText(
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
                                        fontWeight: FontWeight.w400,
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
                                                showTypeMenuOverlay(typeMouseOffset, typeMenuArray, state.tableModelClassList[0].columnModelClass[i]);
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
                                      RInputText(
                                        readOnly: true,
                                        maxLines: 100,
                                        controller:TextEditingController(text: state.tableModelClassList[0].columnModelClass[i].columnDefault)..selection = TextSelection.fromPosition(TextPosition(offset: state.tableModelClassList[0].columnModelClass[i].columnDefault.length)),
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
                                        fontWeight: FontWeight.w400,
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
                                              onTap:(){
                                                showDefaultMenuOverlay(defaultMouseOffset, defaultMenuArray, state.tableModelClassList[0].columnModelClass[i]);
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
                                      RInputText(
                                        readOnly: true,
                                        maxLines: 100,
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
                                        fontWeight: FontWeight.w400,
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
                                      RInputText(
                                        readOnly: true,
                                        maxLines: 100,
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
                                        fontWeight: FontWeight.w400,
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
                                        child: RCheckBox(
                                          value: false, //   nullController.text.toLowerCase() == 'true',
                                          onChanged: (value) {
                                            //nullController.text = value.toString();
                                          },
                                          width: 20,
                                          height: 20,
                                          border: true,
                                          selectionColor: Theme.of(context).dividerColor,
                                          unSelectionBorderColor: Theme.of(context).dividerColor,
                                          selectionTickColor:Theme.of(context).colorScheme.onPrimary,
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
                                      RInputText(
                                        readOnly: true,
                                        maxLines: 100,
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
                                        fontWeight: FontWeight.w400,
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
                                        child: RCheckBox(
                                          value: false, //  aiController.text.toLowerCase() == 'true',
                                          onChanged: (value) {
                                            //aiController.text = value.toString();
                                          },
                                          width: 20,
                                          height: 20,
                                          border: true,
                                          selectionColor: Theme.of(context).dividerColor,
                                          unSelectionBorderColor: Theme.of(context).dividerColor,
                                          selectionTickColor:Theme.of(context).colorScheme.onPrimary,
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
                                        onChange: (String value) async {},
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
                                      RInputText(
                                        readOnly: true,
                                        maxLines: 100,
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
                                        fontWeight: FontWeight.w400,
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
                                      RInputText(
                                        readOnly: true,
                                        maxLines: 100,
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
                                        fontWeight: FontWeight.w400,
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
                                      RInputText(
                                        readOnly: true,
                                        maxLines: 100,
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
                                        fontWeight: FontWeight.w400,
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
                                      RInputText(
                                        readOnly: true,
                                        maxLines: 100,
                                        labelText: '',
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
                                        fontWeight: FontWeight.w400,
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
                                        onChange: (String value) async {},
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
                                      RInputText(
                                        readOnly: true,
                                        maxLines: 100,
                                        labelText: '',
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
                                        fontWeight: FontWeight.w400,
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
                                        onChange: (String value) async {},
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

  void showTypeMenuOverlay(Offset typeMouseOffset, List<String> typeMenuArray, ColumnModelClass columnModelClass,) {
    ValueNotifier<int?> selectedItemNotifier = ValueNotifier<int?>(null);
    int existingIndex = typeMenuArray.indexOf(columnModelClass.columnType);
    if (existingIndex != -1) {
      selectedItemNotifier.value =
          existingIndex; // Pre-select the existing value
    }
    if (overlayTypeMenu != null) {
      if (overlayTypeMenu!.mounted) {
        overlayTypeMenu!.remove();
      }
    }

    // Get screen size
    final screenSize = MediaQuery.of(context).size;
    const double overlayWidth = 200;
    const double minHeight = 0; // Set minimum height
    const double maxHeight = 200; // Set maximum height
    const double padding = 10; // Padding from screen edge

    double adjustedTop = typeMouseOffset.dy;
    double adjustedLeft = typeMouseOffset.dx;

    // Check if there is enough space below the mouse click
    bool fitsBelow = (adjustedTop + maxHeight + padding) <= screenSize.height;

    // If no space below, check if there is space above
    if (!fitsBelow) {
      // Try positioning above
      adjustedTop = typeMouseOffset.dy - 160 - padding;

      // If it still doesn't fit, position it at the top of the screen with padding
      if (adjustedTop < padding) {
        adjustedTop = padding;
      }
    } else {
      // If there's space below, position the overlay below the mouse click
      adjustedTop = typeMouseOffset.dy;
    }

    overlayTypeMenu = CommonOverlay.showOverlay(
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
      content: Container(
        constraints: BoxConstraints(
          minHeight: minHeight, // Minimum height
          maxHeight: maxHeight, // Maximum height
        ),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: ValueListenableBuilder<int?>(
            valueListenable: selectedItemNotifier,
            builder: (context, selectedItem, child) {
              return ListView.builder(
                shrinkWrap: true,
                // Allows ListView to adapt to content size
                padding: EdgeInsets.zero,
                itemCount: typeMenuArray.length,
                itemBuilder: (context, index) {
                  bool isSelected = selectedItem == index;

                  return GestureDetector(
                    onTap: () {

                      if (isSelected) {
                        // Deselect if already selected (optional)
                        selectedItemNotifier.value = null;
                      } else {
                        print("typeMenuArray[index]${typeMenuArray[index]}");
                        selectedItemNotifier.value = index;
                        ColumnModelClass newClass = columnModelClass.copyWith(columnType: typeMenuArray[index]);
                        homeBloc.add(UpdateTableColumn(newClass));

                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(top: 5.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? ColorConstants.white19
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4.0, horizontal: 6.0),
                          child: Row(
                            children: [
                              isSelected
                                  ? Container(
                                height: 12.0,
                                width: 12.0,
                                child: RSVGIcon(
                                  imageName: "tick",
                                  imagePath: "svg",
                                  height: 12.0,
                                  width: 12.0,
                                  color: ColorConstants.white,
                                ),
                              )
                                  : Container(
                                height: 12.0,
                                width: 12.0,
                              ),
                              const SizedBox(width: 8),
                              RText(
                                text: "${typeMenuArray[index]}",
                                style: TextStyleTypography.typoNormalStyle12
                                    .copyWith(
                                  color: ColorConstants.white,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
      onClose: () {
        if (overlayTypeMenu != null) {
          if (overlayTypeMenu!.mounted) {
            overlayTypeMenu!.remove();
          }
        }
      },
    );
  }

  void showDefaultMenuOverlay(Offset defaultMouseOffset, List<String> defaultMenuArray, ColumnModelClass columnModelClass, ) {
    ValueNotifier<int?> selectedItemNotifier = ValueNotifier<int?>(null);
    int existingIndex = defaultMenuArray.indexOf(columnModelClass.columnDefault);
    if (existingIndex != -1) {
      selectedItemNotifier.value =
          existingIndex; // Pre-select the existing value
    }
    if (overlayDefaultMenu != null) {
      if (overlayDefaultMenu!.mounted) {
        overlayDefaultMenu!.remove();
      }
    }

    // Get screen size
    final screenSize = MediaQuery.of(context).size;
    const double overlayWidth = 200;
    const double minHeight = 0; // Set minimum height
    const double maxHeight = 200; // Set maximum height
    const double padding = 10; // Padding from screen edge

    double adjustedTop = defaultMouseOffset.dy;
    double adjustedLeft = defaultMouseOffset.dx;

    // Check if there is enough space below the mouse click
    bool fitsBelow = (adjustedTop + maxHeight + padding) <= screenSize.height;

    // If no space below, check if there is space above
    if (!fitsBelow) {
      // Try positioning above
      adjustedTop = defaultMouseOffset.dy - 160 - padding;

      // If it still doesn't fit, position it at the top of the screen with padding
      if (adjustedTop < padding) {
        adjustedTop = padding;
      }
    } else {
      // If there's space below, position the overlay below the mouse click
      adjustedTop = defaultMouseOffset.dy;
    }

    overlayDefaultMenu = CommonOverlay.showOverlay(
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
      content: Container(
        constraints: BoxConstraints(
          minHeight: minHeight, // Minimum height
          maxHeight: maxHeight, // Maximum height
        ),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: ValueListenableBuilder<int?>(
            valueListenable: selectedItemNotifier,
            builder: (context, selectedItem, child) {
              return ListView.builder(
                shrinkWrap: true,
                // Allows ListView to adapt to content size
                padding: EdgeInsets.zero,
                itemCount: defaultMenuArray.length,
                itemBuilder: (context, index) {
                  bool isSelected = selectedItem == index;
                  return GestureDetector(
                    onTap: () {
                      if (isSelected) {
                        // Deselect if already selected (optional)
                        selectedItemNotifier.value = null;
                      } else {
                        selectedItemNotifier.value = index;
                        ColumnModelClass newClass = columnModelClass.copyWith(columnDefault: defaultMenuArray[index]);
                        homeBloc.add(UpdateTableColumn(newClass));
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(top: 5.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? ColorConstants.white19
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4.0, horizontal: 6.0),
                          child: Row(
                            children: [
                              isSelected
                                  ? Container(
                                height: 12.0,
                                width: 12.0,
                                child: RSVGIcon(
                                  imageName: "tick",
                                  imagePath: "svg",
                                  height: 12.0,
                                  width: 12.0,
                                  color: ColorConstants.white,
                                ),
                              )
                                  : Container(
                                height: 12.0,
                                width: 12.0,
                              ),
                              const SizedBox(width: 8),
                              RText(
                                text: "${defaultMenuArray[index]}",
                                style: TextStyleTypography.typoNormalStyle12
                                    .copyWith(
                                  color: ColorConstants.white,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
      onClose: () {
        if (overlayDefaultMenu != null) {
          if (overlayDefaultMenu!.mounted) {
            overlayDefaultMenu!.remove();
          }
        }
      },
    );
  }

  void showAttributeMenuOverlay(
      Offset attributeMouseOffset,
      List<String> attributeMenuArray,
      TextEditingController attributeController) {
    ValueNotifier<int?> selectedItemNotifier = ValueNotifier<int?>(null);
    int existingIndex = attributeMenuArray.indexOf(attributeController.text);
    if (existingIndex != -1) {
      selectedItemNotifier.value =
          existingIndex; // Pre-select the existing value
    }
    if (overlayAttributeMenu != null) {
      if (overlayAttributeMenu!.mounted) {
        overlayAttributeMenu!.remove();
      }
    }

    // Get screen size
    final screenSize = MediaQuery.of(context).size;
    const double overlayWidth = 230;
    const double minHeight = 0; // Set minimum height
    const double maxHeight = 200; // Set maximum height
    const double padding = 10; // Padding from screen edge

    double adjustedTop = attributeMouseOffset.dy;
    double adjustedLeft = attributeMouseOffset.dx;

    // Check if there is enough space below the mouse click
    bool fitsBelow = (adjustedTop + maxHeight + padding) <= screenSize.height;

    // If no space below, check if there is space above
    if (!fitsBelow) {
      // Try positioning above
      adjustedTop = attributeMouseOffset.dy - 160 - padding;

      // If it still doesn't fit, position it at the top of the screen with padding
      if (adjustedTop < padding) {
        adjustedTop = padding;
      }
    } else {
      // If there's space below, position the overlay below the mouse click
      adjustedTop = attributeMouseOffset.dy;
    }

    overlayAttributeMenu = CommonOverlay.showOverlay(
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
      content: Container(
        constraints: BoxConstraints(
          minHeight: minHeight, // Minimum height
          maxHeight: maxHeight, // Maximum height
        ),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: ValueListenableBuilder<int?>(
            valueListenable: selectedItemNotifier,
            builder: (context, selectedItem, child) {
              return ListView.builder(
                shrinkWrap: true,
                // Allows ListView to adapt to content size
                padding: EdgeInsets.zero,
                itemCount: attributeMenuArray.length,
                itemBuilder: (context, index) {
                  bool isSelected = selectedItem == index;
                  return GestureDetector(
                    onTap: () {
                      attributeController.text = attributeMenuArray[index];
                      if (isSelected) {
                        // Deselect if already selected (optional)
                        selectedItemNotifier.value = null;
                      } else {
                        selectedItemNotifier.value = index;
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(top: 5.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? ColorConstants.white19
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4.0, horizontal: 6.0),
                          child: Row(
                            children: [
                              isSelected
                                  ? Container(
                                height: 12.0,
                                width: 12.0,
                                child: RSVGIcon(
                                  imageName: "tick",
                                  imagePath: "svg",
                                  height: 12.0,
                                  width: 12.0,
                                  color: ColorConstants.white,
                                ),
                              )
                                  : Container(
                                height: 12.0,
                                width: 12.0,
                              ),
                              const SizedBox(width: 8),
                              RText(
                                text: "${attributeMenuArray[index]}",
                                style: TextStyleTypography.typoNormalStyle12
                                    .copyWith(
                                  color: ColorConstants.white,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
      onClose: () {
        if (overlayAttributeMenu != null) {
          if (overlayAttributeMenu!.mounted) {
            overlayAttributeMenu!.remove();
          }
        }
      },
    );
  }

  void showIndexMenuOverlay(Offset indexMouseOffset,
      List<String> indexMenuArray, TextEditingController indexController) {
    ValueNotifier<int?> selectedItemNotifier = ValueNotifier<int?>(null);
    int existingIndex = indexMenuArray.indexOf(indexController.text);
    if (existingIndex != -1) {
      selectedItemNotifier.value =
          existingIndex; // Pre-select the existing value
    }
    if (overlayIndexMenu != null) {
      if (overlayIndexMenu!.mounted) {
        overlayIndexMenu!.remove();
      }
    }

    // Get screen size
    final screenSize = MediaQuery.of(context).size;
    const double overlayWidth = 230;
    const double minHeight = 0; // Set minimum height
    const double maxHeight = 200; // Set maximum height
    const double padding = 10; // Padding from screen edge

    double adjustedTop = indexMouseOffset.dy;
    double adjustedLeft = indexMouseOffset.dx;

    // Check if there is enough space below the mouse click
    bool fitsBelow = (adjustedTop + maxHeight + padding) <= screenSize.height;

    // If no space below, check if there is space above
    if (!fitsBelow) {
      // Try positioning above
      adjustedTop = indexMouseOffset.dy - 160 - padding;

      // If it still doesn't fit, position it at the top of the screen with padding
      if (adjustedTop < padding) {
        adjustedTop = padding;
      }
    } else {
      // If there's space below, position the overlay below the mouse click
      adjustedTop = indexMouseOffset.dy;
    }

    overlayIndexMenu = CommonOverlay.showOverlay(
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
      content: Container(
        constraints: BoxConstraints(
          minHeight: minHeight, // Minimum height
          maxHeight: maxHeight, // Maximum height
        ),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: ValueListenableBuilder<int?>(
            valueListenable: selectedItemNotifier,
            builder: (context, selectedItem, child) {
              return ListView.builder(
                shrinkWrap: true,
                // Allows ListView to adapt to content size
                padding: EdgeInsets.zero,
                itemCount: indexMenuArray.length,
                itemBuilder: (context, index) {
                  bool isSelected = selectedItem == index;
                  return GestureDetector(
                    onTap: () {
                      indexController.text = indexMenuArray[index];
                      if (isSelected) {
                        // Deselect if already selected (optional)
                        selectedItemNotifier.value = null;
                      } else {
                        selectedItemNotifier.value = index;
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(top: 5.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? ColorConstants.white19
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4.0, horizontal: 6.0),
                          child: Row(
                            children: [
                              isSelected
                                  ? Container(
                                height: 12.0,
                                width: 12.0,
                                child: RSVGIcon(
                                  imageName: "tick",
                                  imagePath: "svg",
                                  height: 12.0,
                                  width: 12.0,
                                  color: ColorConstants.white,
                                ),
                              )
                                  : Container(
                                height: 12.0,
                                width: 12.0,
                              ),
                              const SizedBox(width: 8),
                              RText(
                                text: "${indexMenuArray[index]}",
                                style: TextStyleTypography.typoNormalStyle12
                                    .copyWith(
                                  color: ColorConstants.white,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
      onClose: () {
        if (overlayIndexMenu != null) {
          if (overlayIndexMenu!.mounted) {
            overlayIndexMenu!.remove();
          }
        }
      },
    );
  }

  void showVirtualityMenuOverlay(
      Offset virtualityMouseOffset,
      List<String> virtualityMenuArray,
      TextEditingController virtualityController) {
    ValueNotifier<int?> selectedItemNotifier = ValueNotifier<int?>(null);
    int existingIndex = virtualityMenuArray.indexOf(virtualityController.text);
    if (existingIndex != -1) {
      selectedItemNotifier.value =
          existingIndex; // Pre-select the existing value
    }
    if (overlayVirtualityMenu != null) {
      if (overlayVirtualityMenu!.mounted) {
        overlayVirtualityMenu!.remove();
      }
    }

    // Get screen size
    final screenSize = MediaQuery.of(context).size;
    const double overlayWidth = 200;
    const double minHeight = 0; // Set minimum height
    const double maxHeight = 200; // Set maximum height
    const double padding = 10; // Padding from screen edge

    double adjustedTop = virtualityMouseOffset.dy;
    double adjustedLeft = virtualityMouseOffset.dx;

    // Check if there is enough space below the mouse click
    bool fitsBelow = (adjustedTop + maxHeight + padding) <= screenSize.height;

    // If no space below, check if there is space above
    if (!fitsBelow) {
      // Try positioning above
      adjustedTop = virtualityMouseOffset.dy - 160 - padding;

      // If it still doesn't fit, position it at the top of the screen with padding
      if (adjustedTop < padding) {
        adjustedTop = padding;
      }
    } else {
      // If there's space below, position the overlay below the mouse click
      adjustedTop = virtualityMouseOffset.dy;
    }

    overlayVirtualityMenu = CommonOverlay.showOverlay(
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
      content: Container(
        constraints: BoxConstraints(
          minHeight: minHeight, // Minimum height
          maxHeight: maxHeight, // Maximum height
        ),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: ValueListenableBuilder<int?>(
            valueListenable: selectedItemNotifier,
            builder: (context, selectedItem, child) {
              return ListView.builder(
                shrinkWrap: true,
                // Allows ListView to adapt to content size
                padding: EdgeInsets.zero,
                itemCount: virtualityMenuArray.length,
                itemBuilder: (context, index) {
                  bool isSelected = selectedItem == index;
                  return GestureDetector(
                    onTap: () {
                      virtualityController.text = virtualityMenuArray[index];
                      if (isSelected) {
                        // Deselect if already selected (optional)
                        selectedItemNotifier.value = null;
                      } else {
                        selectedItemNotifier.value = index;
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(top: 5.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? ColorConstants.white19
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4.0, horizontal: 6.0),
                          child: Row(
                            children: [
                              isSelected
                                  ? Container(
                                height: 12.0,
                                width: 12.0,
                                child: RSVGIcon(
                                  imageName: "tick",
                                  imagePath: "svg",
                                  height: 12.0,
                                  width: 12.0,
                                  color: ColorConstants.white,
                                ),
                              )
                                  : Container(
                                height: 12.0,
                                width: 12.0,
                              ),
                              const SizedBox(width: 8),
                              RText(
                                text: "${virtualityMenuArray[index]}",
                                style: TextStyleTypography.typoNormalStyle12
                                    .copyWith(
                                  color: ColorConstants.white,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
      onClose: () {
        if (overlayVirtualityMenu != null) {
          if (overlayVirtualityMenu!.mounted) {
            overlayVirtualityMenu!.remove();
          }
        }
      },
    );
  }

  void showMediaTypeMenuOverlay(
      Offset mediaTypeMouseOffset,
      List<String> mediaTypeMenuArray,
      TextEditingController moveMediaTypeController) {
    ValueNotifier<int?> selectedItemNotifier = ValueNotifier<int?>(null);
    int existingIndex =
    mediaTypeMenuArray.indexOf(moveMediaTypeController.text);
    if (existingIndex != -1) {
      selectedItemNotifier.value =
          existingIndex; // Pre-select the existing value
    }
    if (overlayMediaTypeMenu != null) {
      if (overlayMediaTypeMenu!.mounted) {
        overlayMediaTypeMenu!.remove();
      }
    }

    // Get screen size
    final screenSize = MediaQuery.of(context).size;
    const double overlayWidth = 200;
    const double minHeight = 0; // Set minimum height
    const double maxHeight = 200; // Set maximum height
    const double padding = 10; // Padding from screen edge

    double adjustedTop = mediaTypeMouseOffset.dy;
    double adjustedLeft = mediaTypeMouseOffset.dx;

    // Check if there is enough space below the mouse click
    bool fitsBelow = (adjustedTop + maxHeight + padding) <= screenSize.height;

    // If no space below, check if there is space above
    if (!fitsBelow) {
      // Try positioning above
      adjustedTop = mediaTypeMouseOffset.dy - 160 - padding;

      // If it still doesn't fit, position it at the top of the screen with padding
      if (adjustedTop < padding) {
        adjustedTop = padding;
      }
    } else {
      // If there's space below, position the overlay below the mouse click
      adjustedTop = mediaTypeMouseOffset.dy;
    }

    overlayMediaTypeMenu = CommonOverlay.showOverlay(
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
      content: Container(
        constraints: BoxConstraints(
          minHeight: minHeight, // Minimum height
          maxHeight: maxHeight, // Maximum height
        ),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: ValueListenableBuilder<int?>(
            valueListenable: selectedItemNotifier,
            builder: (context, selectedItem, child) {
              return ListView.builder(
                shrinkWrap: true,
                // Allows ListView to adapt to content size
                padding: EdgeInsets.zero,
                itemCount: mediaTypeMenuArray.length,
                itemBuilder: (context, index) {
                  bool isSelected = selectedItem == index;
                  return GestureDetector(
                    onTap: () {
                      moveMediaTypeController.text = mediaTypeMenuArray[index];
                      if (isSelected) {
                        // Deselect if already selected (optional)
                        selectedItemNotifier.value = null;
                      } else {
                        selectedItemNotifier.value = index;
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(top: 5.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? ColorConstants.white19
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4.0, horizontal: 6.0),
                          child: Row(
                            children: [
                              isSelected
                                  ? Container(
                                height: 12.0,
                                width: 12.0,
                                child: RSVGIcon(
                                  imageName: "tick",
                                  imagePath: "svg",
                                  height: 12.0,
                                  width: 12.0,
                                  color: ColorConstants.white,
                                ),
                              )
                                  : Container(
                                height: 12.0,
                                width: 12.0,
                              ),
                              const SizedBox(width: 8),
                              RText(
                                text: "${mediaTypeMenuArray[index]}",
                                style: TextStyleTypography.typoNormalStyle12
                                    .copyWith(
                                  color: ColorConstants.white,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
      onClose: () {
        if (overlayMediaTypeMenu != null) {
          if (overlayMediaTypeMenu!.mounted) {
            overlayMediaTypeMenu!.remove();
          }
        }
      },
    );
  }
}
