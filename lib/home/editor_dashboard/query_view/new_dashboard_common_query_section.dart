import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/bloc/home_bloc.dart';
import 'package:kuick_diagram/home/bloc/home_event.dart';
import 'package:kuick_diagram/home/bloc/home_state.dart';
import 'package:kuick_diagram/Common/common_all/common_tooltip.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/new_dashboard_left_panel.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/home/tooltip/models/just_the_controller.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_container_button.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';
import 'package:kuick_diagram/r_widget/r_text.dart';
import 'package:sqlparser/sqlparser.dart' as sql;

import '../../../project_dashboard/main_boards/dashboard_project_card.dart';

class NewdashboardCommonQuerySection extends StatefulWidget implements PreferredSizeWidget {
  final void Function(int)? onGoTap;
  const NewdashboardCommonQuerySection({super.key, this.onGoTap});

  @override
  State<NewdashboardCommonQuerySection> createState() => _NewdashboardCommonQuerySectionState();

  @override
  Size get preferredSize => const Size.fromHeight(74);
}

class _NewdashboardCommonQuerySectionState extends State<NewdashboardCommonQuerySection> {
  bool isManuallyResized = false;
  ValueNotifier<int> selectedIndex = ValueNotifier<int>(0);
  ValueNotifier<int> lineCountNotifier = ValueNotifier<int>(1);
  final List<String> tabs = ['tabler_icon_search', 'folder2', 'rounded_tick','rounded_cross','clear','battery'];
  double _textFieldWidth = 300;  // Default width
  ScrollController appBarController1= ScrollController();
  late HomeBloc homeBloc;
  // Controller to manage tooltips
  final Map<String, JustTheController> _tooltipControllers = {};
  JustTheController? _tooltipController;
  // Method to get or create a tooltip controller for a given index
  JustTheController _getTooltipController(String index) {
    return _tooltipControllers.putIfAbsent(index, () => JustTheController());
  }
  String deleteTooltipText="Delete";
  // Calculate the number of lines in the code
  int _calculateLines() {
    final text = QueryConstants.sqlQueryController.text;
    if (text.isEmpty) return 1;  // Always show at least one line

    final span = TextSpan(
      text: text,
      style: TextStyle(fontSize: 14, height: 2),  // Match TextField style
    );

    final tp = TextPainter(
      text: span,
      maxLines: null,  // Allow unlimited lines
      textDirection: TextDirection.ltr,
    );

    tp.layout(maxWidth: _textFieldWidth);  // Use dynamic width

    // Calculate the total number of visual lines
    return tp.computeLineMetrics().length;
  }
  @override
  void initState() {
    QueryConstants.sqlQueryController.text=QueryConstants.queryController.text;
    // Update the line count on initial load
    lineCountNotifier.value = _calculateLines();
    QueryConstants.sqlQueryController.addListener(() {
      // Update the line count whenever the text changes
      lineCountNotifier.value = _calculateLines();
    });
    homeBloc= BlocProvider.of<HomeBloc>(context,listen: false);
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppThemes.color4,
      ),
      height: double.infinity,
      width: double.infinity,
      child: ScrollConfiguration(
        behavior: MyCustomScrollBehavior(),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: ValueListenableBuilder<double>(
              valueListenable: Constants.querySectionHeight,
              builder: (context,querySectionHeights,child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 8,
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          _textFieldWidth = constraints.maxWidth;  // Dynamic width adjustment

                          return Padding(
                            padding: const EdgeInsets.only(left:12,right:0.0, top:10,),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Stack(
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        color: AppThemes.canvasBg,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          // Line Numbers
                                          ValueListenableBuilder<int>(
                                            valueListenable: lineCountNotifier,
                                            builder: (context, lineCount, child) {
                                              return Padding(
                                                padding:  EdgeInsets.only(left: 16.0, top: lineCount >1?12: 17, bottom: 11),
                                                child: Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: List.generate(
                                                    lineCount,
                                                        (index) => Text(
                                                      '${index + 1}',
                                                      style: TextStyle( color: AppThemes.color8, fontSize: 12, height: 2, fontWeight: FontWeight.w400),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                          // Code Editor (TextField)
                                          Expanded(
                                            child: Padding(
                                                padding: const EdgeInsets.only(right: 18.0, top: 4, bottom: 0),
                                                child: Column(
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    TextField(
                                                      controller: QueryConstants.sqlQueryController,
                                                      maxLines: null,  // Allow unlimited lines
                                                      style: TextStyle(
                                                          fontSize: 12,
                                                          height: 2,
                                                          fontWeight: FontWeight.w400
                                                      ),
                                                      decoration: InputDecoration(
                                                        border: InputBorder.none,
                                                        contentPadding: EdgeInsets.only(left: 11.0, right: 11.0, top:11, bottom: 11),
                                                        constraints: BoxConstraints(
                                                            minHeight: querySectionHeights
                                                        ),

                                                      ),
                                                      onChanged: (value) {
                                                        double basePadding = 22;
                                                        int lineCount = '\n'.allMatches(value).length + 1;
                                                        double lineHeight = 14 * 2; // fontSize * height
                                                        double calculatedHeight = (lineCount * lineHeight) + basePadding;

                                                        double newHeight = math.max(200, calculatedHeight);

                                                        // If user dragged manually, only allow auto-grow (not shrink)
                                                        if (isManuallyResized) {
                                                          if (newHeight > Constants.querySectionHeight.value) {
                                                            Constants.querySectionHeight.value = newHeight;
                                                          }
                                                        } else {
                                                          Constants.querySectionHeight.value = newHeight;
                                                        }
                                                      },
                                                      cursorColor: AppThemes.color9,
                                                    ),
                                                  ],
                                                )
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    ValueListenableBuilder<int>(
                                        valueListenable: lineCountNotifier,
                                        builder: (context, lineNo, child) {
                                          return Positioned(
                                            right:0,
                                            bottom:0,
                                            child: GestureDetector(
                                              onVerticalDragUpdate: (details) {
                                                isManuallyResized = true;
                                                double basePadding = 22;
                                                double lineHeight = 14 * 2; // fontSize * height
                                                double calculatedHeight = (lineNo * lineHeight) + basePadding;

                                                // Update height while dragging
                                                double newHeight = Constants.querySectionHeight.value +
                                                    details.primaryDelta!;
                                                newHeight = newHeight.clamp(
                                                    200,
                                                    MediaQuery.sizeOf(context).height -
                                                        100); // Min 100px, Max 500px

                                                if(newHeight>calculatedHeight){
                                                  Constants.querySectionHeight.value = newHeight;
                                                }

                                              },
                                              onVerticalDragEnd: (_) {
                                                Future.delayed(Duration(milliseconds: 500), () {
                                                  isManuallyResized = false;
                                                });
                                              },

                                              child: RSVGIcon(
                                                imageName: "left_angle_triangle",
                                                imagePath: "svg",
                                                height: 14.0,
                                                width: 12.0,
                                                color: AppThemes.color4, // Custom icon color
                                              ),
                                            ),
                                          );
                                        }
                                    ),
                                    /*Positioned(
                                      right:0,
                                      bottom:0,
                                      child: GestureDetector(
                                        onVerticalDragUpdate: (details) {
                                          // Update height while dragging
                                          double newHeight = Constants.querySectionHeight.value +
                                              details.primaryDelta!;
                                          newHeight = newHeight.clamp(
                                              200,
                                              MediaQuery.sizeOf(context).height -
                                                  100); // Min 100px, Max 500px
                                          Constants.querySectionHeight.value = newHeight;
                                        },
                                        child: RSVGIcon(
                                          imageName: "left_angle_triangle",
                                          imagePath: "svg",
                                          height: 14.0,
                                          width: 12.0,
                                          color: AppThemes.color7,
                                        ),
                                      ),
                                    ),*/
                                  ],
                                ),
                                ValueListenableBuilder<String>(
                                    valueListenable: QueryConstants.queryValidationMessage,
                                    builder: (context, value, child) {
                                      return Container(
                                        padding: const EdgeInsets.only(right: 12.0, top: 5, bottom: 5),
                                        child: value=="Query is valid!"?Container():
                                        Text(
                                          value,
                                          style: TextStyle(color: value=="Query is valid!" ? QueryColorConstants.color29BB81 : Theme.of(context).colorScheme.error,
                                              fontSize: 14, height: 2),
                                        ),
                                      );
                                    }
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 12, bottom: 12),
                                  child: ScrollConfiguration(
                                    behavior: MyCustomScrollBehavior(),
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          HoverBuilder(
                                              builder: (isHover) {
                                                return RContainerButton(
                                                  text: "Select*",
                                                  height: 31,
                                                  width: 82,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: isHover? AppThemes.color9 : AppThemes.color8, width: .8
                                                    ),
                                                    borderRadius: BorderRadius.circular(4.0),
                                                  ),
                                                  isIconSvg: false,
                                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                      fontWeight: FontWeight.w400,
                                                      color:  isHover? AppThemes.color9 : AppThemes.color8
                                                  ),
                                                  borderRadius: 4.0,
                                                  onPressed: () {
                                                    var text=QueryConstants.sqlQueryController.text;
                                                    QueryConstants.sqlQueryController.text=text+"Select *";
                                                  },
                                                );
                                              }
                                          ),
                                          SizedBox(width: 5,),
                                          HoverBuilder(
                                              builder: (isHover) {
                                                return RContainerButton(
                                                  text: "Select",
                                                  height: 31,
                                                  width: 76,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: isHover? AppThemes.color9 : AppThemes.color8, width: .8
                                                    ),
                                                    borderRadius: BorderRadius.circular(4.0),
                                                  ),
                                                  isIconSvg: false,
                                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                      fontWeight: FontWeight.w400,
                                                      color:  isHover? AppThemes.color9 : AppThemes.color8
                                                  ),
                                                  borderRadius: 4.0,
                                                  onPressed: () {
                                                    var text=QueryConstants.sqlQueryController.text;
                                                    QueryConstants.sqlQueryController.text=text+"Select";
                                                  },
                                                );
                                              }
                                          ),
                                          SizedBox(width: 5,),
                                          HoverBuilder(
                                              builder: (isHover) {
                                                return RContainerButton(
                                                  text: "Insert",
                                                  height: 31,
                                                  width: 73,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: isHover? AppThemes.color9 : AppThemes.color8, width: .8
                                                    ),
                                                    borderRadius: BorderRadius.circular(4.0),
                                                  ),
                                                  isIconSvg: false,
                                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                      fontWeight: FontWeight.w400,
                                                      color:  isHover? AppThemes.color9 : AppThemes.color8
                                                  ),
                                                  borderRadius: 4.0,
                                                  onPressed: () {
                                                    var text=QueryConstants.sqlQueryController.text;
                                                    QueryConstants.sqlQueryController.text=text+"Insert";
                                                  },
                                                );
                                              }
                                          ),
                                          SizedBox(width: 5,),
                                          HoverBuilder(
                                              builder: (isHover) {
                                                return RContainerButton(
                                                  text: "Update",
                                                  height: 31,
                                                  width: 82,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: isHover? AppThemes.color9 : AppThemes.color8, width: .8
                                                    ),
                                                    borderRadius: BorderRadius.circular(4.0),
                                                  ),
                                                  isIconSvg: false,
                                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                      fontWeight: FontWeight.w400,
                                                      color:  isHover? AppThemes.color9 : AppThemes.color8
                                                  ),
                                                  borderRadius: 4.0,
                                                  onPressed: () {
                                                    var text=QueryConstants.sqlQueryController.text;
                                                    QueryConstants.sqlQueryController.text=text+"Update";
                                                  },
                                                );
                                              }
                                          ),
                                          SizedBox(width: 5,),

                                          HoverBuilder(
                                              builder: (isHover) {
                                                return RContainerButton(
                                                  text: "Delete",
                                                  height: 31,
                                                  width: 82,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: isHover? AppThemes.color9 : AppThemes.color8, width: .8
                                                    ),
                                                    borderRadius: BorderRadius.circular(4.0),
                                                  ),
                                                  isIconSvg: false,
                                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                      fontWeight: FontWeight.w400,
                                                      color:  isHover? AppThemes.color9 : AppThemes.color8
                                                  ),
                                                  borderRadius: 4.0,
                                                  onPressed: () {
                                                    var text=QueryConstants.sqlQueryController.text;
                                                    QueryConstants.sqlQueryController.text=text+"Delete";
                                                  },
                                                );
                                              }
                                          ),
                                          SizedBox(width: 5,),

                                          HoverBuilder(
                                              builder: (isHover) {
                                                return RContainerButton(
                                                  text: "Where",
                                                  height: 31,
                                                  width: 70,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: isHover? AppThemes.color9 : AppThemes.color8, width: .8
                                                    ),
                                                    borderRadius: BorderRadius.circular(4.0),
                                                  ),
                                                  isIconSvg: false,
                                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                      fontWeight: FontWeight.w400,
                                                      color:  isHover? AppThemes.color9 : AppThemes.color8
                                                  ),
                                                  borderRadius: 4.0,
                                                  onPressed: () {
                                                    _insertText("Where");
                                                  },
                                                );
                                              }
                                          ),
                                          SizedBox(width: 5,),
                                          HoverBuilder(
                                              builder: (isHover) {
                                                return RContainerButton(
                                                  text: "From",
                                                  height: 31,
                                                  width: 70,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: isHover? AppThemes.color9 : AppThemes.color8, width: .8
                                                    ),
                                                    borderRadius: BorderRadius.circular(4.0),
                                                  ),
                                                  isIconSvg: false,
                                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                      fontWeight: FontWeight.w400,
                                                      color:  isHover? AppThemes.color9 : AppThemes.color8
                                                  ),
                                                  borderRadius: 4.0,
                                                  onPressed: () {
                                                    _insertText("From");
                                                  },
                                                );
                                              }
                                          ),
                                          SizedBox(width: 5,),
                                          HoverBuilder(
                                              builder: (isHover) {
                                                return RContainerButton(
                                                  text: "Table",
                                                  height: 31,
                                                  width: 70,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: isHover? AppThemes.color9 : AppThemes.color8, width: .8
                                                    ),
                                                    borderRadius: BorderRadius.circular(4.0),
                                                  ),
                                                  isIconSvg: false,
                                                  textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                      fontWeight: FontWeight.w400,
                                                      color:  isHover? AppThemes.color9 : AppThemes.color8
                                                  ),
                                                  borderRadius: 4.0,
                                                  onPressed: () {
                                                    _insertText("${Constants.tableName}");
                                                  },
                                                );
                                              }
                                          ),
                                          /*SizedBox(width: 5,),
                                                                                          HoverBuilder(
                                                                                              builder: (isHover) {
                                                                                              return RContainerButton(
                                                                                                text: "Get auto-saved query",
                                                                                                height: 31,
                                                                                                width: 165,
                                                                                                bgColor: isHover? AppThemes.color7 : AppThemes.color5,
                                                                                                color: AppThemes.color5,
                                                                                                borderRadius: 4.0,
                                                                                                isIconSvg: false,
                                                                                                textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                                                                  fontWeight: FontWeight.w400,
                                                                                                  color: AppThemes.color9,
                                                                                                ),
                                                                                                onPressed: () {

                                                                                                },
                                                                                              );
                                                                                            }
                                                                                          ),*/
                                          SizedBox(width: 5,),
                                          HoverBuilder(
                                              builder: (isHover) {
                                                return InkWell(
                                                  onTap:(){
                                                    QueryConstants.sqlQueryController.text="";
                                                    // _validateQuery(QueryConstants.sqlQueryController.text);
                                                  },
                                                  onHover: (isHovered) {
                                                    WidgetsBinding.instance.addPostFrameCallback((_) {
                                                      final controller = _getTooltipController("tooltip_length_delete");

                                                      try {
                                                        if (isHovered) {
                                                          if (_tooltipController != null && _tooltipController != controller) {
                                                            try {
                                                              _tooltipController?.hideTooltip();
                                                            } catch (_) {
                                                              // Ignore if previous tooltip wasn't ready
                                                            }
                                                          }
                                                          controller.showTooltip();
                                                          _tooltipController = controller;
                                                        } else {
                                                          controller.hideTooltip();
                                                          if (_tooltipController == controller) {
                                                            _tooltipController = null;
                                                          }
                                                        }
                                                      } catch (e) {
                                                        // Tooltip hasn't been attached yet — ignore
                                                      }
                                                    });
                                                  },
                                                  child: CommonToolTip(
                                                    key: ValueKey('tooltip_length_delete'),
                                                    controller: _getTooltipController("tooltip_length_delete"),
                                                    backgroundColor: AppThemes.color4,
                                                    text: deleteTooltipText,
                                                    preferredDirection: AxisDirection.up,
                                                    borderRadius: BorderRadius.circular(10),
                                                    elevation: 0.0,
                                                    boxShadow: [],
                                                    textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                      fontWeight: FontWeight.w400,
                                                      color: AppThemes.color9,
                                                    ),
                                                    child: Container(
                                                      height:30,
                                                      width: 32,
                                                      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 8),
                                                      decoration: BoxDecoration(
                                                        border: Border.all(
                                                            color: isHover? AppThemes.color9 : AppThemes.color8, width: .8
                                                        ),
                                                        borderRadius: BorderRadius.circular(4.0),
                                                      ),
                                                      child: RSVGIcon(
                                                        imageName: "deletes",
                                                        imagePath: "svg",
                                                        height: 14.0,
                                                        width: 12.0,
                                                        color: isHover? AppThemes.redHoverColor : AppThemes.color9, // Custom icon color
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              }
                                          ),
                                          SizedBox(width: 5,),
                                            /*HoverBuilder(
                                                builder: (isHover) {
                                                  return Container(
                                                    height:30,
                                                    width: 32,
                                                    padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                                    decoration: BoxDecoration(
                                                      color: isHover? AppThemes.color7 : AppThemes.color5,
                                                      borderRadius: BorderRadius.circular(4),
                                                    ),
                                                    child: RSVGIcon(
                                                      imageName: "clear",
                                                      imagePath: "svg",
                                                      height: 14.0,
                                                      width: 12.0,
                                                      color: AppThemes.color9, // Custom icon color
                                                    ),
                                                  );
                                                }
                                            ),*/
                                          SizedBox(width: 5,),
                                          BlocListener<HomeBloc, HomeState>(
                                            listenWhen: (previous, current) => previous.isStructureEditErrorMap[Constants.tableId] != current.isStructureEditErrorMap[Constants.tableId],
                                            listener: (context, state) {
                                              final isError = state.isStructureEditErrorMap[Constants.tableId] ?? false;
                                              print("isError::${isError}");
                                              if (isError==false) {
                                                widget.onGoTap!(0);
                                              }
                                            },
                                            child: BlocBuilder<HomeBloc, HomeState>(
                                                buildWhen: (previous, current) =>
                                                previous.isBrowseLoadingMap != current.isBrowseLoadingMap ||
                                                    previous.browseDataMap != current.browseDataMap,
                                                builder: (context, state) {
                                                  final isLoading = state.isBrowseLoadingMap[Constants.tableId] ?? false;
                                                  return isLoading?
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
                                                        innerPadding: EdgeInsets.only(left: 10,right: 10),
                                                        text: "Go",
                                                        height: 30,
                                                        width: 57,
                                                        bgColor: isHovered? AppThemes.blueHoverColor : AppThemes.fixColor3,
                                                        borderRadius: 4.0,
                                                        isIconSvg: false,
                                                        svgIconLeft: Padding(
                                                          padding: const EdgeInsets.only(left:5.0),
                                                          child: RSVGIcon(
                                                            imageName: "contact_plus",
                                                            imagePath: "svg",
                                                            color: AppThemes.fixColor1,
                                                            height: 15,
                                                            width: 15,
                                                          ),
                                                        ),
                                                        textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                                            fontWeight: FontWeight.w400,
                                                          color: AppThemes.fixColor1,
                                                        ),
                                                        onPressed: () {
                                                          //_validateQuery(QueryConstants.sqlQueryController.text);
                                                          homeBloc.add(
                                                            SQLDataEvent(params: {
                                                              "inputData": {
                                                                "db_name": Constants.dbName,
                                                                "table_name": Constants.tableName,
                                                                "table_id": Constants.tableId,
                                                                "limit": "25",
                                                                "page": "1",
                                                                "custom_query": QueryConstants.sqlQueryController.text,
                                                              }
                                                            }),
                                                          );
                                                        },
                                                      );
                                                    }
                                                  );
                                                }
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                )

                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    Expanded(
                      flex:2,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left:18.0, right:12, top: 10),
                              child: Container(
                                constraints: BoxConstraints(
                                  minHeight: 35,
                                  maxHeight: querySectionHeights,
                                ),
                                decoration: BoxDecoration(
                                  color: AppThemes.canvasBg,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: ScrollConfiguration(
                                  behavior: MyCustomScrollBehavior(),
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.vertical,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        BlocBuilder<HomeBloc, HomeState>(
                                            buildWhen: (previous, current) =>
                                            previous.columnListMap != current.columnListMap || previous.sqlColumnSelectionNode != current.sqlColumnSelectionNode
                                            || previous.isColumnLoadingMap!=current.isColumnLoadingMap || previous.isStructureLoadingMap!= current.isStructureLoadingMap,
                                            builder: (context, sqlColumnSelectionState) {
                                              if (sqlColumnSelectionState.isColumnLoadingMap[Constants.tableId] == true || sqlColumnSelectionState.isStructureLoadingMap[Constants.tableId] == true ) {
                                                return Container(
                                                  width: MediaQuery.sizeOf(context).width/8,
                                                  child: Align(
                                                    alignment: Alignment.center,
                                                    child: Padding(
                                                      padding: const EdgeInsets.only(top:4.0,bottom: 4.0,left: 4.0, right: 4.0),
                                                      child: SingleChildScrollView(
                                                        scrollDirection: Axis.horizontal,
                                                        child: SizedBox(
                                                          height: 24,
                                                          width: 24,
                                                          child: CircularProgressIndicator(
                                                            color:Theme.of(context).colorScheme.onPrimary,
                                                            strokeWidth: 3.0,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              }
                                              else if(sqlColumnSelectionState.columnListMap!=null && sqlColumnSelectionState.columnListMap.isNotEmpty && sqlColumnSelectionState.columnListMap[Constants.tableId]!=null){
                                                return  Column(
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    for (int i = 0; i < sqlColumnSelectionState.columnListMap[Constants.tableId]!.length; i++) ...[
                                                      buildTableColumns(i,sqlColumnSelectionState)
                                                    ],
                                                  ],
                                                );
                                              }
                                              else{
                                                return Container();
                                              }

                                            }
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                );
              }
          ),
        ),
      )
    );
  }

  Widget buildTableColumns(int i, HomeState state) {
    bool isSqlColumnSelection = state.sqlColumnSelectionNode[state.columnListMap[Constants.tableId]![i].id] ?? false;



    return Padding(
      padding: EdgeInsets.only(left:3.0, right:3.0,top: 3.0, bottom: i ==state.columnListMap[Constants.tableId]!.length-1? 3.0 : 0.0),
      child: GestureDetector(
        onTap: (){
          _insertText("${state.columnListMap[Constants.tableId]![i].name}");
          for(int i=0; i<state.columnListMap[Constants.tableId]!.length; i++){
            context.read<HomeBloc>().add(SqlColumnSelectionEvent(state.columnListMap[Constants.tableId]![i].id!, false));
          }
          context.read<HomeBloc>().add(SqlColumnSelectionEvent(state.columnListMap[Constants.tableId]![i].id!, true));

        },
        child: HoverBuilder(
            builder: (isHover) {
            return Container(
              width: MediaQuery.sizeOf(context).width/8,
              //width: 208,
              decoration: BoxDecoration(
                color: isHover? AppThemes.color7:ColorConstants.transparent,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(top:4.0,bottom: 4.0,left: 4.0, right: 4.0),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: RText(
                      text: state.columnListMap[Constants.tableId]![i].name!,
                      style: TextStyleTypography.typoNormalStyle12.copyWith(
                          fontWeight: FontWeight.w400,
                          color: Theme.of(context).colorScheme.onPrimary
                      ),
                    ),
                  ),
                ),
              ),
            );
          }
        ),
      ),
    );
  }

  void _insertText(String textToInsert) {
    final text = QueryConstants.sqlQueryController.text;
    final selection = QueryConstants.sqlQueryController.selection;

    // If there's no valid cursor position, append to the end
    final isValidSelection = selection.start >= 0 && selection.end >= 0;

    final start = isValidSelection ? selection.start : text.length;
    final end = isValidSelection ? selection.end : text.length;

    final newText = text.replaceRange(start, end, textToInsert);
    final newSelectionIndex = start + textToInsert.length;

    QueryConstants.sqlQueryController.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: newSelectionIndex),
    );
  }

  void _validateQuery(String query) {
    final engine = sql.SqlEngine();

    // Get state from Bloc
    final state = BlocProvider.of<HomeBloc>(context).state;

    if (state.tableModelClassList.isEmpty) {
      QueryConstants.queryValidationMessage.value = 'No tables found.';
      return;
    }

    // Register all tables
    for (final tableModel in state.tableModelClassList) {
      final columns = tableModel.columnModelClass.map((col) {
        final columnType = _mapToBasicType(col.columnType);
        final columnName = col.columnName;
        return sql.TableColumn(
          columnName,
          sql.ResolvedType(type: columnType),
        );
      }).toList();

      final table = sql.Table(
        name: tableModel.tableName,
        resolvedColumns: columns,
      );

      engine.registerTable(table);
    }

    // Validate the query
    final result = engine.analyze(query);

    if (result.errors.isEmpty) {
      QueryConstants.queryValidationMessage.value = "Query is valid!";
    } else {
      QueryConstants.queryValidationMessage.value = "Invalid SQL:\n" +
          result.errors.map((e) => e.message).join("\n");
    }
  }

  sql.BasicType _mapToBasicType(String type) {
    switch (type.toUpperCase()) {
      case 'INT':
      case 'TINYINT':
      case 'SMALLINT':
      case 'MEDIUMINT':
      case 'BIGINT':
      case 'YEAR':
      case 'BOOLEAN':
      case 'BIT':
      case 'SERIAL':
        return sql.BasicType.int;

      case 'DECIMAL':
      case 'FLOAT':
      case 'DOUBLE':
      case 'REAL':
        return sql.BasicType.real;

      case 'VARCHAR':
      case 'CHAR':
      case 'TEXT':
      case 'TINYTEXT':
      case 'MEDIUMTEXT':
      case 'LONGTEXT':
      case 'ENUM':
      case 'SET':
      case 'JSON':
      case 'DATE':
      case 'DATETIME':
      case 'TIMESTAMP':
      case 'TIME':
        return sql.BasicType.text;

    // Unsupported binary/geospatial types – fallback as text or ignore
      case 'BINARY':
      case 'VARBINARY':
      case 'TINYBLOB':
      case 'BLOB':
      case 'MEDIUMBLOB':
      case 'LONGBLOB':
      case 'GEOMETRY':
      case 'POINT':
      case 'LINESTRING':
      case 'POLYGON':
      case 'MULTIPOINT':
      case 'MULTILINESTRING':
      case 'MULTIPOLYGON':
      case 'GEOMETRYCOLLECTION':
        return sql.BasicType.text; // or throw UnsupportedError if needed

      default:
        return sql.BasicType.text; // fallback
    }
  }

  void extractQueryParts(String query) {
    //Clean the query to handle line breaks, tabs, and multiple spaces
    query = query.replaceAll(RegExp(r'\s+'), ' ').trim();
    String? firstWord;
    String? tableName;
    List<String> columnList=[];
    List<Map<String, String>> orderByList = [];
    List<String> groupByColumns = [];
    List<String> havingConditions = [];

    print('First query: $query');
    final lowerQuery = query.toLowerCase();

    final fromIndex = lowerQuery.indexOf(' from ');
    final groupByIndex = lowerQuery.indexOf(' group by ');
    final havingIndex = lowerQuery.indexOf(' having ');
    final orderByIndex = lowerQuery.indexOf(' order by ');

    if (query.trim().isNotEmpty) {
      firstWord = query.split(RegExp(r'\s+'))[0];
    }

    if (fromIndex != -1) {
      final selectIndex = lowerQuery.indexOf('select') + 6;
      final rawColumnList = query.substring(selectIndex, fromIndex).trim();

      columnList = rawColumnList.split(',').map((col) => col.trim()).toList();

      int tableEndIndex = query.length;
      if (groupByIndex != -1) {
        tableEndIndex = groupByIndex;
      } else if (havingIndex != -1) {
        tableEndIndex = havingIndex;
      } else if (orderByIndex != -1) {
        tableEndIndex = orderByIndex;
      }

      final afterFrom = query.substring(fromIndex + 6, tableEndIndex).trim();
      final tableNameParts = afterFrom.split(RegExp(r'\s+'));
      if (tableNameParts.isNotEmpty) {
        tableName = tableNameParts[0];
      }
    }

    if (groupByIndex != -1) {
      int groupByEnd = (havingIndex != -1)
          ? havingIndex
          : (orderByIndex != -1 ? orderByIndex : query.length);
      String groupByClause = query.substring(groupByIndex + 9, groupByEnd).trim();

      if (groupByClause.endsWith(';')) {
        groupByClause = groupByClause.substring(0, groupByClause.length - 1).trim();
      }

      groupByColumns = groupByClause.split(',').map((col) => col.trim()).toList();
    }

    if (havingIndex != -1) {
      int havingEnd = (orderByIndex != -1) ? orderByIndex : query.length;
      String rawHaving = query.substring(havingIndex + 7, havingEnd).trim();

      if (rawHaving.endsWith(';')) {
        rawHaving = rawHaving.substring(0, rawHaving.length - 1).trim();
      }

      // Split by AND/OR (case insensitive), keep them as part of conditions
      final parts = rawHaving.split(RegExp(r'\s+(AND|OR)\s+', caseSensitive: false));
      for (int i = 0; i < parts.length; i++) {
        havingConditions.add(parts[i].trim());
      }
    }

    if (orderByIndex != -1) {
      String orderByClause = query.substring(orderByIndex + 9).trim();
      if (orderByClause.endsWith(';')) {
        orderByClause = orderByClause.substring(0, orderByClause.length - 1).trim();
      }

      final orderings = orderByClause.split(',');

      for (var part in orderings) {
        final parts = part.trim().split(RegExp(r'\s+'));
        if (parts.isNotEmpty) {
          final column = parts[0];
          final order = (parts.length > 1) ? parts[1].toUpperCase() : 'ASC';
          orderByList.add({'column': column, 'order': order});
        }
      }
    }

    // Print results
    print('First word: $firstWord');
    print('Column list: $columnList');
    print('Table name: $tableName');
    print('Group By Columns: $groupByColumns');
    print('Having Conditions: $havingConditions');
    print('Order By List: $orderByList');
  }

}





