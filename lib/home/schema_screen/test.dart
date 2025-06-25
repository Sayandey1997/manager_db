import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/Common/helper/hover_builder.dart';
import 'package:quick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/bloc/home_state.dart';
import 'package:quick_diagram/home/editor_dashboard/common_view/custom_delete_dialog.dart';
import 'package:quick_diagram/home/schema_screen/l_shape_arrow_painter.dart';
import 'package:quick_diagram/home/schema_screen/model/table_column_height_width_model.dart';
import 'package:quick_diagram/home/schema_screen/model/table_details_model.dart';
import 'package:quick_diagram/home/schema_screen/schema_common_column.dart';
import 'package:quick_diagram/home/schema_screen/model/dot_pan_end_model.dart';
import 'package:quick_diagram/home/schema_screen/model/hover_arrow_model.dart';
import 'package:quick_diagram/home/schema_screen/model/node_tap_model.dart';
import 'package:quick_diagram/home/schema_screen/model/path_relationShip_model.dart';
import 'package:quick_diagram/home/schema_screen/model/position_dot_type_model.dart';
import 'package:quick_diagram/home/schema_screen/model/selection_arrow_model.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/model/table_model_class.dart';
import 'package:quick_diagram/home/schema_screen/model/table_position_model.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/r_widget/r_container.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';


Map<String, List<List<NodeTapModel?>>> nodeTapModelWithRelationPaths = {};
Map<String, List<TablePositionModel>> currentPositions = {};
final ValueNotifier<List<List<PositionDotTypeModel>>> dotPositionsNotifier = ValueNotifier<List<List<PositionDotTypeModel>>>([]);
final ValueNotifier<List<DotPanEndModel?>> dotPanEndNotifier = ValueNotifier<List<DotPanEndModel?>>([]);
final ValueNotifier<List<TablePositionModel>> liveTablePositions = ValueNotifier([]);
final Map<String, ValueNotifier<Offset>> liveTableOffsets = {};
class SchemaScreen extends StatefulWidget {
  final Function(bool isCreateTable)? onCreateTable;
  final void Function(bool?)? onMaxTapped;
  final double leftPanelWidth;

  SchemaScreen({super.key,this.onCreateTable,this.onMaxTapped, required this.leftPanelWidth});

  @override
  State<SchemaScreen> createState() => _SchemaScreenState();
}

class _SchemaScreenState extends State<SchemaScreen> with TickerProviderStateMixin, WidgetsBindingObserver {

  ValueNotifier<bool> _selectionMax = ValueNotifier<bool>(false);


  List<NodeTapModel?> nodeTapNotifier= [];
  Offset? dragStartOffset;
  int? draggingIndex;
  String? draggingTableId;
  final ScrollController _horizontalScrollController = ScrollController();
  final ScrollController _verticalScrollController = ScrollController();
  final TransformationController transformationController = TransformationController();
  OverlayEntry? _overlayEntry;

  late HomeBloc homeBloc;

  @override
  void initState() {
    super.initState();
    homeBloc = BlocProvider.of<HomeBloc>(context, listen: false);
    transformationController.addListener(_onTransformChanged);
  }
  void _onTransformChanged() {
    if (_overlayEntry != null) {
      _hideTooltip();
    }
  }
  @override
  void dispose() {
    transformationController.removeListener(_onTransformChanged);
    transformationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.transparent,
      body: Stack(
        children: [
          Container(
            color: ColorConstants.transparent,
            height: double.infinity,
            width: double.infinity,
            child: Column(
              children: [
                Expanded(
                  child: RContainer(
                      color: ColorConstants.transparent,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        controller: _verticalScrollController,
                        child: Column(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    schemaWidget(),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ]),
                      )),
                ),
              ],
            ),
          ),
          ValueListenableBuilder<bool>(
              valueListenable: _selectionMax,
              builder: (context,selectionMax,child) {
                return Padding(
                  padding: const EdgeInsets.only(top:18.0,right: 18.0),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: HoverBuilder(
                        builder: (isHovered) {
                          return InkWell(
                              splashColor: ColorConstants.transparent,
                              hoverColor: ColorConstants.transparent,
                              highlightColor: Colors.transparent,
                              onTap: (){
                                _selectionMax.value = !_selectionMax.value;
                                widget.onMaxTapped!(_selectionMax.value);
                              },
                              child: selectionMax?
                              RContainer(
                                bgColor: isHovered?AppThemes.color7:AppThemes.color4,
                                borderRadius: 4.0,
                                paddingLeft: 7,
                                paddingRight: 7,
                                paddingBottom: 7,
                                paddingTop: 7,
                                child: RSVGIcon(
                                  imageName: "min_icon",
                                  imagePath: "svg",
                                  height: 14.0,
                                  width: 14.0,
                                  color: AppThemes.color8,
                                ),
                              ):
                              RContainer(
                                bgColor: isHovered?AppThemes.color7:AppThemes.color4,
                                borderRadius: 4.0,
                                paddingLeft: 7,
                                paddingRight: 7,
                                paddingBottom: 7,
                                paddingTop: 7,
                                child: RSVGIcon(
                                  imageName: "max_icons",
                                  imagePath: "svg",
                                  height: 14.0,
                                  width: 14.0,
                                  color: AppThemes.color8,
                                ),
                              )
                          );
                        }
                    ),
                  ),
                );
              }
          ),
        ],
      ),
    );
  }

  Widget schemaWidget() {
    return ScrollConfiguration(
        behavior: MyCustomScrollBehavior(),
        child: BlocBuilder<HomeBloc, HomeState>(
            buildWhen: (previous, current) => previous.tableColumnHeightWidth != current.tableColumnHeightWidth||
                previous.databaseDetails != current.databaseDetails
                || previous.isSchemaLoading != current.isSchemaLoading || previous.tablePositions!= current.tablePositions,
            builder: (context,state) {
              if (state.isSchemaLoading == true) {
                return Container(
                  height: MediaQuery.sizeOf(context).height,
                  child: Center(
                    child: SizedBox(
                      height: 24,
                      width: 24,
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(AppThemes.color8),
                      ),
                    ),
                  ),
                );
              }
              else if (state.databaseDetails!=null && state.databaseDetails!.tables!=null && state.databaseDetails!.tables!.isNotEmpty) {
                var dbId=state.databaseDetails!.id;
                var columnHeightWidth= state.tableColumnHeightWidth;
                var currentPositions= state.tablePositions[dbId];


                // Calculate dynamic dimensions
                double maxX = MediaQuery.sizeOf(context).width, maxY = MediaQuery.sizeOf(context).height;
                for (int i = 0; i < currentPositions!.length; i++) {
                  final position = currentPositions[i];
                  final size = columnHeightWidth![i];
                  maxX = max(maxX, position.positionOffset.dx + size.tableColumnHeightWidth.width);
                  maxY = max(maxY, position.positionOffset.dy + size.tableColumnHeightWidth.height);
                }
                return SingleChildScrollView(
                  controller: _horizontalScrollController,
                  physics: NeverScrollableScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  child:  state.databaseDetails != null && state.databaseDetails!.tables != null ?
                  Container(
                      height: maxY + 10,
                      width: maxX + 10,
                      child: InkWell(
                        splashColor: ColorConstants.transparent,
                        highlightColor: ColorConstants.transparent,
                        hoverColor: ColorConstants.transparent,
                        onTap: () {
                          var homeState = homeBloc.state;

                          //for unSelection of all tap arrows
                          final getNodeTapModelWithRelationPath = List<List<NodeTapModel?>>.from(homeState.nodeTapModelWithRelationPath ?? []);
                          for (int index = 0; index < getNodeTapModelWithRelationPath.length; index++){
                            BlocProvider.of<HomeBloc>(context).add(SelectionTapArrow(SelectionArrowModel(index, false)));
                          }
                          //for unSelection of all pulling arrows
                          final getNodePullModelWithRelationPath = List<DotPanEndModel>.from(homeState.dotPanEndNotifierState ?? []);
                          for (int index = 0; index < getNodePullModelWithRelationPath.length; index++){
                            BlocProvider.of<HomeBloc>(context).add(SelectionPullingArrow(SelectionArrowModel(index, false)));
                          }
                          //for unSelection of all tables
                          BlocProvider.of<HomeBloc>(context).add(SelectTableEvent(selectedSchemaTableModel: null));

                          if (_overlayEntry != null){
                            _hideTooltip();
                          }

                          widget.onCreateTable!(false);
                        },
                        child: Center(
                          child: InteractiveViewer(
                            boundaryMargin: const EdgeInsets.all(double.infinity),
                            minScale: 0.01,
                            maxScale: 3.0,
                            clipBehavior: Clip.hardEdge,
                            transformationController: transformationController,
                            child: Stack(
                              children: [
                                ValueListenableBuilder<List<TablePositionModel>>(
                                    valueListenable: liveTablePositions,
                                    builder: (context, offsetPosition, _) {
                                      var offsetPositions = offsetPosition;
                                      return BlocBuilder<HomeBloc, HomeState>(
                                        builder: (context, state) {
                                          // Render all arrow paths
                                          return Stack(
                                            children: [
                                              for (int index = 0; index < state.nodeTapModelWithRelationPath.length; index++)
                                                (() {
                                                  final _nodeTapNotifier = state.nodeTapModelWithRelationPath[index];
                                                  int firstTableIndex =findTableIndex(offsetPositions,_nodeTapNotifier.first!.tableId);
                                                  int lastTableIndex =findTableIndex(offsetPositions,_nodeTapNotifier.last!.tableId);
                                                  int firstNodeIndex= findTableNodeIndex( state.databaseDetails!.tables!,_nodeTapNotifier.first!.tableId,_nodeTapNotifier.first!.columnId);
                                                  int lastNodeIndex= findTableNodeIndex( state.databaseDetails!.tables!,_nodeTapNotifier.last!.tableId,_nodeTapNotifier.last!.columnId);
                                                  if (_nodeTapNotifier.isEmpty) {
                                                    return Container();
                                                  }
                                                  else {
                                                    return Listener(
                                                      onPointerHover: (details) {
                                                        final localPosition = details.localPosition;
                                                        final painter = LShapeArrowPainter(
                                                          start: offsetPositions[firstTableIndex].positionOffset + Offset(202, (27 + (firstNodeIndex + 1) * 36)),
                                                          end: offsetPositions[lastTableIndex].positionOffset + Offset(0, (27 + (lastNodeIndex + 1) * 36)),
                                                          positions: offsetPositions,
                                                          obstacles: columnHeightWidth,
                                                          tableWidth: columnHeightWidth[0].tableColumnHeightWidth.width,
                                                          selectionColor: AppThemes.appBlueColor,
                                                          hoverPathColor: AppThemes.appBlueColor,
                                                          strokeColor: AppThemes.color8,
                                                        );

                                                        if (!painter.hitTest(localPosition)) {
                                                          BlocProvider.of<HomeBloc>(context).add(HoverArrow(HoverArrowModel(index, true)));
                                                        }
                                                      },
                                                      child: GestureDetector(
                                                          key: ValueKey(index),
                                                          onTapDown: (details) {
                                                            var homeState = homeBloc.state;
                                                            // Convert global position to local position
                                                            final localPosition = details.localPosition;
                                                            // Perform hit testing
                                                            final painter = LShapeArrowPainter(
                                                              start: offsetPositions[firstTableIndex].positionOffset + Offset(202, (27 + (firstNodeIndex + 1) * 36)),
                                                              end: offsetPositions[lastTableIndex].positionOffset + Offset(0, (27 + (lastNodeIndex + 1) * 36)),
                                                              positions: offsetPositions,
                                                              obstacles: columnHeightWidth,
                                                              tableWidth: columnHeightWidth[0].tableColumnHeightWidth.width,
                                                              selectionColor: AppThemes.appBlueColor,
                                                              hoverPathColor: AppThemes.appBlueColor,
                                                              strokeColor: AppThemes.color8,
                                                            );

                                                            if (!painter.hitTest(localPosition)) {
                                                              if (_overlayEntry != null){
                                                                _hideTooltip();
                                                              }

                                                              //for unSelection of all pulling arrows
                                                              final getNodePullModelWithRelationPath = List<DotPanEndModel>.from(homeState.dotPanEndNotifierState ?? []);
                                                              for (int index = 0; index < getNodePullModelWithRelationPath.length; index++){
                                                                BlocProvider.of<HomeBloc>(context).add(SelectionPullingArrow(SelectionArrowModel(index, false)));
                                                              }

                                                              BlocProvider.of<HomeBloc>(context).add(SelectionTapArrow(SelectionArrowModel(index, true)));
                                                              _showTooltip(context, localPosition, index, "tapConnect", dbId, homeState);

                                                            }
                                                          },
                                                          child: BlocBuilder<HomeBloc, HomeState>(
                                                              builder: (context, state) {
                                                                String savedRelation = '1:1';
                                                                if (state.nodeTapModelWithRelationPath != null) {
                                                                  var tapModelList = state.nodeTapModelWithRelationPath[index];
                                                                  if (tapModelList.first != null) {
                                                                    savedRelation = tapModelList.first!.relation;
                                                                  }
                                                                }

                                                                return CustomPaint(
                                                                  painter: LShapeArrowPainter(
                                                                    start: offsetPositions[firstTableIndex].positionOffset + Offset(202, (27 + (firstNodeIndex + 1) * 36)),
                                                                    end: offsetPositions[lastTableIndex].positionOffset + Offset(0, (27 + (lastNodeIndex + 1) * 36)),
                                                                    positions: offsetPositions,
                                                                    obstacles: columnHeightWidth,
                                                                    tableWidth: columnHeightWidth[0].tableColumnHeightWidth.width,
                                                                    isHovered:
                                                                    (state.hoverArrowTapModel != null && state.hoverArrowTapModel!.hoverIndex == index && state.hoverArrowTapModel!.isHovered == true),
                                                                    isSelected: (state.selectionArrowTapModel != null && state.selectionArrowTapModel!.selectionIndex == index && state.selectionArrowTapModel!.isSelected == true),
                                                                    relation: savedRelation,
                                                                    selectionColor: AppThemes.appBlueColor,
                                                                    hoverPathColor: AppThemes.appBlueColor,
                                                                    strokeColor: AppThemes.color8,
                                                                  ),
                                                                  child: Container(),
                                                                );
                                                              })),
                                                    );
                                                  }
                                                })(),
                                            ],
                                          );
                                        },
                                      );
                                    }
                                ),
                                ValueListenableBuilder<bool>(
                                    valueListenable: _selectionMax,
                                    builder: (context, selectionMax, child) {
                                      return ValueListenableBuilder<List<List<PositionDotTypeModel>>>(
                                        valueListenable: dotPositionsNotifier,
                                        builder: (context, allDotGroups, child) {
                                          return ValueListenableBuilder<List<DotPanEndModel?>>(
                                            valueListenable: dotPanEndNotifier,
                                            builder: (context, allPanEnds, child) {
                                              // Render all arrow paths
                                              return ValueListenableBuilder<List<TablePositionModel>>(
                                                  valueListenable: liveTablePositions,
                                                  builder: (context, offsetPosition, _) {
                                                    var offsetPositions = offsetPosition;
                                                    return Stack(
                                                      children: [
                                                        for (int index = 0; index < allDotGroups.length; index++)
                                                          (() {
                                                            final dotOffset = allDotGroups[index];
                                                            final _dotPanEndNotifier = allPanEnds[index];


                                                            if (dotOffset.isEmpty) return Container();

                                                            if (_dotPanEndNotifier == null) {
                                                              var horizontalScrollOffset = _horizontalScrollController.offset;
                                                              var verticalScrollOffset = _verticalScrollController.offset;

                                                              final matrix = transformationController.value;
                                                              final scale = matrix.getMaxScaleOnAxis();
                                                              final translation = matrix.getTranslation();

                                                              Offset adjustedStart;
                                                              Offset adjustedEnd;
                                                              double translationX = translation.x;
                                                              double translationY = translation.y;
                                                              double firstOffsetX = dotOffset.first.offset.dx;
                                                              double firstOffsetY = dotOffset.first.offset.dy;
                                                              double lastOffsetX = dotOffset.last.offset.dx;
                                                              double lastOffsetY = dotOffset.last.offset.dy;

                                                              if (dotOffset.first.dotType == "left") {
                                                                adjustedStart = Offset(
                                                                  (firstOffsetX -(selectionMax?0:(widget.leftPanelWidth)) - translationX) / scale + horizontalScrollOffset / scale,
                                                                  (firstOffsetY - (scale >= 1.0 ? 50 : 55) - translationY) / scale + verticalScrollOffset / scale,
                                                                );
                                                                adjustedEnd = Offset(
                                                                  (lastOffsetX -(selectionMax?0:(widget.leftPanelWidth)) - translationX) / scale + horizontalScrollOffset / scale,
                                                                  (lastOffsetY - (scale >= 1.0 ? 50 : 55) - translationY) / scale + verticalScrollOffset / scale,
                                                                );
                                                              } else {
                                                                adjustedStart = Offset(
                                                                  ((firstOffsetX-(selectionMax?-182:(widget.leftPanelWidth-182)) - translationX) / scale + horizontalScrollOffset / scale) +
                                                                      (scale >= 1.0 ? greaterScaleInterpolateValue(scale) : lessScaleInterpolateValue(scale)),
                                                                  ((firstOffsetY - (scale >= 1.0 ? 50 : 55) - translationY) / scale + verticalScrollOffset / scale),
                                                                );
                                                                adjustedEnd = Offset(
                                                                  ((lastOffsetX-(selectionMax?-182:(widget.leftPanelWidth-182)) - translationX) / scale + horizontalScrollOffset / scale) +
                                                                      (scale >= 1.0 ? greaterScaleInterpolateValue(scale) : lessScaleInterpolateValue(scale)),
                                                                  ((lastOffsetY - (scale >= 1.0 ? 50 : 55) - translationY) / scale + verticalScrollOffset / scale),
                                                                );
                                                              }

                                                              return CustomPaint(
                                                                painter: LShapeArrowPainter(
                                                                  start: adjustedStart,
                                                                  end: adjustedEnd,
                                                                  positions: offsetPositions,
                                                                  obstacles: columnHeightWidth,
                                                                  tableWidth: columnHeightWidth[0].tableColumnHeightWidth.width,
                                                                  isTemporaryPath: true,
                                                                  selectionColor: AppThemes.appBlueColor,
                                                                  hoverPathColor: AppThemes.appBlueColor,
                                                                  strokeColor: AppThemes.color8,
                                                                ),
                                                              );
                                                            }
                                                            else {
                                                              if (_dotPanEndNotifier.dotType == "draw") {
                                                                int firstTableIndex =findTableIndex(offsetPositions,dotOffset.first.tableId);
                                                                int lastTableIndex =findTableIndex(offsetPositions,_dotPanEndNotifier.tableId);
                                                                int firstNodeIndex= findTableNodeIndex( state.databaseDetails!.tables!,dotOffset.first.tableId,dotOffset.first.columnId);
                                                                int lastNodeIndex= findTableNodeIndex( state.databaseDetails!.tables!,_dotPanEndNotifier.tableId,_dotPanEndNotifier.columnId);

                                                                if(_dotPanEndNotifier.schemaIndex == dotOffset.first.schemaIndex) {
                                                                  return Container();
                                                                }
                                                                return Listener(
                                                                  onPointerHover: (details) {
                                                                    final localPosition = details.localPosition;
                                                                    final painter = LShapeArrowPainter(
                                                                      start: offsetPositions[firstTableIndex].positionOffset +
                                                                          Offset(202, (27 + (firstNodeIndex+ 1) * 36)),
                                                                      end: offsetPositions[lastTableIndex].positionOffset +
                                                                          Offset(0, (27 + (lastNodeIndex + 1) * 36)),
                                                                      positions: offsetPositions,
                                                                      obstacles: columnHeightWidth,
                                                                      tableWidth: columnHeightWidth[0].tableColumnHeightWidth.width,
                                                                      selectionColor: AppThemes.appBlueColor,
                                                                      hoverPathColor: AppThemes.appBlueColor,
                                                                      strokeColor: AppThemes.color8,
                                                                    );

                                                                    if (!painter.hitTest(localPosition)) {
                                                                      BlocProvider.of<HomeBloc>(context).add(HoverPullingArrow(HoverArrowModel(index, true)));
                                                                    }
                                                                  },
                                                                  child: GestureDetector(
                                                                    key: ValueKey(index),
                                                                    onTapDown: (details) {
                                                                      var homeState = homeBloc.state;
                                                                      // Convert global position to local position
                                                                      final localPosition = details.localPosition;
                                                                      // Perform hit testing
                                                                      final painter = LShapeArrowPainter(
                                                                        start: offsetPositions[firstTableIndex].positionOffset +
                                                                            Offset(202, (27 + (firstNodeIndex+ 1) * 36)),
                                                                        end: offsetPositions[lastTableIndex].positionOffset +
                                                                            Offset(0, (27 + (lastNodeIndex + 1) * 36)),
                                                                        positions: offsetPositions,
                                                                        obstacles: columnHeightWidth,
                                                                        tableWidth: columnHeightWidth[0].tableColumnHeightWidth.width,
                                                                        selectionColor: AppThemes.appBlueColor,
                                                                        hoverPathColor: AppThemes.appBlueColor,
                                                                        strokeColor: AppThemes.color8,
                                                                      );

                                                                      if (!painter.hitTest(localPosition)) {
                                                                        if (_overlayEntry != null){
                                                                          _hideTooltip();
                                                                        }
                                                                        //for unSelection of all tap arrows
                                                                        final getNodeTapModelWithRelationPath = List<List<NodeTapModel?>>.from(homeState.nodeTapModelWithRelationPath ?? []);
                                                                        for (int index = 0; index < getNodeTapModelWithRelationPath.length; index++){
                                                                          BlocProvider.of<HomeBloc>(context).add(SelectionTapArrow(SelectionArrowModel(index, false)));
                                                                        }

                                                                        BlocProvider.of<HomeBloc>(context).add(SelectionPullingArrow(SelectionArrowModel(index, true)));
                                                                        _showTooltip(context,localPosition,index,"pullConnect", dbId, homeState);

                                                                      }
                                                                    },
                                                                    child: BlocBuilder<HomeBloc, HomeState>(
                                                                        builder: (context, state) {
                                                                          String savedRelation = '1:1';
                                                                          if(state.dotPanEndNotifierState!=null){
                                                                            if(state.dotPanEndNotifierState.length > index){
                                                                              var tapModelList =  state.dotPanEndNotifierState[index];
                                                                              if(tapModelList!= null){
                                                                                savedRelation = tapModelList.relation;
                                                                              }
                                                                            }

                                                                          }
                                                                          return CustomPaint(
                                                                            painter: LShapeArrowPainter(
                                                                              start: offsetPositions[firstTableIndex].positionOffset +
                                                                                  Offset(202, (27 + (firstNodeIndex+ 1) * 36)),
                                                                              end: offsetPositions[lastTableIndex].positionOffset +
                                                                                  Offset(0, (27 + (lastNodeIndex + 1) * 36)),
                                                                              positions: offsetPositions,
                                                                              obstacles: columnHeightWidth,
                                                                              tableWidth: columnHeightWidth[0].tableColumnHeightWidth.width,
                                                                              isSelected: (state.selectionArrowPullModel != null && state.selectionArrowPullModel!.selectionIndex == index && state.selectionArrowPullModel!.isSelected == true),
                                                                              isHovered: ( state.hoverArrowPullModel != null && state.hoverArrowPullModel!.hoverIndex == index && state.hoverArrowPullModel!.isHovered == true),
                                                                              relation: savedRelation,
                                                                              selectionColor: AppThemes.appBlueColor,
                                                                              hoverPathColor: AppThemes.appBlueColor,
                                                                              strokeColor: AppThemes.color8,
                                                                            ),
                                                                            child: Container(),
                                                                          );
                                                                        }
                                                                    ),
                                                                  ),
                                                                );
                                                              } else {
                                                                return Container();
                                                              }
                                                            }
                                                          })(),
                                                      ],
                                                    );
                                                  }
                                              );


                                            },
                                          );
                                        },
                                      );
                                    }
                                ),
                                // Draw schema tables
                                ...List.generate(
                                  state.databaseDetails!.tables!.length,
                                      (index) {
                                    final schema =  state.databaseDetails!.tables![index];
                                    final GlobalKey _schemaColumnKey = GlobalKey();
                                    return ValueListenableBuilder<Offset>(
                                        valueListenable: liveTableOffsets[schema.id]!,
                                        builder: (context, offset, child) {
                                          return Positioned(
                                            left: offset.dx,
                                            top: offset.dy,
                                            child: child??Container(),
                                          );
                                        },
                                        child: RepaintBoundary(
                                          child: GestureDetector(
                                            onPanStart: (details) => _onPanStart(index, details, state.databaseDetails!.id, currentPositions),
                                            onPanUpdate:(details) => _onPanUpdate(schema.id??"",details,state.databaseDetails!.id),
                                            onPanEnd:(details) => _onPanEnd(schema.id??"",details, state.databaseDetails!.id, columnHeightWidth[index]),
                                            child: Builder(
                                              builder: (context) {
                                                WidgetsBinding.instance.addPostFrameCallback((_) {
                                                  final renderBox = _schemaColumnKey.currentContext?.findRenderObject() as RenderBox?;
                                                  if (renderBox != null) {
                                                    columnHeightWidth[index] = columnHeightWidth[index].copyWith(tableColumnHeightWidth: renderBox.size);
                                                  }
                                                });
                                                return SchemaCommonColumn(
                                                  key: _schemaColumnKey,
                                                  selectionSchemaTable: schema,
                                                  schemaIndex: index,
                                                  allTable: state.databaseDetails!.tables,
                                                  dbId: state.databaseDetails!.id,
                                                  onDotPanStart:({required Offset dotPosition,required String dotType,required int schemaIndex,required int nodeIndex}){},
                                                  onDotPanUpdate: (
                                                      {required Offset dotPosition,required String dotType,required int schemaIndex,required int nodeIndex,required String tableId,required String columnId,required String dbId}) {
                                                    nodeTapNotifier=[];
                                                    // Add the dot to the most recent group or start a new one
                                                    if (dotPositionsNotifier.value.isEmpty || dotPanEndNotifier.value.last != null) {
                                                      // Start a new group
                                                      dotPositionsNotifier.value = [
                                                        ...dotPositionsNotifier.value,
                                                        [PositionDotTypeModel(offset: dotPosition, dotType: dotType, schemaIndex: schemaIndex, nodeIndex: nodeIndex,tableId: tableId,columnId: columnId)]
                                                      ];
                                                      dotPanEndNotifier.value = [
                                                        ...dotPanEndNotifier.value,
                                                        null // Placeholder for the current pan-end model
                                                      ];
                                                    } else {
                                                      // Add to the current group
                                                      final updatedPositions = List<List<PositionDotTypeModel>>.from(dotPositionsNotifier.value);
                                                      updatedPositions.last.add(PositionDotTypeModel(offset: dotPosition, dotType: dotType, schemaIndex: schemaIndex, nodeIndex: nodeIndex, tableId: tableId, columnId: columnId));
                                                      dotPositionsNotifier.value = updatedPositions;
                                                    }
                                                  },
                                                  onDotPanEnd: (
                                                      { required String dotType, required int schemaIndex, required int nodeIndex, required Offset leftDotPosition,
                                                        required Offset rightDotPosition,required String tableId,required String columnId,
                                                        required String firstTableId,required  String firstColumnId,required String dbId
                                                      }) {
                                                    final updatedPositions = List<List<PositionDotTypeModel>>.from(dotPositionsNotifier.value);
                                                    updatedPositions.last.add(PositionDotTypeModel(offset: Offset.zero, dotType: dotType, schemaIndex: schemaIndex, nodeIndex: nodeIndex, tableId: tableId, columnId: columnId));
                                                    dotPositionsNotifier.value = updatedPositions;

                                                    final updatedPanEndNotifier = List<DotPanEndModel?>.from(dotPanEndNotifier.value);
                                                    updatedPanEndNotifier[updatedPanEndNotifier.length - 1] = DotPanEndModel(dotType: dotType, schemaIndex: schemaIndex, nodeIndex: nodeIndex,
                                                        leftDotPosition: leftDotPosition, rightDotPosition: rightDotPosition, relation: "1:1",
                                                        tableId: tableId,columnId: columnId, firstTableId: firstTableId, firstColumnId: firstColumnId);
                                                    dotPanEndNotifier.value = updatedPanEndNotifier;


                                                    var homeState = homeBloc.state;
                                                    final updatedNodeAllTapNotifier = List<DotPanEndModel>.from(homeState.dotPanEndNotifierState ?? []);

                                                    // Add only the last updated model, not the entire list
                                                    if (updatedPanEndNotifier.isNotEmpty) {
                                                      updatedNodeAllTapNotifier.add(updatedPanEndNotifier.last!);
                                                    }

                                                    BlocProvider.of<HomeBloc>(context).add(DotPanEndNotifierEvent(updatedNodeAllTapNotifier));


                                                    if(dotType=="clear"){
                                                      List<List<PositionDotTypeModel>> nodePullUpdateNotifier = dotPositionsNotifier.value
                                                          .map((sublist) => sublist.whereType<PositionDotTypeModel>().toList()) // Remove null values
                                                          .toList();
                                                      nodePullUpdateNotifier.removeWhere((sublist) {
                                                        if (sublist.isEmpty) return false;

                                                        String firstTableId = sublist.first.tableId;
                                                        return sublist.every((nodePull) => nodePull.tableId == firstTableId);
                                                      });
                                                      dotPositionsNotifier.value = nodePullUpdateNotifier;

                                                      var nodePullEndNotifier = [...dotPanEndNotifier.value];
                                                      nodePullEndNotifier.removeWhere((model) => model?.tableId == tableId);
                                                      dotPanEndNotifier.value=nodePullEndNotifier;
                                                    }

                                                  },
                                                  onNodeTap: ({
                                                    required String dotType,
                                                    required int schemaIndex,
                                                    required int nodeIndex,
                                                    required Offset leftDotPosition,
                                                    required Offset rightDotPosition,
                                                    required String tableId,
                                                    required String columnId,
                                                    required String dbId,
                                                  }) {
                                                    // Create a copy of the current nodeTapNotifier list
                                                    final updatedNodeTapNotifier = List<NodeTapModel?>.from(nodeTapNotifier);
                                                    // Add the new NodeTapModel to the list if it doesn't already exist
                                                    if (!updatedNodeTapNotifier.any((model) => model?.schemaIndex == schemaIndex)) {
                                                      updatedNodeTapNotifier.add(NodeTapModel(
                                                          dotType: dotType,
                                                          schemaIndex: schemaIndex,
                                                          nodeIndex: nodeIndex,
                                                          leftDotPosition: leftDotPosition,
                                                          rightDotPosition: rightDotPosition,
                                                          relation: "1:1",
                                                          tableId: tableId,
                                                          columnId: columnId
                                                      ));
                                                    } else {
                                                      updatedNodeTapNotifier.clear();
                                                      updatedNodeTapNotifier.add(NodeTapModel(
                                                          dotType: dotType,
                                                          schemaIndex: schemaIndex,
                                                          nodeIndex: nodeIndex,
                                                          leftDotPosition: leftDotPosition,
                                                          rightDotPosition: rightDotPosition,
                                                          relation: "1:1",
                                                          tableId: tableId,
                                                          columnId: columnId
                                                      ));
                                                    }

                                                    // Update the nodeTapNotifier with the modified list
                                                    nodeTapNotifier = updatedNodeTapNotifier;
                                                    var homeState = context.read<HomeBloc>().state;
                                                    final updatedNodeAllTapNotifier = List<List<NodeTapModel?>>.from(homeState.nodeTapModelWithRelationPath ?? []);
                                                    if (updatedNodeTapNotifier.length == 2) {
                                                      Map<String, dynamic> nodeTapMap = {
                                                        "db_name":Constants.schemaDbName,
                                                        "db_id":Constants.schemaDbId,
                                                        "start_dot_type": updatedNodeTapNotifier[0]?.dotType,
                                                        "start_table_index": updatedNodeTapNotifier[0]?.schemaIndex,
                                                        "start_column_index": updatedNodeTapNotifier[0]?.nodeIndex,
                                                        "start_left_offset": {
                                                          "dx": updatedNodeTapNotifier[0]?.leftDotPosition.dx,
                                                          "dy": updatedNodeTapNotifier[0]?.leftDotPosition.dy,
                                                        },
                                                        "start_right_offset": {
                                                          "dx": updatedNodeTapNotifier[0]?.rightDotPosition.dx,
                                                          "dy": updatedNodeTapNotifier[0]?.rightDotPosition.dy,
                                                        },
                                                        "start_relation": updatedNodeTapNotifier[0]?.relation,
                                                        "start_table_id": updatedNodeTapNotifier[0]?.tableId,
                                                        "start_column_id": updatedNodeTapNotifier[0]?.columnId,

                                                        "end_dot_type": updatedNodeTapNotifier[1]?.dotType,
                                                        "end_table_index": updatedNodeTapNotifier[1]?.schemaIndex,
                                                        "end_column_index": updatedNodeTapNotifier[1]?.nodeIndex,
                                                        "end_left_offset": {
                                                          "dx": updatedNodeTapNotifier[1]?.leftDotPosition.dx,
                                                          "dy": updatedNodeTapNotifier[1]?.leftDotPosition.dy,
                                                        },
                                                        "end_right_offset": {
                                                          "dx": updatedNodeTapNotifier[1]?.rightDotPosition.dx,
                                                          "dy": updatedNodeTapNotifier[1]?.rightDotPosition.dy,
                                                        },
                                                        "end_relation": updatedNodeTapNotifier[1]?.relation,
                                                        "end_table_id": updatedNodeTapNotifier[1]?.tableId,
                                                        "end_column_id": updatedNodeTapNotifier[1]?.columnId,
                                                      };
                                                      updatedNodeAllTapNotifier.add(updatedNodeTapNotifier);
                                                      BlocProvider.of<HomeBloc>(context).add(NodeTapModelWithRelationPathEvent(nodeTapModelWithRelationPath:updatedNodeAllTapNotifier,dbId:dbId));
                                                      // Clear nodeTapNotifier
                                                      nodeTapNotifier = [];
                                                    }
                                                  },
                                                );
                                              },
                                            ),
                                          ),
                                        )
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ))
                      : Container(),
                );
              }
              else {
                return Container();
              }
            }
        )
    );
  }
  void removePullTableNotifierAndDispatch(tableId, BuildContext context) {
    List<List<PositionDotTypeModel>> nodePullUpdateNotifier = dotPositionsNotifier.value
        .map((sublist) => sublist.whereType<PositionDotTypeModel>().toList()) // Remove null values
        .toList();
    // Remove only the sublist where any NodeTapModel matches the provided tableId
    nodePullUpdateNotifier.removeWhere((sublist) =>
        sublist.any((nodePull) => nodePull.tableId == tableId));

    dotPositionsNotifier.value = nodePullUpdateNotifier;

  }


  int findTableIndex(List<TablePositionModel> currentPositions, String tableId) {
    return currentPositions.indexWhere((table) => table.tableId == tableId);
  }
  int findTableNodeIndex(List<TableDetails> tableModelClassList, String tableId, String columnId) {
    // Find the table with the matching tableId
    TableDetails? table = tableModelClassList.firstWhere(
          (table) => table.id == tableId,
    );
    // Find the index of the column in the table's columnModelClass list
    return table.columns?.indexWhere((column) => column.id == columnId) ?? -1;
  }

  double lessScaleInterpolateValue(double scale) {
    List<Map<String, double>> points = [
      {'scale': 0.36, 'value': -327},
      {'scale': 0.60, 'value': -125},
      {'scale': 0.66, 'value': -110},
      {'scale': 1, 'value': 0},
    ];

    for (int i = 0; i < points.length - 1; i++) {
      double x1 = points[i]['scale']!;
      double y1 = points[i]['value']!;
      double x2 = points[i + 1]['scale']!;
      double y2 = points[i + 1]['value']!;

      if (scale >= x1 && scale <= x2) {
        // Linear interpolation formula
        return y1 + ((scale - x1) * (y2 - y1) / (x2 - x1));
      }
    }

    return 0.0; // Default if scale is out of bounds
  }

  double greaterScaleInterpolateValue(double scale) {
    List<Map<String, double>> points = [
      {'scale': 1, 'value': 0},
      {'scale': 1.10, 'value': 20},
      {'scale': 1.81, 'value': 88},
      {'scale': 3.0, 'value': 130}
    ];

    for (int i = 0; i < points.length - 1; i++) {
      double x1 = points[i]['scale']!;
      double y1 = points[i]['value']!;
      double x2 = points[i + 1]['scale']!;
      double y2 = points[i + 1]['value']!;

      if (scale >= x1 && scale <= x2) {
        // Linear interpolation formula
        return y1 + ((scale - x1) * (y2 - y1) / (x2 - x1));
      }
    }

    return 0.0; // Default if scale is out of bounds
  }


  void deletePullingArrow(int index, String? dbId) {
    // Remove the arrow from dotPositionsNotifier
    final updatedDotPositions = List<List<PositionDotTypeModel>>.from(dotPositionsNotifier.value);
    if (index >= 0 && index < updatedDotPositions.length) {
      updatedDotPositions.removeAt(index);
      dotPositionsNotifier.value = updatedDotPositions;
    }

    // Remove the arrow from dotPanEndNotifier
    final updatedPanEnds = List<DotPanEndModel?>.from(dotPanEndNotifier.value);
    if (index >= 0 && index < updatedPanEnds.length) {
      updatedPanEnds.removeAt(index);
      dotPanEndNotifier.value = updatedPanEnds;
      BlocProvider.of<HomeBloc>(context).add(SelectionPullingArrow(SelectionArrowModel(index, false)));
      BlocProvider.of<HomeBloc>(context).add(DotPanEndNotifierEvent(dotPanEndNotifier.value));
    }
  }

  void deleteTapArrow(int index, String? dbId) {
    var homeState = context.read<HomeBloc>().state;

    // Get the current list of node tap models from the state
    final updatedNodeAllTapNotifier = List<List<NodeTapModel?>>.from(
      homeState.nodeTapModelWithRelationPath ?? [],
    );

    // Ensure the index is within range before removing
    if (index >= 0 && index < updatedNodeAllTapNotifier.length) {
      updatedNodeAllTapNotifier.removeAt(index);
      BlocProvider.of<HomeBloc>(context).add(SelectionTapArrow(SelectionArrowModel(index, false)));
      // Dispatch an event to update the state in HomeBloc
      context.read<HomeBloc>().add(NodeTapModelWithRelationPathEvent(nodeTapModelWithRelationPath:updatedNodeAllTapNotifier, dbId: dbId??""),);
    }
  }


  void _onPanStart(int index, DragStartDetails details, String? dbId, List<TablePositionModel> currentPositions) {
    var homeState = homeBloc.state;

    draggingIndex = index;
    draggingTableId = homeState.databaseDetails!.tables![index].id;

    // Get the BuildContext of the widget being dragged
    final renderBox = context.findRenderObject() as RenderBox;
    final globalPosition = renderBox.localToGlobal(details.localPosition);
    final getTablePositions = List<TablePositionModel>.from(currentPositions);
    dragStartOffset = getTablePositions[index].positionOffset - globalPosition;

    //for unSelection of all tap arrows
    final getNodeTapModelWithRelationPath = List<List<NodeTapModel?>>.from(homeState.nodeTapModelWithRelationPath ?? []);
    for (int index = 0; index < getNodeTapModelWithRelationPath.length; index++){
      BlocProvider.of<HomeBloc>(context).add(SelectionTapArrow(SelectionArrowModel(index, false)));
    }
    //for unSelection of all pulling arrows
    final getNodePullModelWithRelationPath = List<DotPanEndModel>.from(homeState.dotPanEndNotifierState ?? []);
    for (int index = 0; index < getNodePullModelWithRelationPath.length; index++){
      BlocProvider.of<HomeBloc>(context).add(SelectionPullingArrow(SelectionArrowModel(index, false)));
    }
    if (_overlayEntry != null) {
      _hideTooltip();
    }
  }

  void _onPanUpdate(String tableId, DragUpdateDetails details, String? dbId) {
    if (draggingIndex != null) {
      final renderBox = context.findRenderObject() as RenderBox;
      final globalPosition = renderBox.localToGlobal(details.localPosition);
      final newPosition = globalPosition + dragStartOffset!;

      final constrainedPosition = Offset(
        newPosition.dx.clamp(0.0, MediaQuery.of(context).size.width * 10000),
        newPosition.dy.clamp(0.0, MediaQuery.of(context).size.height * 10000),
      );

      final updatedList = List<TablePositionModel>.from(liveTablePositions.value);
      final index = updatedList.indexWhere((e) => e.tableId == tableId);
      if (index != -1) {
        updatedList[index] = updatedList[index].copyWith(positionOffset: constrainedPosition);
        liveTablePositions.value = updatedList;
        liveTableOffsets[tableId]?.value = constrainedPosition;
      }

    }
  }

  void _onPanEnd(String tableId, DragEndDetails details, String? dbId, TableColumnHeightWidthModel tableColumnHeightWidthModel, ) {
    draggingIndex = null;
    dragStartOffset = null;
    draggingTableId = null;
    /*final currentPosition = liveTablePositions.value.firstWhere((e) => e.tableId == tableId);
    homeBloc.add(UpdateSingleTablePositionEvent(
      tableId: tableId,
      newOffset: currentPosition.positionOffset,
    ));*/

    final finalOffset = liveTableOffsets[tableId]?.value;
    if (finalOffset != null) {
      homeBloc.add(UpdateSingleTablePositionEvent(
        dbId: dbId!,
        tableId: tableId,
        newOffset: finalOffset,
      ));
    }
  }


  void _showTooltip(BuildContext context, Offset localPosition, int index, String type, String? dbId, HomeState homeState) {
    _overlayEntry = _createOverlayEntry(context, localPosition, index, type, dbId, homeState);
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _hideTooltip() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  OverlayEntry _createOverlayEntry(BuildContext context, Offset localPosition, int index, String type, String? dbId, HomeState homeState) {
    final renderBox = context.findRenderObject() as RenderBox;
    final globalPosition = renderBox.localToGlobal(localPosition);
    double adjustedDxPosition = (globalPosition.dx);
    double adjustedDyPosition = (globalPosition.dy);

    ValueNotifier<bool> isHovered1 = ValueNotifier<bool>(false);
    ValueNotifier<bool> isHovered2 = ValueNotifier<bool>(false);
    ValueNotifier<bool> isHovered3 = ValueNotifier<bool>(false);
    return OverlayEntry(
      builder: (context) {
        return Positioned(
          left: adjustedDxPosition,
          top: adjustedDyPosition,
          child: Material(
            color: Colors.transparent,
            child: StatefulBuilder(
              builder: (context, setState) {
                return Container(
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    color: AppThemes.color1,
                    borderRadius: BorderRadius.circular(4.0),
                    /*boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                      ),
                    ],*/
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      MouseRegion(
                        onEnter: (_) => isHovered1.value = true,
                        onExit: (_) => isHovered1.value = false,
                        child: ValueListenableBuilder<bool>(
                          valueListenable: isHovered1,
                          builder: (context, hovered, child) {
                            return Container(
                              decoration: BoxDecoration(
                                color: hovered ? AppThemes.color5 : Colors.transparent,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: InkWell(
                                onTap: () {
                                  //for unSelection of all tap arrows
                                  final getNodeTapModelWithRelationPath = List<List<NodeTapModel?>>.from(homeState.nodeTapModelWithRelationPath ?? []);
                                  for (int index = 0; index < getNodeTapModelWithRelationPath.length; index++){
                                    BlocProvider.of<HomeBloc>(context).add(SelectionTapArrow(SelectionArrowModel(index, false)));
                                  }
                                  //for unSelection of all pulling arrows
                                  final getNodePullModelWithRelationPath = List<DotPanEndModel>.from(homeState.dotPanEndNotifierState ?? []);
                                  for (int index = 0; index < getNodePullModelWithRelationPath.length; index++){
                                    BlocProvider.of<HomeBloc>(context).add(SelectionPullingArrow(SelectionArrowModel(index, false)));
                                  }
                                  BlocProvider.of<HomeBloc>(context).add(
                                    PathRelation(pathRelationShipModel:PathRelationShipModel(index, '1:1', type), dbId: dbId??""),
                                  );
                                  _hideTooltip();
                                },
                                child: _buildOption('1:1', hovered),
                              ),
                            );
                          },
                        ),
                      ),
                      MouseRegion(
                        onEnter: (_) => isHovered2.value = true,
                        onExit: (_) => isHovered2.value = false,
                        child: ValueListenableBuilder<bool>(
                          valueListenable: isHovered2,
                          builder: (context, hovered, child) {
                            return Container(
                              decoration: BoxDecoration(
                                color: hovered ? Theme.of(context).dividerColor : Colors.transparent,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: InkWell(
                                onTap: () {
                                  //for unSelection of all tap arrows
                                  final getNodeTapModelWithRelationPath = List<List<NodeTapModel?>>.from(homeState.nodeTapModelWithRelationPath ?? []);
                                  for (int index = 0; index < getNodeTapModelWithRelationPath.length; index++){
                                    BlocProvider.of<HomeBloc>(context).add(SelectionTapArrow(SelectionArrowModel(index, false)));
                                  }
                                  //for unSelection of all pulling arrows
                                  final getNodePullModelWithRelationPath = List<DotPanEndModel>.from(homeState.dotPanEndNotifierState ?? []);
                                  for (int index = 0; index < getNodePullModelWithRelationPath.length; index++){
                                    BlocProvider.of<HomeBloc>(context).add(SelectionPullingArrow(SelectionArrowModel(index, false)));
                                  }
                                  BlocProvider.of<HomeBloc>(context).add(
                                    PathRelation(pathRelationShipModel:PathRelationShipModel(index, '1:N', type), dbId: dbId??""),
                                  );
                                  _hideTooltip();
                                },
                                child: _buildOption('1:N', hovered),
                              ),
                            );
                          },
                        ),
                      ),
                      MouseRegion(
                        onEnter: (_) => isHovered3.value = true,
                        onExit: (_) => isHovered3.value = false,
                        child: ValueListenableBuilder<bool>(
                          valueListenable: isHovered3,
                          builder: (context, hovered, child) {
                            return Container(
                              decoration: BoxDecoration(
                                color: hovered ? Theme.of(context).dividerColor : Colors.transparent,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: InkWell(
                                onTap: () {
                                  //for unSelection of all tap arrows
                                  final getNodeTapModelWithRelationPath = List<List<NodeTapModel?>>.from(homeState.nodeTapModelWithRelationPath ?? []);
                                  for (int index = 0; index < getNodeTapModelWithRelationPath.length; index++){
                                    BlocProvider.of<HomeBloc>(context).add(SelectionTapArrow(SelectionArrowModel(index, false)));
                                  }
                                  //for unSelection of all pulling arrows
                                  final getNodePullModelWithRelationPath = List<DotPanEndModel>.from(homeState.dotPanEndNotifierState ?? []);
                                  for (int index = 0; index < getNodePullModelWithRelationPath.length; index++){
                                    BlocProvider.of<HomeBloc>(context).add(SelectionPullingArrow(SelectionArrowModel(index, false)));
                                  }
                                  BlocProvider.of<HomeBloc>(context).add(
                                    PathRelation(pathRelationShipModel:PathRelationShipModel(index, 'N:1', type), dbId: dbId??""),
                                  );
                                  _hideTooltip();
                                },
                                child: _buildOption('N:1', hovered),
                              ),
                            );
                          },
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          if (_overlayEntry != null) {
                            _hideTooltip();
                          }
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return CustomDeleteDialog(
                                onCancelTap: () {
                                  Navigator.pop(context);
                                },
                                onDeleteTap: () {
                                  if (type == "pullConnect") {
                                    deletePullingArrow(index,dbId);
                                  } else {
                                    deleteTapArrow(index,dbId);
                                  }
                                  Navigator.pop(context);
                                  _hideTooltip();
                                },
                              );
                            },
                          );
                        },
                        child: const Icon(Icons.delete, color: AppThemes.appBlueColor),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildOption(String text, bool isHovered) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Text(
        text,
        style: TextStyle(
          color: AppThemes.color9,
          fontSize: 14,
          fontWeight: FontWeight.normal,
        ),
      ),
    );
  }
}