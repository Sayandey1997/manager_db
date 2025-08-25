import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kuick_diagram/Common/helper/hover_builder.dart';
import 'package:kuick_diagram/Common/helper/mouse_scroll_behaviour.dart';
import 'package:kuick_diagram/constants/constants.dart';
import 'package:kuick_diagram/home/bloc/home_bloc.dart';
import 'package:kuick_diagram/home/bloc/home_event.dart';
import 'package:kuick_diagram/home/bloc/home_state.dart';
import 'package:kuick_diagram/home/editor_dashboard/common_view/custom_delete_dialog.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/left_panel/new_dashboard_left_panel.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/new_dashboard.dart';
import 'package:kuick_diagram/home/schema_screen/l_shape_arrow_painter.dart';
import 'package:kuick_diagram/home/schema_screen/model/table_column_height_width_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/table_details_model.dart';
import 'package:kuick_diagram/home/schema_screen/schema_common_column.dart';
import 'package:kuick_diagram/home/schema_screen/model/dot_pan_end_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/hover_arrow_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/node_tap_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/path_relationShip_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/position_dot_type_model.dart';
import 'package:kuick_diagram/home/schema_screen/model/selection_arrow_model.dart';
import 'package:kuick_diagram/home/editor_dashboard/dashboard/model/table_model_class.dart';
import 'package:kuick_diagram/home/schema_screen/model/table_position_model.dart';
import 'package:kuick_diagram/home/theme/bloc/bloc.dart';
import 'package:kuick_diagram/home/theme/data.dart';
import 'package:kuick_diagram/r_widget/r_container.dart';
import 'package:kuick_diagram/r_widget/r_container_button.dart';
import 'package:kuick_diagram/r_widget/r_svgicon.dart';

ValueNotifier<bool> _selectionMax = ValueNotifier<bool>(false);
TransformationController transformationController = TransformationController();

Map<String,List<DotPanEndModel?>?> initialDotPanEndNotifierState= {};
Map<String, List<List<NodeTapModel?>>> initialNodeAllTapNotifier = {};
Map<String, List<TablePositionModel>> initialTablePositions = {};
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
  double edgeThreshold = 35.0; // pixels from edge to start scrolling
  double scrollSpeed = 15.0;   // how fast to scroll
  Timer? _autoScrollTimer;

  List<NodeTapModel?> nodeTapNotifier= [];
  Offset? dragStartOffset;
  int? draggingIndex;
  String? draggingTableId;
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
    /*transformationController.removeListener(_onTransformChanged);
    transformationController.dispose();*/
    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.transparent,
      body: Stack(
        children: [
          schemaWidget(),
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
                                bgColor: isHovered?AppThemes.color7:AppThemes.color5,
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
                                bgColor: isHovered?AppThemes.color7:AppThemes.color5,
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
          ValueListenableBuilder<bool>(
              valueListenable: dbNameClick,
              builder: (context,dbClicked,child) {
                return dbClicked?BlocBuilder<HomeBloc, HomeState>(
                    buildWhen: (previous, current) => previous.tableColumnHeightWidth != current.tableColumnHeightWidth||
                        previous.databaseDetails != current.databaseDetails
                        || previous.isSchemaSaveLoading != current.isSchemaSaveLoading || previous.tablePositions!= current.tablePositions,
                    builder: (context,state) {
                      final isLoading = state.isSchemaSaveLoading ?? false;
                      return (state.databaseDetails!=null && state.databaseDetails!.tables!=null && state.databaseDetails!.tables!.isNotEmpty)?
                      isLoading?
                      Positioned(
                        top: 18, // This is the key
                        right:55.0,
                        child: RContainer(
                            height: 29,
                            width: 48,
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
                        ),
                      ):
                      Positioned(
                        top: 18, // This is the key
                        right:55.0,
                        child: HoverBuilder(
                          builder: (isHovered) {
                            return RContainerButton(
                              text: "Save",
                              height: 29,
                              width: 48,
                              decoration: BoxDecoration(
                                color: isHovered
                                    ? AppThemes.blueHoverColor
                                    : AppThemes.fixColor3,
                                border: Border.all(
                                  color: isHovered
                                      ? AppThemes.blueHoverColor
                                      : ColorConstants.transparent,
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              borderRadius: 4.0,
                              textStyle: TextStyleTypography.typoNormalStyle12.copyWith(
                                fontWeight: FontWeight.w400,
                                color: AppThemes.fixColor1,
                              ),
                              onPressed: () {
                                schemaDesignSave();
                              },
                            );
                          },
                        ),
                      )
                          :
                      Container();

                    }
                ):Container();
              }
          )

        ],
      ),
    );
  }

  Widget schemaWidget() {
    return ValueListenableBuilder<bool>(
        valueListenable: dbNameClick,
        builder: (context,dbClicked,child) {
          return dbClicked?ScrollConfiguration(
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
                      return state.databaseDetails != null && state.databaseDetails!.tables != null ?
                      InkWell(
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
                        child: InteractiveViewer(
                          key: ValueKey("${state.databaseDetails!.id}_${state.databaseDetails!.tables!.length}"),
                          clipBehavior: Clip.hardEdge,
                          panAxis: PanAxis.free,
                          boundaryMargin: EdgeInsets.zero, // Important for large child size
                          constrained: false, // Important for large child size
                          maxScale: 3.0,
                          minScale: 0.5,
                          trackpadScrollCausesScale: true,
                          transformationController: transformationController,
                          child:  ValueListenableBuilder<List<TablePositionModel>>(
                            valueListenable: liveTablePositions,
                            builder: (context, offsetTablePosition, child) {
                              var currentPositions= offsetTablePosition;

                              // Calculate dynamic dimensions
                              double maxX = MediaQuery.sizeOf(context).width, maxY = MediaQuery.sizeOf(context).height;
                              for (int i = 0; i < currentPositions.length; i++) {
                                final position = currentPositions[i];
                                final size = columnHeightWidth[i];
                                maxX = max(maxX, position.positionOffset.dx + size.tableColumnHeightWidth.width);
                                maxY = max(maxY, position.positionOffset.dy + size.tableColumnHeightWidth.height);
                              }
                              return RepaintBoundary(
                                child: Container(
                                    height: maxY+30,
                                    width: maxX+30,
                                    child: child
                                ),
                              );
                            },
                            child: RepaintBoundary(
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
                                                                  String savedRelation = '1:N';
                                                                  if (state.nodeTapModelWithRelationPath != null) {
                                                                    var tapModelList = state.nodeTapModelWithRelationPath[index];
                                                                    if (tapModelList.first != null) {
                                                                      savedRelation = tapModelList.first!.relation;
                                                                      print('savedRelation: $savedRelation');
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
                                                          for (int index = 0; index < allDotGroups.length && index < allPanEnds.length; index++)
                                                            (() {
                                                              final dotOffset = allDotGroups[index];
                                                              final dotPanEndNotifier = allPanEnds[index];
                                                              if (dotOffset.isEmpty) return Container();
                                                              if (dotPanEndNotifier == null) {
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
                                                                    (firstOffsetX -(selectionMax?0:(widget.leftPanelWidth)) - translationX) / scale,
                                                                    (firstOffsetY - (scale >= 1.0 ? 50 : 55) - translationY) / scale,
                                                                  );
                                                                  adjustedEnd = Offset(
                                                                    (lastOffsetX -(selectionMax?0:(widget.leftPanelWidth)) - translationX) / scale,
                                                                    (lastOffsetY - (scale >= 1.0 ? 50 : 55) - translationY) / scale,
                                                                  );
                                                                } else {
                                                                  adjustedStart = Offset(
                                                                    ((firstOffsetX-(selectionMax?-182:(widget.leftPanelWidth-182)) - translationX) / scale) +
                                                                        (scale >= 1.0 ? greaterScaleInterpolateValue(scale) : lessScaleInterpolateValue(scale)),
                                                                    ((firstOffsetY - (scale >= 1.0 ? 50 : 55) - translationY) / scale),
                                                                  );
                                                                  adjustedEnd = Offset(
                                                                    ((lastOffsetX-(selectionMax?-182:(widget.leftPanelWidth-182)) - translationX) / scale) +
                                                                        (scale >= 1.0 ? greaterScaleInterpolateValue(scale) : lessScaleInterpolateValue(scale)),
                                                                    ((lastOffsetY - (scale >= 1.0 ? 50 : 55) - translationY) / scale),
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
                                                                if (dotPanEndNotifier.dotType == "draw") {
                                                                  int firstTableIndex =findTableIndex(offsetPositions,dotOffset.first.tableId);
                                                                  int lastTableIndex =findTableIndex(offsetPositions,dotPanEndNotifier.tableId);
                                                                  int firstNodeIndex= findTableNodeIndex( state.databaseDetails!.tables!,dotOffset.first.tableId,dotOffset.first.columnId);
                                                                  int lastNodeIndex= findTableNodeIndex( state.databaseDetails!.tables!,dotPanEndNotifier.tableId,dotPanEndNotifier.columnId);

                                                                  if(dotPanEndNotifier.schemaIndex == dotOffset.first.schemaIndex) {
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
                                                                            String savedRelation = '1:N';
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
                                      print("schema id ${schema.id}");
                                      final GlobalKey _schemaColumnKey = GlobalKey();
                                      return liveTableOffsets[schema.id] != null?
                                        ValueListenableBuilder<Offset>(
                                          valueListenable: liveTableOffsets[schema.id]!,
                                          builder: (context, offset, child) {
                                            print("offset:: ${schema.id}");
                                            return Positioned(
                                              left: offset.dx,
                                              top: offset.dy,
                                              child: child??Container(),
                                            );
                                          },
                                          child: RepaintBoundary(
                                            child: GestureDetector(
                                              onPanStart: (details) => _onPanStart(index, details, state.databaseDetails!.id, currentPositions!),
                                              onPanUpdate:(details) => _onPanUpdate(schema.id??"",details,state.databaseDetails!.id),
                                              onPanEnd:(details) => _onPanEnd(schema.id??"",details, state.databaseDetails!.id, columnHeightWidth[index],schema.table_name??""),
                                              child: Builder(
                                                builder: (context) {
                                                  WidgetsBinding.instance.addPostFrameCallback((_) {
                                                    final renderBox = _schemaColumnKey.currentContext?.findRenderObject() as RenderBox?;
                                                    if (renderBox != null) {
                                                      print("TableId:${schema.id}:::${renderBox.size}");
                                                      final idx = columnHeightWidth.indexWhere((e) => e.tableId == schema.id);
                                                      columnHeightWidth[idx] = columnHeightWidth[idx].copyWith(tableColumnHeightWidth: renderBox.size);
                                                      //homeBloc.add(TableColumnHeightWidthEvent(tableColumnHeightWidth: columnHeightWidth));
                                                      liveTablePositions.notifyListeners();
                                                    }
                                                  });
                                                  return SchemaCommonColumn(
                                                    key: _schemaColumnKey,
                                                    selectionSchemaTable: schema,
                                                    schemaIndex: index,
                                                    allTable: state.databaseDetails!.tables,
                                                    dbId: state.databaseDetails!.id,
                                                    onDotPanStart:({required Offset dotPosition,required String dotType,required int schemaIndex,
                                                      required int nodeIndex,required String tableId,required String columnId,required String dbId, required String tableName, required String columnName
                                                    }){},
                                                    onDotPanUpdate:  (
                                                        {required Offset dotPosition,required String dotType,required int schemaIndex,
                                                          required int nodeIndex,required String tableId,required String columnId,required String dbId, required String tableName, required String columnName
                                                        }) async {
                                                      nodeTapNotifier=[];
                                                      // Add the dot to the most recent group or start a new one
                                                      if (dotPositionsNotifier.value.isEmpty || dotPanEndNotifier.value.last != null) {
                                                        // Start a new group
                                                        dotPositionsNotifier.value = [
                                                          ...dotPositionsNotifier.value,
                                                          [PositionDotTypeModel(offset: dotPosition, dotType: dotType, schemaIndex: schemaIndex, nodeIndex: nodeIndex,tableId: tableId,columnId: columnId,tableName: tableName,columnName: columnName, relation: "1:N")]
                                                        ];
                                                        dotPanEndNotifier.value = [
                                                          ...dotPanEndNotifier.value,
                                                          null // Placeholder for the current pan-end model
                                                        ];
                                                      } else {
                                                        // Add to the current group
                                                        final updatedPositions = List<List<PositionDotTypeModel>>.from(dotPositionsNotifier.value);
                                                        updatedPositions.last.add(PositionDotTypeModel(offset: dotPosition, dotType: dotType, schemaIndex: schemaIndex, nodeIndex: nodeIndex, tableId: tableId, columnId: columnId,tableName: tableName,columnName: columnName,relation: "1:N"));
                                                        dotPositionsNotifier.value = updatedPositions;
                                                      }
                                                    },
                                                    onDotPanEnd: (
                                                        { required String dotType, required int schemaIndex, required int nodeIndex, required Offset leftDotPosition,
                                                          required Offset rightDotPosition,required String tableId,required String columnId,
                                                          required String firstTableId,required  String firstColumnId,required String dbId, required String tableName,
                                                          required String columnName,required String firstTableName, required String firstColumnName
                                                        })  async {
                                                     /* if(dotType=="draw"){
                                                        final updatedPositions = List<List<PositionDotTypeModel>>.from(dotPositionsNotifier.value);
                                                        updatedPositions.last.add(PositionDotTypeModel(offset: Offset.zero, dotType: dotType, schemaIndex: schemaIndex, nodeIndex: nodeIndex, tableId: tableId, columnId: columnId, tableName: tableName, columnName: columnName, relation: "1:1"));
                                                        dotPositionsNotifier.value = updatedPositions;

                                                        final updatedPanEndNotifier = List<DotPanEndModel?>.from(dotPanEndNotifier.value);
                                                        updatedPanEndNotifier[updatedPanEndNotifier.length - 1] = DotPanEndModel(dotType: dotType, schemaIndex: schemaIndex, nodeIndex: nodeIndex,
                                                            leftDotPosition: leftDotPosition, rightDotPosition: rightDotPosition, relation: "1:1",
                                                            tableId: tableId,columnId: columnId, tableName: tableName, columnName:columnName,
                                                            firstTableId: firstTableId, firstColumnId: firstColumnId, firstTableName: firstTableName, firstColumnName: firstColumnName);
                                                        dotPanEndNotifier.value = updatedPanEndNotifier;


                                                        var homeState = homeBloc.state;
                                                        final updatedNodeAllTapNotifier = List<DotPanEndModel>.from(homeState.dotPanEndNotifierState ?? []);

                                                        // Add only the last updated model, not the entire list
                                                        if (dotPanEndNotifier.value.isNotEmpty) {
                                                          updatedNodeAllTapNotifier.add(dotPanEndNotifier.value.last!);
                                                        }

                                                        BlocProvider.of<HomeBloc>(context).add(DotPanEndNotifierEvent(updatedNodeAllTapNotifier));
                                                      }*/


                                                      if(dotType=="clear"){
                                                        List<List<PositionDotTypeModel>> nodePullUpdateNotifier = dotPositionsNotifier.value
                                                            .map((sublist) => sublist.whereType<PositionDotTypeModel>().toList()) // Remove null values
                                                            .toList();
                                                        nodePullUpdateNotifier.removeWhere((sublist) {
                                                          if (sublist.isEmpty) return false;

                                                          String firstTableId = sublist.first.tableId;
                                                          return sublist.every((nodePull) => nodePull.tableId == firstTableId);
                                                        });
                                                        if (dotPanEndNotifier.value.isNotEmpty) {
                                                          dotPanEndNotifier.value.removeLast();
                                                        }
                                                        dotPositionsNotifier.value = nodePullUpdateNotifier;
                                                      }
                                                      else{
                                                        var dotPosition=dotPositionsNotifier.value.last;
                                                        var firstDotPosition= dotPosition.first;
                                                        var lastDotPosition= dotPosition.last;
                                                        Map<String, dynamic> pullArrowMap = {
                                                          "inputData":{
                                                            "db_name":Constants.schemaDbName,
                                                            "arrow_type": "pull",
                                                            "action_type": "add", // add, delete
                                                            "arrow":{
                                                              "db_name":Constants.schemaDbName,
                                                              "db_id":Constants.schemaDbId,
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
                                                                    "dx": firstDotPosition.offset.dx,
                                                                    "dy": firstDotPosition.offset.dy,
                                                                  },
                                                                  "relation":firstDotPosition.relation.toLowerCase()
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
                                                                    "dx": lastDotPosition.offset.dx,
                                                                    "dy": lastDotPosition.offset.dy,
                                                                  },
                                                                  "relation":lastDotPosition.relation.toLowerCase()
                                                                }
                                                              },
                                                              "pull_end":{
                                                                "db_name":Constants.schemaDbName,
                                                                "db_id":Constants.schemaDbId,
                                                                "dot_type": dotType,
                                                                "schema_index": schemaIndex,
                                                                "node_index": nodeIndex,
                                                                "table_id": tableId,
                                                                "table_name": tableName,
                                                                "column_id": columnId,
                                                                "column_name": columnName,
                                                                "left_dot_position":{
                                                                  "dx": leftDotPosition.dx,
                                                                  "dy": leftDotPosition.dy,
                                                                },
                                                                "right_dot_position":{
                                                                  "dx": leftDotPosition.dx,
                                                                  "dy": leftDotPosition.dy,
                                                                },
                                                                "relation":"1:N".toLowerCase(),
                                                                "first_table_id":firstTableId,
                                                                "first_column_id":firstColumnId,
                                                                "first_table_name":firstTableName,
                                                                "first_column_name":firstColumnName,
                                                              }
                                                            },


                                                          }
                                                        };
                                                        final completer = Completer<bool>();
                                                        homeBloc.add(
                                                          ArrowCreationEvent(
                                                            params: pullArrowMap,
                                                            completer: completer,
                                                          ),
                                                        );
                                                        bool status = await completer.future;
                                                        if (status) {
                                                          final updatedPositions = List<List<PositionDotTypeModel>>.from(dotPositionsNotifier.value);
                                                          updatedPositions.last.add(PositionDotTypeModel(offset: Offset.zero, dotType: dotType, schemaIndex: schemaIndex, nodeIndex: nodeIndex, tableId: tableId, columnId: columnId, tableName: tableName, columnName: columnName, relation: "1:N"));
                                                          dotPositionsNotifier.value = updatedPositions;

                                                          final updatedPanEndNotifier = List<DotPanEndModel?>.from(dotPanEndNotifier.value);
                                                          updatedPanEndNotifier[updatedPanEndNotifier.length - 1] = DotPanEndModel(dotType: dotType, schemaIndex: schemaIndex, nodeIndex: nodeIndex,
                                                              leftDotPosition: leftDotPosition, rightDotPosition: rightDotPosition, relation: "1:N",
                                                              tableId: tableId,columnId: columnId, tableName: tableName, columnName:columnName,
                                                              firstTableId: firstTableId, firstColumnId: firstColumnId, firstTableName: firstTableName, firstColumnName: firstColumnName);
                                                          dotPanEndNotifier.value = updatedPanEndNotifier;


                                                          var homeState = homeBloc.state;
                                                          final updatedNodeAllTapNotifier = List<DotPanEndModel>.from(homeState.dotPanEndNotifierState ?? []);

                                                          // Add only the last updated model, not the entire list
                                                          if (dotPanEndNotifier.value.isNotEmpty) {
                                                            updatedNodeAllTapNotifier.add(dotPanEndNotifier.value.last!);
                                                          }

                                                          BlocProvider.of<HomeBloc>(context).add(DotPanEndNotifierEvent(updatedNodeAllTapNotifier));
                                                        }else{
                                                          List<List<PositionDotTypeModel>> nodePullUpdateNotifier = dotPositionsNotifier.value
                                                              .map((sublist) => sublist.whereType<PositionDotTypeModel>().toList()) // Remove null values
                                                              .toList();
                                                          nodePullUpdateNotifier.removeWhere((sublist) {
                                                            if (sublist.isEmpty) return false;

                                                            String firstTableId = sublist.first.tableId;
                                                            return sublist.every((nodePull) => nodePull.tableId == firstTableId);
                                                          });
                                                          if (dotPanEndNotifier.value.isNotEmpty) {
                                                            dotPanEndNotifier.value.removeLast();
                                                          }
                                                          dotPositionsNotifier.value = nodePullUpdateNotifier;
                                                        }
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
                                                      required String tableName, required String columnName
                                                    }) async {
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
                                                            relation: "1:N",
                                                            tableId: tableId,
                                                            columnId: columnId,
                                                            tableName: tableName,
                                                            columnName: columnName
                                                        ));
                                                      }
                                                      else {
                                                        updatedNodeTapNotifier.clear();
                                                        updatedNodeTapNotifier.add(NodeTapModel(
                                                            dotType: dotType,
                                                            schemaIndex: schemaIndex,
                                                            nodeIndex: nodeIndex,
                                                            leftDotPosition: leftDotPosition,
                                                            rightDotPosition: rightDotPosition,
                                                            relation: "1:N",
                                                            tableId: tableId,
                                                            columnId: columnId,
                                                            tableName: tableName,
                                                            columnName: columnName
                                                        ));
                                                      }

                                                      // Update the nodeTapNotifier with the modified list
                                                      nodeTapNotifier = updatedNodeTapNotifier;
                                                      var homeState = context.read<HomeBloc>().state;
                                                      final updatedNodeAllTapNotifier = List<List<NodeTapModel?>>.from(homeState.nodeTapModelWithRelationPath ?? []);
                                                      if (updatedNodeTapNotifier.length == 2) {
                                                        final start = updatedNodeTapNotifier[0]!;
                                                        final end = updatedNodeTapNotifier[1]!;

                                                        // Helper function to create a unique key (unordered to prevent reversed duplicates)
                                                        String generateKey(NodeTapModel a, NodeTapModel b) {
                                                          final idA = '${a.schemaIndex}-${a.nodeIndex}-${a.tableId}-${a.columnId}';
                                                          final idB = '${b.schemaIndex}-${b.nodeIndex}-${b.tableId}-${b.columnId}';
                                                          final sorted = [idA, idB]..sort();
                                                          return '${sorted[0]}::${sorted[1]}';
                                                        }

                                                        // Generate new connection key
                                                        final newKey = generateKey(start, end);

                                                        // Check for duplicate
                                                        final existingKeys = updatedNodeAllTapNotifier.map((pair) {
                                                          if (pair.length != 2 || pair[0] == null || pair[1] == null) return '';
                                                          return generateKey(pair[0]!, pair[1]!);
                                                        }).toSet();


                                                        if (!existingKeys.contains(newKey)){
                                                          Map<String, dynamic> nodeTapArrowMap = {
                                                            "inputData":{
                                                              "db_name":Constants.schemaDbName,
                                                              "arrow_type": "tap",
                                                              "action_type": "add", // add, delete
                                                              "arrow":{
                                                                "db_name":Constants.schemaDbName,
                                                                "db_id":Constants.schemaDbId,
                                                                "start_table":{
                                                                  "dot_type": updatedNodeTapNotifier[0]?.dotType,
                                                                  "schema_index": updatedNodeTapNotifier[0]?.schemaIndex,
                                                                  "node_index": updatedNodeTapNotifier[0]?.nodeIndex,
                                                                  "table_id": updatedNodeTapNotifier[0]?.tableId,
                                                                  "table_name": updatedNodeTapNotifier[0]?.tableName,
                                                                  "column_id": updatedNodeTapNotifier[0]?.columnId,
                                                                  "column_name": updatedNodeTapNotifier[0]?.columnName,
                                                                  "start_left_offset": {
                                                                    "dx": updatedNodeTapNotifier[0]?.leftDotPosition.dx,
                                                                    "dy": updatedNodeTapNotifier[0]?.leftDotPosition.dy,
                                                                  },
                                                                  "start_right_offset": {
                                                                    "dx": updatedNodeTapNotifier[0]?.rightDotPosition.dx,
                                                                    "dy": updatedNodeTapNotifier[0]?.rightDotPosition.dy,
                                                                  },
                                                                  "relation": updatedNodeTapNotifier[1]?.relation.toLowerCase(),
                                                                },
                                                                "end_table":{
                                                                  "dot_type": updatedNodeTapNotifier[1]?.dotType,
                                                                  "schema_index": updatedNodeTapNotifier[1]?.schemaIndex,
                                                                  "node_index": updatedNodeTapNotifier[1]?.nodeIndex,
                                                                  "table_id": updatedNodeTapNotifier[1]?.tableId,
                                                                  "table_name": updatedNodeTapNotifier[1]?.tableName,
                                                                  "column_id":updatedNodeTapNotifier[1]?.columnId,
                                                                  "column_name": updatedNodeTapNotifier[1]?.columnName,
                                                                  "end_left_offset": {
                                                                    "dx": updatedNodeTapNotifier[1]?.leftDotPosition.dx,
                                                                    "dy": updatedNodeTapNotifier[1]?.leftDotPosition.dy,
                                                                  },
                                                                  "end_right_offset": {
                                                                    "dx": updatedNodeTapNotifier[1]?.rightDotPosition.dx,
                                                                    "dy": updatedNodeTapNotifier[1]?.rightDotPosition.dy,
                                                                  },
                                                                  "relation": updatedNodeTapNotifier[1]?.relation.toLowerCase()
                                                                }
                                                              },


                                                            }
                                                          };
                                                          final completer = Completer<bool>();
                                                          homeBloc.add(
                                                            ArrowCreationEvent(
                                                              params: nodeTapArrowMap,
                                                              completer: completer,
                                                            ),
                                                          );
                                                          bool status = await completer.future;
                                                          if (status) {
                                                            updatedNodeAllTapNotifier.add(updatedNodeTapNotifier);
                                                            BlocProvider.of<HomeBloc>(context).add(NodeTapModelWithRelationPathEvent(nodeTapModelWithRelationPath:updatedNodeAllTapNotifier,dbId:dbId));
                                                          }

                                                        }
                                                        // Clear nodeTapNotifier
                                                        nodeTapNotifier = [];
                                                      }
                                                    },
                                                  );
                                                },
                                              ),
                                            ),
                                          )
                                      )
                                          :
                                        Container();
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      )
                          : Container();
                    }
                    else {
                      return Container();
                    }
                  }
              )
          ):Container();
        }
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

    final sceneTouchPoint = transformationController.toScene(details.globalPosition);

    final tableId = draggingTableId!;
    final currentTable = currentPositions.firstWhere((e) => e.tableId == tableId);

    // This is the actual offset from the table's top-left to the touch point
    dragStartOffset = sceneTouchPoint - currentTable.positionOffset;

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
    if (draggingIndex == null || dragStartOffset == null) return;

    final scenePoint = transformationController.toScene(details.globalPosition);
    final newTopLeft = scenePoint - dragStartOffset!;

    final clampedPosition = Offset(
      newTopLeft.dx.clamp(0.0, MediaQuery.of(context).size.width * 10000),
      newTopLeft.dy.clamp(0.0, MediaQuery.of(context).size.height * 10000),
    );

    // Update position
    final updatedList = List<TablePositionModel>.from(liveTablePositions.value);
    final index = updatedList.indexWhere((e) => e.tableId == tableId);
    if (index != -1) {
      updatedList[index] = updatedList[index].copyWith(positionOffset: clampedPosition);
      liveTablePositions.value = updatedList;
      liveTableOffsets[tableId]?.value = clampedPosition;
    }

    _interactiveViewerAutoScroll(details.globalPosition);
  }

  void _onPanEnd(String tableId, DragEndDetails details, String? dbId, TableColumnHeightWidthModel tableColumnHeightWidthModel, String table_name, ) {
    draggingIndex = null;
    dragStartOffset = null;
    draggingTableId = null;
    /*final currentPosition = liveTablePositions.value.firstWhere((e) => e.tableId == tableId);
    homeBloc.add(UpdateSingleTablePositionEvent(
      tableId: tableId,
      newOffset: currentPosition.positionOffset,
    ));*/

    final finalOffset = liveTableOffsets[tableId]?.value;

    Map<String, dynamic> tablePositionMap = {
      "db_name":Constants.schemaDbName,
      "db_id":Constants.schemaDbId,
      "table_name":table_name,
      "table_id":tableId,
      "position_offset": {
        "dx": finalOffset!.dx,
        "dy": finalOffset.dy,
      },
    };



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
    /* final renderBox = context.findRenderObject() as RenderBox;
    final globalPosition = renderBox.localToGlobal(localPosition);
    double adjustedDxPosition = (globalPosition.dx);
    double adjustedDyPosition = (globalPosition.dy);*/

    final renderBox = context.findRenderObject() as RenderBox;
    final globalPosition = renderBox.localToGlobal(localPosition);

    final screenSize = MediaQuery.of(context).size;

    const tooltipWidth = 200.0;
    const tooltipHeight = 50.0;

    double dx = globalPosition.dx;
    double dy = globalPosition.dy;

    // Adjust horizontal position
    if (dx + tooltipWidth > screenSize.width) {
      dx = screenSize.width - tooltipWidth; // 10 px padding from right
    } else if (dx < 0) {
      dx = 10; // 10 px padding from left
    }

    // Adjust vertical position
    if (dy + tooltipHeight > screenSize.height) {
      dy = screenSize.height - tooltipHeight; // 10 px padding from bottom
    } else if (dy < 0) {
      dy = 10; // 10 px padding from top
    }

    ValueNotifier<bool> isHovered1 = ValueNotifier<bool>(false);
    ValueNotifier<bool> isHovered2 = ValueNotifier<bool>(false);
    ValueNotifier<bool> isHovered3 = ValueNotifier<bool>(false);
    ValueNotifier<bool> isHovered4 = ValueNotifier<bool>(false);
    return OverlayEntry(
      builder: (context) {
        return Positioned(
          left: dx,
          top: dy,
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
                                onTap: () async {
                                  // for unSelection of all tap arrows
                                  final getNodeTapModelWithRelationPath =
                                  List<List<NodeTapModel?>>.from(homeState.nodeTapModelWithRelationPath ?? []);
                                  for (int index1 = 0; index1 < getNodeTapModelWithRelationPath.length; index1++) {
                                    BlocProvider.of<HomeBloc>(context).add(
                                      SelectionTapArrow(SelectionArrowModel(index1, false)),
                                    );
                                  }

                                  // for unSelection of all pulling arrows
                                  final getNodePullModelWithRelationPath =
                                  List<DotPanEndModel>.from(homeState.dotPanEndNotifierState ?? []);
                                  for (int index2 = 0; index2 < getNodePullModelWithRelationPath.length; index2++) {
                                    BlocProvider.of<HomeBloc>(context).add(
                                      SelectionPullingArrow(SelectionArrowModel(index2, false)),
                                    );
                                  }
                                  print("type: $type");
                                  if (type == "tapConnect") {
                                    if (index < getNodeTapModelWithRelationPath.length &&
                                        getNodeTapModelWithRelationPath[index].length >= 2) {
                                      final start = getNodeTapModelWithRelationPath[index][0];
                                      final end = getNodeTapModelWithRelationPath[index][1];

                                      print("dotType start: ${start?.dotType}");
                                      print("dotType end: ${end?.dotType}");

                                      final completer = Completer<bool>();

                                      Map<String, dynamic> nodeTapArrowMap = {
                                        "inputData": {
                                          "db_name": Constants.schemaDbName,
                                          "arrow_type": "tap",
                                          "action_type": "add",
                                          "arrow": {
                                            "db_name": Constants.schemaDbName,
                                            "db_id": Constants.schemaDbId,
                                            "start_table": {
                                              "dot_type": start?.dotType,
                                              "schema_index": start?.schemaIndex,
                                              "node_index": start?.nodeIndex,
                                              "table_id": start?.tableId,
                                              "table_name": start?.tableName,
                                              "column_id": start?.columnId,
                                              "column_name": start?.columnName,
                                              "start_left_offset": {
                                                "dx": start?.leftDotPosition.dx,
                                                "dy": start?.leftDotPosition.dy,
                                              },
                                              "start_right_offset": {
                                                "dx": start?.rightDotPosition.dx,
                                                "dy": start?.rightDotPosition.dy,
                                              },
                                              "relation": '1:1'.toLowerCase(),
                                            },
                                            "end_table": {
                                              "dot_type": end?.dotType,
                                              "schema_index": end?.schemaIndex,
                                              "node_index": end?.nodeIndex,
                                              "table_id": end?.tableId,
                                              "table_name": end?.tableName,
                                              "column_id": end?.columnId,
                                              "column_name": end?.columnName,
                                              "end_left_offset": {
                                                "dx": end?.leftDotPosition.dx,
                                                "dy": end?.leftDotPosition.dy,
                                              },
                                              "end_right_offset": {
                                                "dx": end?.rightDotPosition.dx,
                                                "dy": end?.rightDotPosition.dy,
                                              },
                                              "relation": "1:1".toLowerCase(),
                                            },
                                          },
                                        }
                                      };

                                      homeBloc.add(
                                        ArrowCreationEvent(
                                          params: nodeTapArrowMap,
                                          completer: completer,
                                        ),
                                      );

                                      bool status = await completer.future;
                                      if (status) {
                                        BlocProvider.of<HomeBloc>(context).add(
                                          PathRelation(
                                            pathRelationShipModel: PathRelationShipModel(index, '1:1', type),
                                            dbId: dbId ?? "",
                                          ),
                                        );
                                      }
                                    } else {
                                      print("Invalid index $index or not enough nodes for tap arrow");
                                      return;
                                    }
                                  }
                                  else {
                                    // pull type
                                    if (index < dotPositionsNotifier.value.length &&
                                        dotPositionsNotifier.value[index].isNotEmpty &&
                                        index < dotPanEndNotifier.value.length) {
                                      var dotPosition = dotPositionsNotifier.value[index];
                                      var dotPanEnd = dotPanEndNotifier.value[index];
                                      var firstDotPosition = dotPosition.first;
                                      var lastDotPosition = dotPosition.last;

                                      final completer = Completer<bool>();

                                      Map<String, dynamic> pullArrowMap = {
                                        "inputData": {
                                          "db_name": Constants.schemaDbName,
                                          "arrow_type": "pull",
                                          "action_type": "add",
                                          "arrow": {
                                            "db_name": Constants.schemaDbName,
                                            "db_id": Constants.schemaDbId,
                                            "pull_update": {
                                              "db_name": Constants.schemaDbName,
                                              "db_id": Constants.schemaDbId,
                                              "start_table": {
                                                "dot_type": firstDotPosition.dotType,
                                                "schema_index": firstDotPosition.schemaIndex,
                                                "node_index": firstDotPosition.nodeIndex,
                                                "table_id": firstDotPosition.tableId,
                                                "table_name": firstDotPosition.tableName,
                                                "column_id": firstDotPosition.columnId,
                                                "column_name": firstDotPosition.columnName,
                                                "offset": {
                                                  "dx": firstDotPosition.offset.dx,
                                                  "dy": firstDotPosition.offset.dy,
                                                },
                                                "relation": "1:1".toLowerCase(),
                                              },
                                              "end_table": {
                                                "dot_type": lastDotPosition.dotType,
                                                "schema_index": lastDotPosition.schemaIndex,
                                                "node_index": lastDotPosition.nodeIndex,
                                                "table_id": lastDotPosition.tableId,
                                                "table_name": lastDotPosition.tableName,
                                                "column_id": lastDotPosition.columnId,
                                                "column_name": lastDotPosition.columnName,
                                                "offset": {
                                                  "dx": lastDotPosition.offset.dx,
                                                  "dy": lastDotPosition.offset.dy,
                                                },
                                                "relation": "1:1".toLowerCase(),
                                              },
                                            },
                                            "pull_end": {
                                              "db_name": Constants.schemaDbName,
                                              "db_id": Constants.schemaDbId,
                                              "dot_type": dotPanEnd!.dotType,
                                              "schema_index": dotPanEnd.schemaIndex,
                                              "node_index": dotPanEnd.nodeIndex,
                                              "table_id": dotPanEnd.tableId,
                                              "table_name": dotPanEnd.tableName,
                                              "column_id": dotPanEnd.columnId,
                                              "column_name": dotPanEnd.columnName,
                                              "left_dot_position": {
                                                "dx": dotPanEnd.leftDotPosition.dx,
                                                "dy": dotPanEnd.leftDotPosition.dy,
                                              },
                                              "right_dot_position": {
                                                "dx": dotPanEnd.leftDotPosition.dx,
                                                "dy": dotPanEnd.leftDotPosition.dy,
                                              },
                                              "relation": "1:1".toLowerCase(),
                                              "first_table_id": dotPanEnd.firstTableId,
                                              "first_column_id": dotPanEnd.firstColumnId,
                                              "first_table_name": dotPanEnd.firstTableName,
                                              "first_column_name": dotPanEnd.firstColumnName,
                                            }
                                          },
                                        }
                                      };

                                      homeBloc.add(
                                        ArrowCreationEvent(
                                          params: pullArrowMap,
                                          completer: completer,
                                        ),
                                      );

                                      bool status = await completer.future;
                                      if (status) {
                                        BlocProvider.of<HomeBloc>(context).add(
                                          PathRelation(
                                            pathRelationShipModel: PathRelationShipModel(index, '1:1', type),
                                            dbId: dbId ?? "",
                                          ),
                                        );
                                      }
                                    } else {
                                      print("Invalid index $index or not enough nodes for pull arrow");
                                      return;
                                    }
                                  }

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
                                color: hovered ? AppThemes.color5 : Colors.transparent,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: InkWell(
                                onTap: () async {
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

                                  final completer = Completer<bool>();
                                  if(type == "tapConnect"){
                                    Map<String, dynamic> nodeTapArrowMap = {
                                      "inputData":{
                                        "db_name":Constants.schemaDbName,
                                        "arrow_type": "tap",
                                        "action_type": "add", // add, delete
                                        "arrow":{
                                          "db_name":Constants.schemaDbName,
                                          "db_id":Constants.schemaDbId,
                                          "start_table":{
                                            "dot_type": getNodeTapModelWithRelationPath[index][0]?.dotType,
                                            "schema_index": getNodeTapModelWithRelationPath[index][0]?.schemaIndex,
                                            "node_index": getNodeTapModelWithRelationPath[index][0]?.nodeIndex,
                                            "table_id": getNodeTapModelWithRelationPath[index][0]?.tableId,
                                            "table_name": getNodeTapModelWithRelationPath[index][0]?.tableName,
                                            "column_id": getNodeTapModelWithRelationPath[index][0]?.columnId,
                                            "column_name": getNodeTapModelWithRelationPath[index][0]?.columnName,
                                            "start_left_offset": {
                                              "dx": getNodeTapModelWithRelationPath[index][0]?.leftDotPosition.dx,
                                              "dy": getNodeTapModelWithRelationPath[index][0]?.leftDotPosition.dy,
                                            },
                                            "start_right_offset": {
                                              "dx": getNodeTapModelWithRelationPath[index][0]?.rightDotPosition.dx,
                                              "dy": getNodeTapModelWithRelationPath[index][0]?.rightDotPosition.dy,
                                            },
                                            "relation": '1:N'.toLowerCase(),
                                          },
                                          "end_table":{
                                            "dot_type": getNodeTapModelWithRelationPath[index][1]?.dotType,
                                            "schema_index": getNodeTapModelWithRelationPath[index][1]?.schemaIndex,
                                            "node_index": getNodeTapModelWithRelationPath[index][1]?.nodeIndex,
                                            "table_id": getNodeTapModelWithRelationPath[index][1]?.tableId,
                                            "table_name": getNodeTapModelWithRelationPath[index][1]?.tableName,
                                            "column_id":getNodeTapModelWithRelationPath[index][1]?.columnId,
                                            "column_name": getNodeTapModelWithRelationPath[index][1]?.columnName,
                                            "end_left_offset": {
                                              "dx": getNodeTapModelWithRelationPath[index][1]?.leftDotPosition.dx,
                                              "dy": getNodeTapModelWithRelationPath[index][1]?.leftDotPosition.dy,
                                            },
                                            "end_right_offset": {
                                              "dx": getNodeTapModelWithRelationPath[index][1]?.rightDotPosition.dx,
                                              "dy": getNodeTapModelWithRelationPath[index][1]?.rightDotPosition.dy,
                                            },
                                            "relation":'1:N'.toLowerCase()
                                          }
                                        },


                                      }
                                    };

                                    homeBloc.add(
                                      ArrowCreationEvent(
                                        params: nodeTapArrowMap,
                                        completer: completer,
                                      ),
                                    );
                                  }
                                  else{
                                    var dotPosition=dotPositionsNotifier.value[index];
                                    var dotPanEnd=dotPanEndNotifier.value[index];
                                    var firstDotPosition= dotPosition.first;
                                    var lastDotPosition= dotPosition.last;
                                    Map<String, dynamic> pullArrowMap = {
                                      "inputData":{
                                        "db_name":Constants.schemaDbName,
                                        "arrow_type": "pull",
                                        "action_type": "add", // add, delete
                                        "arrow":{
                                          "db_name":Constants.schemaDbName,
                                          "db_id":Constants.schemaDbId,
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
                                                "dx": firstDotPosition.offset.dx,
                                                "dy": firstDotPosition.offset.dy,
                                              },
                                              "relation":'1:N'.toLowerCase()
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
                                                "dx": lastDotPosition.offset.dx,
                                                "dy": lastDotPosition.offset.dy,
                                              },
                                              "relation":'1:N'.toLowerCase()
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
                                              "dx": dotPanEnd.leftDotPosition.dx,
                                              "dy": dotPanEnd.leftDotPosition.dy,
                                            },
                                            "right_dot_position":{
                                              "dx": dotPanEnd.leftDotPosition.dx,
                                              "dy": dotPanEnd.leftDotPosition.dy,
                                            },
                                            "relation":'1:N'.toLowerCase(),
                                            "first_table_id":dotPanEnd.firstTableId,
                                            "first_column_id":dotPanEnd.firstColumnId,
                                            "first_table_name":dotPanEnd.firstTableName,
                                            "first_column_name":dotPanEnd.firstColumnName,
                                          }
                                        },


                                      }
                                    };
                                    homeBloc.add(
                                      ArrowCreationEvent(
                                        params: pullArrowMap,
                                        completer: completer,
                                      ),
                                    );
                                  }



                                  bool status = await completer.future;
                                  if(status){
                                    BlocProvider.of<HomeBloc>(context).add(
                                      PathRelation(pathRelationShipModel:PathRelationShipModel(index, '1:N', type), dbId: dbId??""),
                                    );
                                  }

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
                                color: hovered ? AppThemes.color5 : Colors.transparent,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: InkWell(
                                onTap: () async {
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

                                  final completer = Completer<bool>();
                                  if(type == "tapConnect"){
                                    Map<String, dynamic> nodeTapArrowMap = {
                                      "inputData":{
                                        "db_name":Constants.schemaDbName,
                                        "arrow_type": "tap",
                                        "action_type": "add", // add, delete
                                        "arrow":{
                                          "db_name":Constants.schemaDbName,
                                          "db_id":Constants.schemaDbId,
                                          "start_table":{
                                            "dot_type": getNodeTapModelWithRelationPath[index][0]?.dotType,
                                            "schema_index": getNodeTapModelWithRelationPath[index][0]?.schemaIndex,
                                            "node_index": getNodeTapModelWithRelationPath[index][0]?.nodeIndex,
                                            "table_id": getNodeTapModelWithRelationPath[index][0]?.tableId,
                                            "table_name": getNodeTapModelWithRelationPath[index][0]?.tableName,
                                            "column_id": getNodeTapModelWithRelationPath[index][0]?.columnId,
                                            "column_name": getNodeTapModelWithRelationPath[index][0]?.columnName,
                                            "start_left_offset": {
                                              "dx": getNodeTapModelWithRelationPath[index][0]?.leftDotPosition.dx,
                                              "dy": getNodeTapModelWithRelationPath[index][0]?.leftDotPosition.dy,
                                            },
                                            "start_right_offset": {
                                              "dx": getNodeTapModelWithRelationPath[index][0]?.rightDotPosition.dx,
                                              "dy": getNodeTapModelWithRelationPath[index][0]?.rightDotPosition.dy,
                                            },
                                            "relation": 'N:1'.toLowerCase(),
                                          },
                                          "end_table":{
                                            "dot_type": getNodeTapModelWithRelationPath[index][1]?.dotType,
                                            "schema_index": getNodeTapModelWithRelationPath[index][1]?.schemaIndex,
                                            "node_index": getNodeTapModelWithRelationPath[index][1]?.nodeIndex,
                                            "table_id": getNodeTapModelWithRelationPath[index][1]?.tableId,
                                            "table_name": getNodeTapModelWithRelationPath[index][1]?.tableName,
                                            "column_id":getNodeTapModelWithRelationPath[index][1]?.columnId,
                                            "column_name": getNodeTapModelWithRelationPath[index][1]?.columnName,
                                            "end_left_offset": {
                                              "dx": getNodeTapModelWithRelationPath[index][1]?.leftDotPosition.dx,
                                              "dy": getNodeTapModelWithRelationPath[index][1]?.leftDotPosition.dy,
                                            },
                                            "end_right_offset": {
                                              "dx": getNodeTapModelWithRelationPath[index][1]?.rightDotPosition.dx,
                                              "dy": getNodeTapModelWithRelationPath[index][1]?.rightDotPosition.dy,
                                            },
                                            "relation":'N:1'.toLowerCase(),
                                          }
                                        },


                                      }
                                    };

                                    homeBloc.add(
                                      ArrowCreationEvent(
                                        params: nodeTapArrowMap,
                                        completer: completer,
                                      ),
                                    );
                                  }
                                  else{
                                    var dotPosition=dotPositionsNotifier.value[index];
                                    var dotPanEnd=dotPanEndNotifier.value[index];
                                    var firstDotPosition= dotPosition.first;
                                    var lastDotPosition= dotPosition.last;
                                    Map<String, dynamic> pullArrowMap = {
                                      "inputData":{
                                        "db_name":Constants.schemaDbName,
                                        "arrow_type": "pull",
                                        "action_type": "add", // add, delete
                                        "arrow":{
                                          "db_name":Constants.schemaDbName,
                                          "db_id":Constants.schemaDbId,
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
                                                "dx": firstDotPosition.offset.dx,
                                                "dy": firstDotPosition.offset.dy,
                                              },
                                              "relation":'N:1'.toLowerCase()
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
                                                "dx": lastDotPosition.offset.dx,
                                                "dy": lastDotPosition.offset.dy,
                                              },
                                              "relation":'N:1'.toLowerCase()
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
                                              "dx": dotPanEnd.leftDotPosition.dx,
                                              "dy": dotPanEnd.leftDotPosition.dy,
                                            },
                                            "right_dot_position":{
                                              "dx": dotPanEnd.leftDotPosition.dx,
                                              "dy": dotPanEnd.leftDotPosition.dy,
                                            },
                                            "relation":'N:1'.toLowerCase(),
                                            "first_table_id":dotPanEnd.firstTableId,
                                            "first_column_id":dotPanEnd.firstColumnId,
                                            "first_table_name":dotPanEnd.firstTableName,
                                            "first_column_name":dotPanEnd.firstColumnName,
                                          }
                                        },


                                      }
                                    };
                                    homeBloc.add(
                                      ArrowCreationEvent(
                                        params: pullArrowMap,
                                        completer: completer,
                                      ),
                                    );
                                  }

                                  bool status = await completer.future;
                                  if(status){
                                    BlocProvider.of<HomeBloc>(context).add(
                                      PathRelation(pathRelationShipModel:PathRelationShipModel(index, 'N:1', type), dbId: dbId??""),
                                    );
                                  }

                                  _hideTooltip();
                                },
                                child: _buildOption('N:1', hovered),
                              ),
                            );
                          },
                        ),
                      ),
                      MouseRegion(
                        onEnter: (_) => isHovered4.value = true,
                        onExit: (_) => isHovered4.value = false,
                        child: ValueListenableBuilder<bool>(
                          valueListenable: isHovered4,
                          builder: (context, hovered, child) {
                            return Container(
                              decoration: BoxDecoration(
                                color: hovered ? AppThemes.color5 : Colors.transparent,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: InkWell(
                                onTap: () async {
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

                                  final completer = Completer<bool>();
                                  if(type == "tapConnect"){
                                    Map<String, dynamic> nodeTapArrowMap = {
                                      "inputData":{
                                        "db_name":Constants.schemaDbName,
                                        "arrow_type": "tap",
                                        "action_type": "add", // add, delete
                                        "arrow":{
                                          "db_name":Constants.schemaDbName,
                                          "db_id":Constants.schemaDbId,
                                          "start_table":{
                                            "dot_type": getNodeTapModelWithRelationPath[index][0]?.dotType,
                                            "schema_index": getNodeTapModelWithRelationPath[index][0]?.schemaIndex,
                                            "node_index": getNodeTapModelWithRelationPath[index][0]?.nodeIndex,
                                            "table_id": getNodeTapModelWithRelationPath[index][0]?.tableId,
                                            "table_name": getNodeTapModelWithRelationPath[index][0]?.tableName,
                                            "column_id": getNodeTapModelWithRelationPath[index][0]?.columnId,
                                            "column_name": getNodeTapModelWithRelationPath[index][0]?.columnName,
                                            "start_left_offset": {
                                              "dx": getNodeTapModelWithRelationPath[index][0]?.leftDotPosition.dx,
                                              "dy": getNodeTapModelWithRelationPath[index][0]?.leftDotPosition.dy,
                                            },
                                            "start_right_offset": {
                                              "dx": getNodeTapModelWithRelationPath[index][0]?.rightDotPosition.dx,
                                              "dy": getNodeTapModelWithRelationPath[index][0]?.rightDotPosition.dy,
                                            },
                                            "relation": 'N:M'.toLowerCase(),
                                          },
                                          "end_table":{
                                            "dot_type": getNodeTapModelWithRelationPath[index][1]?.dotType,
                                            "schema_index": getNodeTapModelWithRelationPath[index][1]?.schemaIndex,
                                            "node_index": getNodeTapModelWithRelationPath[index][1]?.nodeIndex,
                                            "table_id": getNodeTapModelWithRelationPath[index][1]?.tableId,
                                            "table_name": getNodeTapModelWithRelationPath[index][1]?.tableName,
                                            "column_id":getNodeTapModelWithRelationPath[index][1]?.columnId,
                                            "column_name": getNodeTapModelWithRelationPath[index][1]?.columnName,
                                            "end_left_offset": {
                                              "dx": getNodeTapModelWithRelationPath[index][1]?.leftDotPosition.dx,
                                              "dy": getNodeTapModelWithRelationPath[index][1]?.leftDotPosition.dy,
                                            },
                                            "end_right_offset": {
                                              "dx": getNodeTapModelWithRelationPath[index][1]?.rightDotPosition.dx,
                                              "dy": getNodeTapModelWithRelationPath[index][1]?.rightDotPosition.dy,
                                            },
                                            "relation":'N:M'.toLowerCase()
                                          }
                                        },


                                      }
                                    };

                                    homeBloc.add(
                                      ArrowCreationEvent(
                                        params: nodeTapArrowMap,
                                        completer: completer,
                                      ),
                                    );
                                  }
                                  else{
                                    var dotPosition=dotPositionsNotifier.value[index];
                                    var dotPanEnd=dotPanEndNotifier.value[index];
                                    var firstDotPosition= dotPosition.first;
                                    var lastDotPosition= dotPosition.last;
                                    Map<String, dynamic> pullArrowMap = {
                                      "inputData":{
                                        "db_name":Constants.schemaDbName,
                                        "arrow_type": "pull",
                                        "action_type": "add", // add, delete
                                        "arrow":{
                                          "db_name":Constants.schemaDbName,
                                          "db_id":Constants.schemaDbId,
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
                                                "dx": firstDotPosition.offset.dx,
                                                "dy": firstDotPosition.offset.dy,
                                              },
                                              "relation":'N:M'.toLowerCase()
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
                                                "dx": lastDotPosition.offset.dx,
                                                "dy": lastDotPosition.offset.dy,
                                              },
                                              "relation":'N:M'.toLowerCase()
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
                                              "dx": dotPanEnd.leftDotPosition.dx,
                                              "dy": dotPanEnd.leftDotPosition.dy,
                                            },
                                            "right_dot_position":{
                                              "dx": dotPanEnd.leftDotPosition.dx,
                                              "dy": dotPanEnd.leftDotPosition.dy,
                                            },
                                            "relation":'N:M'.toLowerCase(),
                                            "first_table_id":dotPanEnd.firstTableId,
                                            "first_column_id":dotPanEnd.firstColumnId,
                                            "first_table_name":dotPanEnd.firstTableName,
                                            "first_column_name":dotPanEnd.firstColumnName,
                                          }
                                        },


                                      }
                                    };
                                    homeBloc.add(
                                      ArrowCreationEvent(
                                        params: pullArrowMap,
                                        completer: completer,
                                      ),
                                    );
                                  }

                                  bool status = await completer.future;
                                  if(status){
                                    BlocProvider.of<HomeBloc>(context).add(
                                      PathRelation(pathRelationShipModel:PathRelationShipModel(index, 'N:M', type), dbId: dbId??""),
                                    );
                                  }
                                  _hideTooltip();
                                },
                                child: _buildOption('N:M', hovered),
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
                                onDeleteTap: () async {
                                  if (type == "pullConnect") {
                                    final completer = Completer<bool>();
                                    var dotPosition=dotPositionsNotifier.value[index];
                                    var dotPanEnd=dotPanEndNotifier.value[index];
                                    var firstDotPosition= dotPosition.first;
                                    var lastDotPosition= dotPosition.last;
                                    Map<String, dynamic> pullArrowMap = {
                                      "inputData":{
                                        "db_name":Constants.schemaDbName,
                                        "arrow_type": "pull",
                                        "action_type": "add", // add, delete
                                        "arrow":{
                                          "db_name":Constants.schemaDbName,
                                          "db_id":Constants.schemaDbId,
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
                                                "dx": firstDotPosition.offset.dx,
                                                "dy": firstDotPosition.offset.dy,
                                              },
                                              "relation":firstDotPosition.relation.toLowerCase()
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
                                                "dx": lastDotPosition.offset.dx,
                                                "dy": lastDotPosition.offset.dy,
                                              },
                                              "relation":lastDotPosition.relation.toLowerCase()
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
                                              "dx": dotPanEnd.leftDotPosition.dx,
                                              "dy": dotPanEnd.leftDotPosition.dy,
                                            },
                                            "right_dot_position":{
                                              "dx": dotPanEnd.leftDotPosition.dx,
                                              "dy": dotPanEnd.leftDotPosition.dy,
                                            },
                                            "relation":dotPanEnd.relation.toLowerCase(),
                                            "first_table_id":dotPanEnd.firstTableId,
                                            "first_column_id":dotPanEnd.firstColumnId,
                                            "first_table_name":dotPanEnd.firstTableName,
                                            "first_column_name":dotPanEnd.firstColumnName,
                                          }
                                        },


                                      }
                                    };
                                    homeBloc.add(
                                      ArrowCreationEvent(
                                        params: pullArrowMap,
                                        completer: completer,
                                      ),
                                    );

                                    bool status = await completer.future;
                                    if(status){
                                      deletePullingArrow(index,dbId);
                                    }

                                  } else {
                                    final getNodeTapModelWithRelationPath = List<List<NodeTapModel?>>.from(homeState.nodeTapModelWithRelationPath ?? []);
                                    final completer = Completer<bool>();
                                    Map<String, dynamic> nodeTapArrowMap = {
                                      "inputData":{
                                        "db_name":Constants.schemaDbName,
                                        "arrow_type": "tap",
                                        "action_type": "delete", // add, delete
                                        "arrow":{
                                          "db_name":Constants.schemaDbName,
                                          "db_id":Constants.schemaDbId,
                                          "start_table":{
                                            "dot_type": getNodeTapModelWithRelationPath[index][0]?.dotType,
                                            "schema_index": getNodeTapModelWithRelationPath[index][0]?.schemaIndex,
                                            "node_index": getNodeTapModelWithRelationPath[index][0]?.nodeIndex,
                                            "table_id": getNodeTapModelWithRelationPath[index][0]?.tableId,
                                            "table_name": getNodeTapModelWithRelationPath[index][0]?.tableName,
                                            "column_id": getNodeTapModelWithRelationPath[index][0]?.columnId,
                                            "column_name": getNodeTapModelWithRelationPath[index][0]?.columnName,
                                            "start_left_offset": {
                                              "dx": getNodeTapModelWithRelationPath[index][0]?.leftDotPosition.dx,
                                              "dy": getNodeTapModelWithRelationPath[index][0]?.leftDotPosition.dy,
                                            },
                                            "start_right_offset": {
                                              "dx": getNodeTapModelWithRelationPath[index][0]?.rightDotPosition.dx,
                                              "dy": getNodeTapModelWithRelationPath[index][0]?.rightDotPosition.dy,
                                            },
                                            "relation": getNodeTapModelWithRelationPath[index][0]?.relation.toLowerCase(),
                                          },
                                          "end_table":{
                                            "dot_type": getNodeTapModelWithRelationPath[index][1]?.dotType,
                                            "schema_index": getNodeTapModelWithRelationPath[index][1]?.schemaIndex,
                                            "node_index": getNodeTapModelWithRelationPath[index][1]?.nodeIndex,
                                            "table_id": getNodeTapModelWithRelationPath[index][1]?.tableId,
                                            "table_name": getNodeTapModelWithRelationPath[index][1]?.tableName,
                                            "column_id":getNodeTapModelWithRelationPath[index][1]?.columnId,
                                            "column_name": getNodeTapModelWithRelationPath[index][1]?.columnName,
                                            "end_left_offset": {
                                              "dx": getNodeTapModelWithRelationPath[index][1]?.leftDotPosition.dx,
                                              "dy": getNodeTapModelWithRelationPath[index][1]?.leftDotPosition.dy,
                                            },
                                            "end_right_offset": {
                                              "dx": getNodeTapModelWithRelationPath[index][1]?.rightDotPosition.dx,
                                              "dy": getNodeTapModelWithRelationPath[index][1]?.rightDotPosition.dy,
                                            },
                                            "relation":getNodeTapModelWithRelationPath[index][1]?.relation.toLowerCase()
                                          }
                                        },


                                      }
                                    };

                                    homeBloc.add(
                                      ArrowCreationEvent(
                                        params: nodeTapArrowMap,
                                        completer: completer,
                                      ),
                                    );

                                    bool status = await completer.future;
                                    if(status){
                                      deleteTapArrow(index,dbId);
                                    }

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

  void _interactiveViewerAutoScroll(Offset globalPosition) {
    if (_autoScrollTimer?.isActive ?? false) return;

    _autoScrollTimer = Timer(const Duration(milliseconds: 16), () {
      final renderBox = context.findRenderObject() as RenderBox?;
      if (renderBox == null) return;

      final localPosition = renderBox.globalToLocal(globalPosition);
      final Size size = renderBox.size;

      final Matrix4 currentTransform = transformationController.value;
      final double currentX = currentTransform.storage[12];
      final double currentY = currentTransform.storage[13];

      double dx = 0.0;
      double dy = 0.0;

      if (localPosition.dx < edgeThreshold) {
        dx = scrollSpeed;
      } else if (localPosition.dx > size.width - edgeThreshold) {
        dx = -scrollSpeed;
      }

      if (localPosition.dy < edgeThreshold) {
        dy = scrollSpeed;
      } else if (localPosition.dy > size.height - edgeThreshold) {
        dy = -scrollSpeed;
      }

      //Stop autoscroll if already at/near origin and trying to scroll back
      const double epsilon = 1.0; // Threshold for "close to zero"

      if ((currentX.abs() < epsilon && dx > 0)) dx = 0;
      if ((currentY.abs() < epsilon && dy > 0)) dy = 0;

      if (dx != 0 || dy != 0) {
        final Matrix4 newMatrix = currentTransform.clone()..translate(dx, dy);
        transformationController.value = newMatrix;
        final updatedPositions = List<List<PositionDotTypeModel>>.from(dotPositionsNotifier.value);
        dotPositionsNotifier.value = updatedPositions;
        final updatedPanEndNotifier = List<DotPanEndModel?>.from(dotPanEndNotifier.value);
        dotPanEndNotifier.value = updatedPanEndNotifier;
      }
    });
  }

  void schemaDesignSave() {
    var homeState = homeBloc.state;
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
    homeBloc.add(DatabaseSchemaEvent(params: params));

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



}