import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:sql_manager/common_all/commonwidget/mouse_scroll_behaviour.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/common_screen/create_table_popup.dart';
import 'package:sql_manager/modules/home/common_screen/measure_size.dart';
import 'package:sql_manager/modules/home/dashboard/new_dashboard_appbar.dart';
import 'package:sql_manager/modules/home/dashboard/new_dashboard_common_appbar.dart';
import 'package:sql_manager/modules/home/dashboard/new_dashboard_common_query_section.dart';
import 'package:sql_manager/modules/home/dashboard/new_dashboard_rightpanel.dart';
import 'package:sql_manager/modules/home/common_screen/schema_screen.dart';
import 'package:sql_manager/modules/home/common_screen/table_details_screen.dart';
import 'package:sql_manager/modules/home/dashboard/new_dashboard_left_panel.dart';
import 'package:sql_manager/modules/home/model/database_model.dart';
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

class _NewDashboardState extends State<NewDashboard> with TickerProviderStateMixin {
  ValueNotifier<bool> _selectionMax = ValueNotifier<bool>(false);
  final GlobalKey columnKey = GlobalKey();
  ValueNotifier<double> bottomPanelHeight = ValueNotifier<double>(200);
  ValueNotifier<bool> isCreateTable = ValueNotifier<bool>(false);

  double leftPanelWidth = 300;
  double rightPanelWidth = 300;
  double appbarSize = 74;
  ValueNotifier<String> selectionLeftTileType = ValueNotifier<String>("");
  ValueNotifier<String> selectionLeftTileName = ValueNotifier<String>("");
  ValueNotifier<DatabaseModel?> selectionSchema = ValueNotifier<DatabaseModel?>(null);

  final ValueNotifier<List<TextEditingController>> _nameController = ValueNotifier([]);
  final ValueNotifier<List<GlobalKey<FormFieldState>>> _nameKeys = ValueNotifier([]);

  final ValueNotifier<List<TextEditingController>> _typeController = ValueNotifier([]);
  final ValueNotifier<List<GlobalKey<FormFieldState>>> _typeKeys = ValueNotifier([]);

  final ValueNotifier<List<TextEditingController>> _valuesController = ValueNotifier([]);
  final ValueNotifier<List<GlobalKey<FormFieldState>>> _valuesKeys = ValueNotifier([]);

  final ValueNotifier<List<TextEditingController>> _defaultController = ValueNotifier([]);
  final ValueNotifier<List<GlobalKey<FormFieldState>>> _defaultKeys = ValueNotifier([]);

  final ValueNotifier<List<TextEditingController>> _collationController = ValueNotifier([]);
  final ValueNotifier<List<GlobalKey<FormFieldState>>> _collationKeys = ValueNotifier([]);

  final ValueNotifier<List<TextEditingController>> _attributeController = ValueNotifier([]);
  final ValueNotifier<List<GlobalKey<FormFieldState>>> _attributeKeys = ValueNotifier([]);

  final ValueNotifier<List<TextEditingController>> _nullController = ValueNotifier([]);
  final ValueNotifier<List<GlobalKey<FormFieldState>>> _nullKeys = ValueNotifier([]);

  final ValueNotifier<List<TextEditingController>> _indexController = ValueNotifier([]);
  final ValueNotifier<List<GlobalKey<FormFieldState>>> _indexKeys = ValueNotifier([]);

  final ValueNotifier<List<TextEditingController>> _aiController = ValueNotifier([]);
  final ValueNotifier<List<GlobalKey<FormFieldState>>> _aiKeys = ValueNotifier([]);

  final ValueNotifier<List<TextEditingController>> _commentController = ValueNotifier([]);
  final ValueNotifier<List<GlobalKey<FormFieldState>>> _commentKeys = ValueNotifier([]);

  final ValueNotifier<List<TextEditingController>> _virtualityController = ValueNotifier([]);
  final ValueNotifier<List<GlobalKey<FormFieldState>>> _virtualityKeys = ValueNotifier([]);

  final ValueNotifier<List<TextEditingController>> _moveColumnController = ValueNotifier([]);
  final ValueNotifier<List<GlobalKey<FormFieldState>>> _moveColumnKeys = ValueNotifier([]);

  final ValueNotifier<List<TextEditingController>> _moveMediaTypeController = ValueNotifier([]);
  final ValueNotifier<List<GlobalKey<FormFieldState>>> _moveMediaTypeKeys = ValueNotifier([]);

  final ValueNotifier<List<TextEditingController>> _displayTransformationController = ValueNotifier([]);
  final ValueNotifier<List<GlobalKey<FormFieldState>>> _displayTransformationKeys = ValueNotifier([]);

  final ValueNotifier<List<TextEditingController>> _displayTransformationOptionController = ValueNotifier([]);
  final ValueNotifier<List<GlobalKey<FormFieldState>>> _displayTransformationOptionKeys = ValueNotifier([]);

  final ValueNotifier<List<TextEditingController>> _inputTransformationController = ValueNotifier([]);
  final ValueNotifier<List<GlobalKey<FormFieldState>>> _inputTransformationKeys = ValueNotifier([]);

  final ValueNotifier<List<TextEditingController>> _inputTransformationOptionController = ValueNotifier([]);
  final ValueNotifier<List<GlobalKey<FormFieldState>>> _inputTransformationOptionKeys = ValueNotifier([]);

  final ScrollController _verticalColumnScrollController = ScrollController();
  final ScrollController _horizontalColumnScrollController = ScrollController();

  Offset typeMouseOffset = Offset.zero;
  OverlayEntry? overlayTypeMenu;
  List<String> typeMenuArray = ["INT", "VARCHAR", "TEXT", "DATE",
    "TINYINT", "SMALLINT", "MEDIUMINT","BIGINT", "DECIMAL",
    "FLOAT", "DOUBLE", "REAL", "BIT", "BOOLEAN", "SERIAL",
    "DATE", "DATETIME", "TIMESTAMP", "TIME", "YEAR",
    "CHAR", "VARCHAR", "TINYTEXT", "TEXT", "MEDIUMTEXT", "LONGTEXT",
    "BINARY", "VARBINARY", "TINYBLOB", "BLOB", "MEDIUMBLOB",
    "LONGBLOB", "ENUM", "SET",
    "GEOMETRY", "POINT", "LINESTRING", "POLYGON", "MULTIPOINT",
    "MULTILINESTRING", "MULTIPOLYGON", "GEOMETRYCOLLECTION",
    "JSON"];

  Offset defaultMouseOffset = Offset.zero;
  OverlayEntry? overlayDefaultMenu;
  List<String> defaultMenuArray = ["NONE","as defined:","NULL","CURRENT_TIMESTAMP"];

  Offset attributeMouseOffset = Offset.zero;
  OverlayEntry? overlayAttributeMenu;
  List<String> attributeMenuArray = ["BINARY","UNSIGNED","UNSIGNED ZEROFILL","on update CURRENT_TIMESTAMP", "COMPRESSED=zlib"];

  Offset indexMouseOffset = Offset.zero;
  OverlayEntry? overlayIndexMenu;
  List<String> indexMenuArray = ["PRIMARY","UNIQUE","INDEX","FULLTEXT", "SPATIAL"];

  Offset virtualityMouseOffset = Offset.zero;
  OverlayEntry? overlayVirtualityMenu;
  List<String> virtualityMenuArray = ["VIRTUAL","STORED"];

  Offset mediaTypeMouseOffset = Offset.zero;
  OverlayEntry? overlayMediaTypeMenu;
  List<String> mediaTypeMenuArray = ["image/jpeg","text/plain","application/octedstream","image/png", "text/octetstream"];

  Offset displayTransformationMouseOffset = Offset.zero;
  OverlayEntry? overlayDisplayTransformationMenu;
  List<String> displayTransformationMenuArray = ["image/jpeg","text/plain","application/octedstream","image/png", "text/octetstream"];

  Offset inputTransformationMouseOffset = Offset.zero;
  OverlayEntry? overlayInputTransformationMenu;
  List<String> inputTransformationMenuArray = ["image/jpeg","text/plain","application/octedstream","image/png", "text/octetstream"];

  ValueNotifier<int> activeIndex = ValueNotifier(0);
  TabController? tabController;
  ScrollController tabBarController2 = ScrollController();


  @override
  void initState() {
    super.initState();
    _verticalColumnScrollController.addListener(_onVerticalScroll);
    _horizontalColumnScrollController.addListener(_onHorizontalScroll);
    tabController = TabController(vsync: this, length: getTemplateTabsTitle().length);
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
                    ? ColorConstants.white
                    : ColorConstants.white20,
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
                    ? ColorConstants.white
                    : ColorConstants.white20,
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

  void _onVerticalScroll() {
    if (_verticalColumnScrollController.position.userScrollDirection == ScrollDirection.forward) {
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
    else if (_verticalColumnScrollController.position.userScrollDirection == ScrollDirection.reverse) {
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
  void _onHorizontalScroll(){
    if (_horizontalColumnScrollController.position.userScrollDirection == ScrollDirection.forward) {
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
    else if (_horizontalColumnScrollController.position.userScrollDirection == ScrollDirection.reverse) {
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
            onCreateTable: (isCreatedTable){
              isCreateTable.value = isCreatedTable;
              _addColumnField();
            },
          ),
          body: Container(
            color: ColorConstants.blackOlive,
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
                              color: ColorConstants.black20,
                              width: selectionMax?0:leftPanelWidth,
                              child: NewDashboardLeftPanel(
                                  onCreateTable: (isCreatedTable){
                                    showDialog(
                                      barrierDismissible: false,
                                      context: context,
                                      builder: (BuildContext context) {
                                        return CreateTablePopup(
                                          onTap: (value) {

                                          },
                                        );
                                      },
                                    );
                                  },
                                  onTileTapped:(type,name,node,isCreatedTable){
                                    selectionLeftTileType.value=type!;
                                    selectionLeftTileName.value=name!;
                                    selectionSchema.value=node;
                                    isCreateTable.value = isCreatedTable;
                                  }
                              ),
                            ),
                            SizedBox(  // Use SizedBox instead of Expanded
                                width: selectionMax
                                    ? MediaQuery.sizeOf(context).width
                                    : (MediaQuery.sizeOf(context).width-leftPanelWidth).clamp(0, double.infinity),
                                child: ValueListenableBuilder<String>(
                                  valueListenable: selectionLeftTileName,
                                  builder: (context, _selectionLeftTileName, child) {
                                    print("_selectionLeftTileName:$_selectionLeftTileName");

                                    return _bodyWidget(selectionMax);
                                  },
                                )
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          )


      ),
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
                    Image.asset("assets/icons/db_background.png",fit: BoxFit.cover),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      switchInCurve: Curves.easeInOut,
                      switchOutCurve: Curves.easeInOut,
                      child: Builder(
                        builder: (context) {
                          return SchemaScreen(
                            onCreateTable: (isCreatedTable){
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
                            onMaxTapped: (onMax){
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
              WidgetsBinding.instance.addPostFrameCallback((_) => updatePanelHeight());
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
                                  color: ColorConstants.black33,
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
                              padding: const EdgeInsets.only(top: 39.0),
                              child: Container(
                                  width: double.infinity,
                                  height: height,
                                  decoration: BoxDecoration(
                                    color: ColorConstants.black0,
                                  ),
                                  child: Column(
                                    key: columnKey,
                                    children: [
                                      ValueListenableBuilder<int>(
                                        valueListenable: activeIndex,
                                        builder: (context, activeIndex, child) {
                                          return activeIndex==0?
                                          Expanded(child: NewdashboardCommonQuerySection()):
                                          Expanded(child: createCommonTable(isCreateTable: true,));
                                        },
                                      ),

                                    ],
                                  )
                              ),
                            ),
                            GestureDetector(
                              onVerticalDragUpdate: (details) {
                                // Update height while dragging
                                double newHeight = bottomPanelHeight.value - details.primaryDelta!;
                                newHeight = newHeight.clamp(64, MediaQuery.sizeOf(context).height-200); // Min 100px, Max 500px
                                bottomPanelHeight.value = newHeight;
                              },
                              child: Align(
                                alignment: Alignment.topRight,
                                child: Padding(
                                  padding: const EdgeInsets.only(right:35.0),
                                  child: Container(
                                    width: 44,
                                    height: 6,
                                    decoration: BoxDecoration(
                                      color: Colors.white54,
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
      final RenderBox? renderBox = columnKey.currentContext?.findRenderObject() as RenderBox?;
      if (renderBox != null) {
        double newHeight = renderBox.size.height;
        if (bottomPanelHeight.value != newHeight) {
          bottomPanelHeight.value = newHeight.clamp(64, MediaQuery.of(context).size.height - 200);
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
        indicator: UnderlineTabIndicator( // Thin blue underline
          borderSide: BorderSide(width: 2.0, color: ColorConstants.information0),
        ),
      ),
    );
  }
  void _addColumnField() {
    //add name
    final nameControllers = [..._nameController.value, TextEditingController()];
    _nameController.value = nameControllers;
    _nameKeys.value = [..._nameKeys.value, GlobalKey<FormFieldState>()];
    //add type
    final typeControllers = [..._typeController.value, TextEditingController()];
    _typeController.value = typeControllers;
    _typeKeys.value = [..._typeKeys.value, GlobalKey<FormFieldState>()];
    //add values
    final valuesControllers = [..._valuesController.value, TextEditingController()];
    _valuesController.value = valuesControllers;
    _valuesKeys.value = [..._valuesKeys.value, GlobalKey<FormFieldState>()];
    //add default
    final defaultControllers = [..._defaultController.value, TextEditingController()];
    _defaultController.value = defaultControllers;
    _defaultKeys.value = [..._defaultKeys.value, GlobalKey<FormFieldState>()];
    // add collation
    final collationControllers = [..._collationController.value, TextEditingController()];
    _collationController.value = collationControllers;
    _collationKeys.value = [..._collationKeys.value, GlobalKey<FormFieldState>()];
    //add attribute
    final attributeControllers = [..._attributeController.value, TextEditingController()];
    _attributeController.value = attributeControllers;
    _attributeKeys.value = [..._attributeKeys.value, GlobalKey<FormFieldState>()];
    // add null
    final nullControllers = [..._nullController.value, TextEditingController()];
    _nullController.value = nullControllers;
    _nullKeys.value = [..._nullKeys.value, GlobalKey<FormFieldState>()];
    // add index
    final indexControllers = [..._indexController.value, TextEditingController()];
    _indexController.value = indexControllers;
    _indexKeys.value = [..._indexKeys.value, GlobalKey<FormFieldState>()];
    // add ai
    final aiControllers = [..._aiController.value, TextEditingController()];
    _aiController.value = aiControllers;
    _aiKeys.value = [..._aiKeys.value, GlobalKey<FormFieldState>()];
    //add comment
    final commentControllers = [..._commentController.value, TextEditingController()];
    _commentController.value = commentControllers;
    _commentKeys.value = [..._commentKeys.value, GlobalKey<FormFieldState>()];
    // add virtuality
    final virtualityControllers = [..._virtualityController.value, TextEditingController()];
    _virtualityController.value = virtualityControllers;
    _virtualityKeys.value = [..._virtualityKeys.value, GlobalKey<FormFieldState>()];
    //add move column
    final moveColumnControllers = [..._moveColumnController.value, TextEditingController()];
    _moveColumnController.value = moveColumnControllers;
    _moveColumnKeys.value = [..._moveColumnKeys.value, GlobalKey<FormFieldState>()];
    //add media type
    final moveMediaTypeControllers = [..._moveMediaTypeController.value, TextEditingController()];
    _moveMediaTypeController.value = moveMediaTypeControllers;
    _moveMediaTypeKeys.value = [..._moveMediaTypeKeys.value, GlobalKey<FormFieldState>()];
    //add browser display transformation
    final displayTransformationControllers = [..._displayTransformationController.value, TextEditingController()];
    _displayTransformationController.value = displayTransformationControllers;
    _displayTransformationKeys.value = [..._displayTransformationKeys.value, GlobalKey<FormFieldState>()];
    // add browser transformation option
    final displayTransformationOptionControllers = [..._displayTransformationOptionController.value, TextEditingController()];
    _displayTransformationOptionController.value = displayTransformationOptionControllers;
    _displayTransformationOptionKeys.value = [..._displayTransformationOptionKeys.value, GlobalKey<FormFieldState>()];
    // add input transformation
    final inputTransformationControllers = [..._inputTransformationController.value, TextEditingController()];
    _inputTransformationController.value = inputTransformationControllers;
    _inputTransformationKeys.value = [..._inputTransformationKeys.value, GlobalKey<FormFieldState>()];
    // add input transformation option
    final inputTransformationOptionControllers = [..._inputTransformationOptionController.value, TextEditingController()];
    _inputTransformationOptionController.value = inputTransformationOptionControllers;
    _inputTransformationOptionKeys.value = [..._inputTransformationOptionKeys.value, GlobalKey<FormFieldState>()];
  }
  Future<void> _removeColumnField(int index) async {
    //remove name
    if (index >= 0 && index < _nameController.value.length) {
      final newControllers = List<TextEditingController>.from(_nameController.value)..removeAt(index);
      _nameController.value = newControllers;
      _nameKeys.value = List<GlobalKey<FormFieldState>>.from(_nameKeys.value)..removeAt(index);
    }
    //remove type
    if (index >= 0 && index < _typeController.value.length) {
      final typeControllers = List<TextEditingController>.from(_typeController.value)..removeAt(index);
      _typeController.value = typeControllers;
      _typeKeys.value = List<GlobalKey<FormFieldState>>.from(_typeKeys.value)..removeAt(index);
    }
    //remove values
    if (index >= 0 && index < _valuesController.value.length) {
      final valuesControllers = List<TextEditingController>.from(_valuesController.value)..removeAt(index);
      _valuesController.value = valuesControllers;
      _valuesKeys.value = List<GlobalKey<FormFieldState>>.from(_valuesKeys.value)..removeAt(index);
    }
    //remove default
    if (index >= 0 && index < _defaultController.value.length) {
      final defaultControllers = List<TextEditingController>.from(_defaultController.value)..removeAt(index);
      _defaultController.value = defaultControllers;
      _defaultKeys.value = List<GlobalKey<FormFieldState>>.from(_defaultKeys.value)..removeAt(index);
    }
    //remove collation
    if (index >= 0 && index < _collationController.value.length) {
      final collationControllers = List<TextEditingController>.from(_collationController.value)..removeAt(index);
      _collationController.value = collationControllers;
      _collationKeys.value = List<GlobalKey<FormFieldState>>.from(_collationKeys.value)..removeAt(index);
    }
    //remove attribute
    if (index >= 0 && index < _attributeController.value.length) {
      final attributeControllers = List<TextEditingController>.from(_attributeController.value)..removeAt(index);
      _attributeController.value = attributeControllers;
      _attributeKeys.value = List<GlobalKey<FormFieldState>>.from(_attributeKeys.value)..removeAt(index);
    }
    //remove null
    if (index >= 0 && index < _nullController.value.length) {
      final nullControllers = List<TextEditingController>.from(_nullController.value)..removeAt(index);
      _nullController.value = nullControllers;
      _nullKeys.value = List<GlobalKey<FormFieldState>>.from(_nullKeys.value)..removeAt(index);
    }
    //remove index
    if (index >= 0 && index < _indexController.value.length) {
      final indexControllers = List<TextEditingController>.from(_indexController.value)..removeAt(index);
      _indexController.value = indexControllers;
      _indexKeys.value = List<GlobalKey<FormFieldState>>.from(_indexKeys.value)..removeAt(index);
    }
    //remove ai
    if (index >= 0 && index < _aiController.value.length) {
      final aiControllers = List<TextEditingController>.from(_aiController.value)..removeAt(index);
      _aiController.value = aiControllers;
      _aiKeys.value = List<GlobalKey<FormFieldState>>.from(_aiKeys.value)..removeAt(index);
    }
    //remove comment
    if (index >= 0 && index < _commentController.value.length) {
      final commentControllers = List<TextEditingController>.from(_commentController.value)..removeAt(index);
      _commentController.value = commentControllers;
      _commentKeys.value = List<GlobalKey<FormFieldState>>.from(_commentKeys.value)..removeAt(index);
    }
    //remove virtuality
    if (index >= 0 && index < _virtualityController.value.length) {
      final virtualityControllers = List<TextEditingController>.from(_virtualityController.value)..removeAt(index);
      _virtualityController.value = virtualityControllers;
      _virtualityKeys.value = List<GlobalKey<FormFieldState>>.from(_virtualityKeys.value)..removeAt(index);
    }
    //remove move column
    if (index >= 0 && index < _moveColumnController.value.length) {
      final moveColumnControllers = List<TextEditingController>.from(_moveColumnController.value)..removeAt(index);
      _moveColumnController.value = moveColumnControllers;
      _moveColumnKeys.value = List<GlobalKey<FormFieldState>>.from(_moveColumnKeys.value)..removeAt(index);
    }
    //remove media type
    if (index >= 0 && index < _moveMediaTypeController.value.length) {
      final moveMediaTypeControllers = List<TextEditingController>.from(_moveMediaTypeController.value)..removeAt(index);
      _moveMediaTypeController.value = moveMediaTypeControllers;
      _moveMediaTypeKeys.value = List<GlobalKey<FormFieldState>>.from(_moveMediaTypeKeys.value)..removeAt(index);
    }
    //remove browser display transformation
    if (index >= 0 && index < _displayTransformationController.value.length) {
      final displayTransformationControllers = List<TextEditingController>.from(_displayTransformationController.value)..removeAt(index);
      _displayTransformationController.value = displayTransformationControllers;
      _displayTransformationKeys.value = List<GlobalKey<FormFieldState>>.from(_displayTransformationKeys.value)..removeAt(index);
    }
    //remove  browser transformation option
    if (index >= 0 && index < _displayTransformationOptionController.value.length) {
      final displayTransformationOptionControllers = List<TextEditingController>.from(_displayTransformationOptionController.value)..removeAt(index);
      _displayTransformationOptionController.value = displayTransformationOptionControllers;
      _displayTransformationOptionKeys.value = List<GlobalKey<FormFieldState>>.from(_displayTransformationOptionKeys.value)..removeAt(index);
    }
    //remove input transformation
    if (index >= 0 && index < _inputTransformationController.value.length) {
      final inputTransformationControllers = List<TextEditingController>.from(_inputTransformationController.value)..removeAt(index);
      _inputTransformationController.value = inputTransformationControllers;
      _inputTransformationKeys.value = List<GlobalKey<FormFieldState>>.from(_inputTransformationKeys.value)..removeAt(index);
    }
    //remove input transformation option
    if (index >= 0 && index < _inputTransformationOptionController.value.length) {
      final inputTransformationOptionControllers = List<TextEditingController>.from(_inputTransformationOptionController.value)..removeAt(index);
      _inputTransformationOptionController.value = inputTransformationOptionControllers;
      _inputTransformationOptionKeys.value = List<GlobalKey<FormFieldState>>.from(_inputTransformationOptionKeys.value)..removeAt(index);
    }
  }

  Widget createCommonTable({required bool isCreateTable}) {
    return Container(
      decoration: BoxDecoration(
        color: ColorConstants.black0,
      ),
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height/3), // Set a max height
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
                    ValueListenableBuilder<List<TextEditingController>>(
                      valueListenable: _nameController,  // Assuming _latController is a ValueNotifier<List<TextEditingController>>
                      builder: (context, controllers, child) {
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            controllers.isEmpty?
                            Padding(
                              padding: const EdgeInsets.only(top:17.0),
                              child: RText(
                                text: "No Column Available",
                                style: TextStyleTypography.typoNormalStyle14.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: ColorConstants.white,
                                ),
                              ),
                            ):Container(),
                            ...controllers.asMap().entries.map((entry) {
                              int index = entry.key;
                              TextEditingController nameController = entry.value;
                              TextEditingController typeController = _typeController.value[index];
                              TextEditingController valuesController = _valuesController.value[index];
                              TextEditingController defaultController = _defaultController.value[index];
                              TextEditingController collationController = _collationController.value[index];
                              TextEditingController attributeController = _attributeController.value[index];
                              TextEditingController nullController = _nullController.value[index];
                              TextEditingController indexController = _indexController.value[index];
                              TextEditingController aiController = _aiController.value[index];
                              TextEditingController commentController = _commentController.value[index];
                              TextEditingController virtualityController = _virtualityController.value[index];
                              TextEditingController moveColumnController = _moveColumnController.value[index];
                              TextEditingController moveMediaTypeController = _moveMediaTypeController.value[index];
                              TextEditingController displayTransformationController = _displayTransformationController.value[index];
                              TextEditingController displayTransformationOptionController = _displayTransformationOptionController.value[index];
                              TextEditingController inputTransformationController = _inputTransformationController.value[index];
                              TextEditingController inputTransformationOptionController = _inputTransformationOptionController.value[index];

                              return Padding(
                                padding: EdgeInsets.only(left: 17.0, right: 17.0, top: 17, bottom: index ==controllers.length-1?17:2),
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
                                            color: ColorConstants.white,
                                          ),
                                        ),
                                        const SizedBox(height: 9),
                                        ValueListenableBuilder<List<GlobalKey<FormFieldState>>>(
                                          valueListenable: _nameKeys,
                                          builder: (context, _nameKeys, child) {
                                            return RInputText(
                                              key: _nameKeys[index],
                                              labelText: '',
                                              controller: nameController,
                                              maxLines: 1,
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 120,
                                              textColor: ColorConstants.black34,
                                              color: ColorConstants.black4,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              cursorColor: ColorConstants.black4,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: ColorConstants.black34,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "Name",
                                              borderWidth: 0,
                                              borderColor: ColorConstants.white18,
                                              focusColor: ColorConstants.white18,
                                              fontWeight: FontWeight.w500,
                                              inputType: InputType.Text,
                                              isDropDownShow: false,
                                              inputTextSuffixShow: false,
                                              onEditingComplete: () {},
                                              onValued: (val) {},
                                              onChange: (String value) async {},
                                            );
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
                                                color: ColorConstants.white,
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(top:6.0,left: 7.0),
                                              child: RSVGIcon(
                                                imageName: "information",
                                                imagePath: "svg",
                                                width: 12,
                                                height: 12,
                                              ),
                                            )
                                          ],
                                        ),
                                        const SizedBox(height: 9),
                                        ValueListenableBuilder<List<GlobalKey<FormFieldState>>>(
                                          valueListenable: _typeKeys,
                                          builder: (context, typeKeys, child) {
                                            return  RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              labelText: '',
                                              key: typeKeys[index],
                                              controller: typeController,
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 120,
                                              textColor: ColorConstants.black34,
                                              color: ColorConstants.black4,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              cursorColor: ColorConstants.black4,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: ColorConstants.black34,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              borderColor: ColorConstants.white18,
                                              focusColor: ColorConstants.white18,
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
                                                      showTypeMenuOverlay(typeMouseOffset, typeMenuArray, typeController);
                                                    },
                                                    child: RSVGIcon(
                                                      imageName: "arrow_down",
                                                      imagePath: "svg",
                                                      height: 16.0,
                                                      width: 16.0,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){
                                                print("OnTap>>>");

                                              },
                                            );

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
                                              text: "Length/Values",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: ColorConstants.white,
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(top:6.0,left: 7.0),
                                              child: RSVGIcon(
                                                imageName: "information",
                                                imagePath: "svg",
                                                width: 12,
                                                height: 12,
                                              ),
                                            )
                                          ],
                                        ),
                                        const SizedBox(height: 9),
                                        ValueListenableBuilder<List<GlobalKey<FormFieldState>>>(
                                          valueListenable: _valuesKeys,
                                          builder: (context, valuesKeys, child) {
                                            return RInputText(
                                              key: valuesKeys[index],
                                              labelText: '',
                                              controller: valuesController,
                                              maxLines: 1,
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 120,
                                              textColor: ColorConstants.black34,
                                              color: ColorConstants.black4,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              cursorColor: ColorConstants.black4,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: ColorConstants.black34,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "Length/Values",
                                              borderWidth: 0,
                                              borderColor: ColorConstants.white18,
                                              focusColor: ColorConstants.white18,
                                              fontWeight: FontWeight.w500,
                                              inputType: InputType.Text,
                                              isDropDownShow: false,
                                              inputTextSuffixShow: false,
                                              onEditingComplete: () {},
                                              onValued: (val) {},
                                              onChange: (String value) async {},
                                            );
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
                                              text: "Default",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: ColorConstants.white,
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(top:6.0,left: 7.0),
                                              child: RSVGIcon(
                                                imageName: "information",
                                                imagePath: "svg",
                                                width: 12,
                                                height: 12,
                                              ),
                                            )
                                          ],
                                        ),
                                        const SizedBox(height: 9),
                                        ValueListenableBuilder<List<GlobalKey<FormFieldState>>>(
                                          valueListenable: _defaultKeys,
                                          builder: (context, defaultKeys, child) {
                                            return  RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              labelText: '',
                                              key: defaultKeys[index],
                                              controller: defaultController,
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 120,
                                              textColor: ColorConstants.black34,
                                              color: ColorConstants.black4,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              cursorColor: ColorConstants.black4,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: ColorConstants.black34,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              borderColor: ColorConstants.white18,
                                              focusColor: ColorConstants.white18,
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
                                                      showDefaultMenuOverlay(defaultMouseOffset, defaultMenuArray, defaultController);
                                                    },
                                                    child: RSVGIcon(
                                                      imageName: "arrow_down",
                                                      imagePath: "svg",
                                                      height: 16.0,
                                                      width: 16.0,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){
                                                print("OnTap>>>");

                                              },
                                            );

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
                                              text: "Collation",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: ColorConstants.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 9),
                                        ValueListenableBuilder<List<GlobalKey<FormFieldState>>>(
                                          valueListenable: _collationKeys,
                                          builder: (context, collationKeys, child) {
                                            return  RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              labelText: '',
                                              key: collationKeys[index],
                                              controller: collationController,
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 120,
                                              textColor: ColorConstants.black34,
                                              color: ColorConstants.black4,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              cursorColor: ColorConstants.black4,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: ColorConstants.black34,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              borderColor: ColorConstants.white18,
                                              focusColor: ColorConstants.white18,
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
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){
                                                print("OnTap>>>");

                                              },
                                            );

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
                                              text: "Attributes",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: ColorConstants.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 9),
                                        ValueListenableBuilder<List<GlobalKey<FormFieldState>>>(
                                          valueListenable: _attributeKeys,
                                          builder: (context, attributeKeys, child) {
                                            return  RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              labelText: '',
                                              key: attributeKeys[index],
                                              controller: attributeController,
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 120,
                                              textColor: ColorConstants.black34,
                                              color: ColorConstants.black4,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              cursorColor: ColorConstants.black4,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: ColorConstants.black34,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              borderColor: ColorConstants.white18,
                                              focusColor: ColorConstants.white18,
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
                                                      showAttributeMenuOverlay(attributeMouseOffset, attributeMenuArray, attributeController);
                                                    },
                                                    child: RSVGIcon(
                                                      imageName: "arrow_down",
                                                      imagePath: "svg",
                                                      height: 16.0,
                                                      width: 16.0,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){
                                                print("OnTap>>>");

                                              },
                                            );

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
                                              text: "Null",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: ColorConstants.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 9),
                                        ValueListenableBuilder<List<GlobalKey<FormFieldState>>>(
                                          valueListenable: _nullKeys,
                                          builder: (context, nullKeys, child) {
                                            return Padding(
                                              padding: const EdgeInsets.only(top:8.0),
                                              child: RCheckBox(
                                                key: nullKeys[index],
                                                value:   nullController.text.toLowerCase() == 'true',
                                                onChanged: (value) {
                                                  nullController.text = value.toString();
                                                },
                                                width: 20,
                                                height: 20,
                                                border: true,
                                                selectionColor: ColorConstants.white19,
                                                unSelectionBorderColor: ColorConstants.black33,
                                                selectionTickColor: ColorConstants.quartz,
                                              ),
                                            );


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
                                              text: "Index",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: ColorConstants.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 9),
                                        ValueListenableBuilder<List<GlobalKey<FormFieldState>>>(
                                          valueListenable: _indexKeys,
                                          builder: (context, indexKeys, child) {
                                            return  RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              labelText: '',
                                              key: indexKeys[index],
                                              controller: indexController,
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 120,
                                              textColor: ColorConstants.black34,
                                              color: ColorConstants.black4,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              cursorColor: ColorConstants.black4,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: ColorConstants.black34,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              borderColor: ColorConstants.white18,
                                              focusColor: ColorConstants.white18,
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
                                                      showIndexMenuOverlay(indexMouseOffset, indexMenuArray, indexController);
                                                    },
                                                    child: RSVGIcon(
                                                      imageName: "arrow_down",
                                                      imagePath: "svg",
                                                      height: 16.0,
                                                      width: 16.0,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){
                                                print("OnTap>>>");

                                              },
                                            );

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
                                              text: "A_I",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: ColorConstants.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 9),
                                        ValueListenableBuilder<List<GlobalKey<FormFieldState>>>(
                                          valueListenable: _aiKeys,
                                          builder: (context, aiKeys, child) {
                                            return Padding(
                                              padding: const EdgeInsets.only(top:8.0),
                                              child: RCheckBox(
                                                key: aiKeys[index],
                                                value:   aiController.text.toLowerCase() == 'true',
                                                onChanged: (value) {
                                                  aiController.text = value.toString();
                                                },
                                                width: 20,
                                                height: 20,
                                                border: true,
                                                selectionColor: ColorConstants.white19,
                                                unSelectionBorderColor: ColorConstants.black33,
                                                selectionTickColor: ColorConstants.quartz,
                                              ),
                                            );


                                          },
                                        ),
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
                                            color: ColorConstants.white,
                                          ),
                                        ),
                                        const SizedBox(height: 9),
                                        ValueListenableBuilder<List<GlobalKey<FormFieldState>>>(
                                          valueListenable: _commentKeys,
                                          builder: (context, commentKeys, child) {
                                            return RInputText(
                                              key: commentKeys[index],
                                              labelText: '',
                                              controller: commentController,
                                              maxLines: 1,
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 349,
                                              textColor: ColorConstants.black34,
                                              color: ColorConstants.black4,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              cursorColor: ColorConstants.black4,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: ColorConstants.black34,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "Comment",
                                              borderWidth: 0,
                                              borderColor: ColorConstants.white18,
                                              focusColor: ColorConstants.white18,
                                              fontWeight: FontWeight.w500,
                                              inputType: InputType.Text,
                                              isDropDownShow: false,
                                              inputTextSuffixShow: false,
                                              onEditingComplete: () {},
                                              onValued: (val) {},
                                              onChange: (String value) async {},
                                            );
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
                                              text: "Virtuality",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: ColorConstants.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 9),
                                        ValueListenableBuilder<List<GlobalKey<FormFieldState>>>(
                                          valueListenable: _virtualityKeys,
                                          builder: (context, virtualityKeys, child) {
                                            return  RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              labelText: '',
                                              key: virtualityKeys[index],
                                              controller: virtualityController,
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 120,
                                              textColor: ColorConstants.black34,
                                              color: ColorConstants.black4,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              cursorColor: ColorConstants.black4,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: ColorConstants.black34,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              borderColor: ColorConstants.white18,
                                              focusColor: ColorConstants.white18,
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
                                                      showVirtualityMenuOverlay(virtualityMouseOffset, virtualityMenuArray, virtualityController);
                                                    },
                                                    child: RSVGIcon(
                                                      imageName: "arrow_down",
                                                      imagePath: "svg",
                                                      height: 16.0,
                                                      width: 16.0,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){
                                                print("OnTap>>>");

                                              },
                                            );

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
                                              text: "Move Column",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: ColorConstants.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 9),
                                        ValueListenableBuilder<List<GlobalKey<FormFieldState>>>(
                                          valueListenable: _moveColumnKeys,
                                          builder: (context, moveColumnKeys, child) {
                                            return  RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              labelText: '',
                                              key: moveColumnKeys[index],
                                              controller: moveColumnController,
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 120,
                                              textColor: ColorConstants.black34,
                                              color: ColorConstants.black4,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              cursorColor: ColorConstants.black4,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: ColorConstants.black34,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              borderColor: ColorConstants.white18,
                                              focusColor: ColorConstants.white18,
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
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){
                                                print("OnTap>>>");

                                              },
                                            );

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
                                              text: "Media Type",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: ColorConstants.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 9),
                                        ValueListenableBuilder<List<GlobalKey<FormFieldState>>>(
                                          valueListenable: _moveMediaTypeKeys,
                                          builder: (context, moveMediaTypeKeys, child) {
                                            return  RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              labelText: '',
                                              key: moveMediaTypeKeys[index],
                                              controller: moveMediaTypeController,
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 120,
                                              textColor: ColorConstants.black34,
                                              color: ColorConstants.black4,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              cursorColor: ColorConstants.black4,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: ColorConstants.black34,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              borderColor: ColorConstants.white18,
                                              focusColor: ColorConstants.white18,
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
                                                      showMediaTypeMenuOverlay(mediaTypeMouseOffset, mediaTypeMenuArray, moveMediaTypeController);
                                                    },
                                                    child: RSVGIcon(
                                                      imageName: "arrow_down",
                                                      imagePath: "svg",
                                                      height: 16.0,
                                                      width: 16.0,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){
                                                print("OnTap>>>");

                                              },
                                            );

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
                                              text: "Browser display transformation",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: ColorConstants.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 9),
                                        ValueListenableBuilder<List<GlobalKey<FormFieldState>>>(
                                          valueListenable: _displayTransformationKeys,
                                          builder: (context, displayTransformationKeys, child) {
                                            return  RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              labelText: '',
                                              key: displayTransformationKeys[index],
                                              controller: displayTransformationController,
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 213,
                                              textColor: ColorConstants.black34,
                                              color: ColorConstants.black4,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              cursorColor: ColorConstants.black4,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: ColorConstants.black34,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              borderColor: ColorConstants.white18,
                                              focusColor: ColorConstants.white18,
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
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){
                                                print("OnTap>>>");

                                              },
                                            );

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
                                              text: "Browser display transformation options",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: ColorConstants.white,
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(top:6.0,left: 7.0),
                                              child: RSVGIcon(
                                                imageName: "information",
                                                imagePath: "svg",
                                                width: 12,
                                                height: 12,
                                              ),
                                            )
                                          ],
                                        ),
                                        const SizedBox(height: 9),
                                        ValueListenableBuilder<List<GlobalKey<FormFieldState>>>(
                                          valueListenable: _displayTransformationOptionKeys,
                                          builder: (context, displayTransformationOptionKeys, child) {
                                            return RInputText(
                                              key: displayTransformationOptionKeys[index],
                                              labelText: '',
                                              controller: displayTransformationOptionController,
                                              maxLines: 1,
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 282,
                                              textColor: ColorConstants.black34,
                                              color: ColorConstants.black4,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              cursorColor: ColorConstants.black4,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: ColorConstants.black34,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              borderColor: ColorConstants.white18,
                                              focusColor: ColorConstants.white18,
                                              fontWeight: FontWeight.w500,
                                              inputType: InputType.Text,
                                              isDropDownShow: false,
                                              inputTextSuffixShow: false,
                                              onEditingComplete: () {},
                                              onValued: (val) {},
                                              onChange: (String value) async {},
                                            );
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
                                              text: "Input transformation",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: ColorConstants.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 9),
                                        ValueListenableBuilder<List<GlobalKey<FormFieldState>>>(
                                          valueListenable: _inputTransformationKeys,
                                          builder: (context, inputTransformationKeys, child) {
                                            return  RInputText(
                                              readOnly: true,
                                              maxLines: 100,
                                              labelText: '',
                                              key: inputTransformationKeys[index],
                                              controller: inputTransformationController,
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 135,
                                              textColor: ColorConstants.black34,
                                              color: ColorConstants.black4,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              cursorColor: ColorConstants.black4,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: ColorConstants.black34,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              borderColor: ColorConstants.white18,
                                              focusColor: ColorConstants.white18,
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
                                                  ),
                                                ),
                                              ),
                                              onChange: (val) {

                                              },
                                              onTab: (){
                                                print("OnTap>>>");

                                              },
                                            );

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
                                              text: "Input transformation options",
                                              style: TextStyleTypography.typoNormalStyle14.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: ColorConstants.white,
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(top:6.0,left: 7.0),
                                              child: RSVGIcon(
                                                imageName: "information",
                                                imagePath: "svg",
                                                width: 12,
                                                height: 12,
                                              ),
                                            )
                                          ],
                                        ),
                                        const SizedBox(height: 9),
                                        ValueListenableBuilder<List<GlobalKey<FormFieldState>>>(
                                          valueListenable: _inputTransformationOptionKeys,
                                          builder: (context, inputTransformationOptionKeys, child) {
                                            return RInputText(
                                              key: inputTransformationOptionKeys[index],
                                              labelText: '',
                                              controller: inputTransformationOptionController,
                                              maxLines: 1,
                                              isEndContainerShow: true,
                                              height: 40,
                                              width: 216,
                                              textColor: ColorConstants.black34,
                                              color: ColorConstants.black4,
                                              contentPadding: const EdgeInsets.only(
                                                  left: 4.0, top: 4.0, right: 4, bottom: 4),
                                              enabled: true,
                                              cursorColor: ColorConstants.black4,
                                              bgColor: ColorConstants.transparent,
                                              hintTextColor: ColorConstants.black34,
                                              fontSize: 13,
                                              verticalGap: 14,
                                              cornerRadius: 4,
                                              hintTextString: "",
                                              borderWidth: 0,
                                              borderColor: ColorConstants.white18,
                                              focusColor: ColorConstants.white18,
                                              fontWeight: FontWeight.w500,
                                              inputType: InputType.Text,
                                              isDropDownShow: false,
                                              inputTextSuffixShow: false,
                                              onEditingComplete: () {},
                                              onValued: (val) {},
                                              onChange: (String value) async {},
                                            );
                                          },
                                        ),
                                      ],
                                    ),

                                    Padding(
                                      padding: const EdgeInsets.only(left:10,top:37.0),
                                      child: InkWell(
                                        onTap: () {
                                          _removeColumnField(index);
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.only(top:4.0),
                                          child: RSVGIcon(
                                            imageName: "delete",
                                            imagePath: "svg",
                                            width: 15,
                                            height: 15,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }
                            )

                          ],
                        );
                      },
                    ),
                  ]




              ),
            ),
          ),
        ),
      ),
    );
  }

  void showTypeMenuOverlay(Offset typeMouseOffset, List<String> typeMenuArray, TextEditingController typeController) {
    ValueNotifier<int?> selectedItemNotifier = ValueNotifier<int?>(null);
    int existingIndex = typeMenuArray.indexOf(typeController.text);
    if (existingIndex != -1) {
      selectedItemNotifier.value = existingIndex; // Pre-select the existing value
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

    overlayTypeMenu =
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
                    shrinkWrap: true, // Allows ListView to adapt to content size
                    padding: EdgeInsets.zero,
                    itemCount: typeMenuArray.length,
                    itemBuilder: (context, index) {
                      bool isSelected = selectedItem == index;
                      return GestureDetector(
                        onTap: () {
                          typeController.text = typeMenuArray[index];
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
                              padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 6.0),
                              child: Row(
                                children: [
                                  isSelected
                                      ?
                                  Container(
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
                                    style: TextStyleTypography.typoNormalStyle12.copyWith(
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
  void showDefaultMenuOverlay(Offset defaultMouseOffset, List<String> defaultMenuArray, TextEditingController defaultController) {
    ValueNotifier<int?> selectedItemNotifier = ValueNotifier<int?>(null);
    int existingIndex = defaultMenuArray.indexOf(defaultController.text);
    if (existingIndex != -1) {
      selectedItemNotifier.value = existingIndex; // Pre-select the existing value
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

    overlayDefaultMenu =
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
                    shrinkWrap: true, // Allows ListView to adapt to content size
                    padding: EdgeInsets.zero,
                    itemCount: defaultMenuArray.length,
                    itemBuilder: (context, index) {
                      bool isSelected = selectedItem == index;
                      return GestureDetector(
                        onTap: () {
                          defaultController.text = defaultMenuArray[index];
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
                              padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 6.0),
                              child: Row(
                                children: [
                                  isSelected
                                      ?
                                  Container(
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
                                    style: TextStyleTypography.typoNormalStyle12.copyWith(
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

  void showAttributeMenuOverlay(Offset attributeMouseOffset, List<String> attributeMenuArray, TextEditingController attributeController) {
    ValueNotifier<int?> selectedItemNotifier = ValueNotifier<int?>(null);
    int existingIndex = attributeMenuArray.indexOf(attributeController.text);
    if (existingIndex != -1) {
      selectedItemNotifier.value = existingIndex; // Pre-select the existing value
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

    overlayAttributeMenu =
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
                    shrinkWrap: true, // Allows ListView to adapt to content size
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
                              padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 6.0),
                              child: Row(
                                children: [
                                  isSelected
                                      ?
                                  Container(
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
                                    style: TextStyleTypography.typoNormalStyle12.copyWith(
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

  void showIndexMenuOverlay(Offset indexMouseOffset, List<String> indexMenuArray, TextEditingController indexController) {
    ValueNotifier<int?> selectedItemNotifier = ValueNotifier<int?>(null);
    int existingIndex = indexMenuArray.indexOf(indexController.text);
    if (existingIndex != -1) {
      selectedItemNotifier.value = existingIndex; // Pre-select the existing value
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

    overlayIndexMenu =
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
                    shrinkWrap: true, // Allows ListView to adapt to content size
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
                              padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 6.0),
                              child: Row(
                                children: [
                                  isSelected
                                      ?
                                  Container(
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
                                    style: TextStyleTypography.typoNormalStyle12.copyWith(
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

  void showVirtualityMenuOverlay(Offset virtualityMouseOffset, List<String> virtualityMenuArray, TextEditingController virtualityController) {
    ValueNotifier<int?> selectedItemNotifier = ValueNotifier<int?>(null);
    int existingIndex = virtualityMenuArray.indexOf(virtualityController.text);
    if (existingIndex != -1) {
      selectedItemNotifier.value = existingIndex; // Pre-select the existing value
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

    overlayVirtualityMenu =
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
                    shrinkWrap: true, // Allows ListView to adapt to content size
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
                              padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 6.0),
                              child: Row(
                                children: [
                                  isSelected
                                      ?
                                  Container(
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
                                    style: TextStyleTypography.typoNormalStyle12.copyWith(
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

  void showMediaTypeMenuOverlay(Offset mediaTypeMouseOffset, List<String> mediaTypeMenuArray, TextEditingController moveMediaTypeController) {
    ValueNotifier<int?> selectedItemNotifier = ValueNotifier<int?>(null);
    int existingIndex = mediaTypeMenuArray.indexOf(moveMediaTypeController.text);
    if (existingIndex != -1) {
      selectedItemNotifier.value = existingIndex; // Pre-select the existing value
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

    overlayMediaTypeMenu =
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
                    shrinkWrap: true, // Allows ListView to adapt to content size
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
                              padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 6.0),
                              child: Row(
                                children: [
                                  isSelected
                                      ?
                                  Container(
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
                                    style: TextStyleTypography.typoNormalStyle12.copyWith(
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



