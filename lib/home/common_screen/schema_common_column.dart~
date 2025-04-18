import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sql_manager/common_all/constants/constants.dart';
import 'package:sql_manager/modules/home/bloc/home_bloc.dart';
import 'package:sql_manager/modules/home/bloc/home_event.dart';
import 'package:sql_manager/modules/home/bloc/home_state.dart';
import 'package:sql_manager/modules/home/model/database_model.dart';
import 'package:sql_manager/modules/home/model/hover_dot_model.dart';
import 'package:sql_manager/modules/home/model/table_model_class.dart';
import 'package:sql_manager/modules/home/theme/data.dart';
import 'package:sql_manager/r_widget/r_svgicon.dart';
import 'package:sql_manager/r_widget/r_text.dart';

int endSchemaIndex = -1;
int endNodeIndex = -1;
Offset endLeftDotPosition = Offset.zero;
Offset endRightDotPosition = Offset.zero;

class SchemaCommonColumn extends StatefulWidget {
  final TableModelClass? selectionSchemaTable;
  final int schemaIndex;
  final List<TableModelClass>? allTable;
  final Function(Offset dotPosition, String dotType, int schemaIndex, int nodeIndex)? onDotPanStart;
  final Function(Offset dotPosition, String dotType, int schemaIndex, int nodeIndex, String tableId, String columnId)? onDotPanUpdate;
  final Function(String dotType, int schemaIndex, int nodeIndex, Offset leftDotPosition, Offset rightDotPosition, String tableId, String columnId,
      String firstTableId, String firstColumnId)? onDotPanEnd;
  final Function(String dotType, int schemaIndex, int nodeIndex, Offset leftDotPosition, Offset rightDotPosition, String tableId, String columnId)? onNodeTap;

  const SchemaCommonColumn({super.key, required this.selectionSchemaTable, this.onDotPanUpdate,
    required this.schemaIndex, this.onDotPanEnd, this.onNodeTap, this.onDotPanStart, required this.allTable});


  @override
  State<SchemaCommonColumn> createState() => _SchemaCommonColumnState();
}

class _SchemaCommonColumnState extends State<SchemaCommonColumn> {
  ValueNotifier<int?> hoveredIndex = ValueNotifier<int?>(null);
  final Map<int, GlobalKey> rowKeys = {};
  final Map<int, GlobalKey> leftDotRowKeys = {};
  final Map<int, GlobalKey> rightDotRowKeys = {};
  OverlayEntry? overlayColumnFilter;
  Offset mouseOffset = Offset.zero;

  final ValueNotifier<HoverDotModel?> hoverOffsetNotifier = ValueNotifier(null);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
        buildWhen: (previous, current) =>
        previous.selectedSchemaTableModel != current.selectedSchemaTableModel || previous.selectedRowId != current.selectedRowId,
        builder: (context,state) {
          bool isSelected = state.selectedSchemaTableModel != null &&
              widget.selectionSchemaTable != null &&
              state.selectedSchemaTableModel!.tableId == widget.selectionSchemaTable!.tableId;

          return InkWell(
            splashColor: ColorConstants.transparent,
            highlightColor: ColorConstants.transparent,
            hoverColor: ColorConstants.transparent,
            onTap: (){
              for(int i=0; i<widget.allTable!.length; i++){
                if(widget.allTable![i].columnModelClass!=null){
                  for(int j=0; j<widget.allTable![i].columnModelClass.length; j++){
                    BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(-1, widget.allTable![i]));
                  }
                }
              }
              BlocProvider.of<HomeBloc>(context).add(SelectTableEvent(selectedSchemaTableModel: widget.selectionSchemaTable));
            },
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 3.0),
                  child: Container(
                    width: 196,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      border: isSelected
                          ?
                      Border.all(
                        color: ColorConstants.information0, // Border color
                        width: 2, // Border width
                      ): Border.all(
                        color: ColorConstants.white15, // Border color
                        width: 0.2, // Border width
                      ),
                      borderRadius: BorderRadius.circular(4), // Optional rounded corners
                    ),
                    child: Visibility(
                      visible: false,
                      maintainSize: true,
                      maintainAnimation: true,
                      maintainState: true,
                      child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 3.0),
                              child: Container(
                                height: 45,
                                width: 196,
                                decoration: BoxDecoration(
                                    color: widget.selectionSchemaTable!.bg_color=="" || widget.selectionSchemaTable!.bg_color==null  ?ColorConstants.colorB310CA:hexToColor(widget.selectionSchemaTable!.bg_color.toString()),
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(4), // Top-left corner radius
                                      topRight: Radius.circular(4), // Top-right corner radius
                                    ),
                                    border: isSelected
                                        ? const Border(
                                        left: BorderSide(
                                          color: ColorConstants.information0,
                                          width: 2.0,
                                        ),
                                        right: BorderSide(
                                          color: ColorConstants.information0,
                                          width: 2.0,
                                        ),
                                        top: BorderSide(
                                          color: ColorConstants.information0,
                                          width: 2.0,
                                        )
                                    )
                                        :
                                    const Border(
                                        left: BorderSide(
                                          color: ColorConstants.white15,
                                          width: 0.2,
                                        ),
                                        right: BorderSide(
                                          color: ColorConstants.white15,
                                          width: 0.2,
                                        ),
                                        top: BorderSide(
                                          color: ColorConstants.white15,
                                          width: 0.2,
                                        )
                                    )
                                ),
                                child:  Center(
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 10.0, right: 10.0, top:6.0,bottom: 6.0),
                                    child: RText(
                                      text: widget.selectionSchemaTable!.tableName,
                                      style: TextStyleTypography.typoNormalStyle16.copyWith(
                                        color: ColorConstants.white15, // Custom text color
                                        fontWeight: FontWeight.w500,
                                        fontSize: 16,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              color: ColorConstants.transparent,
                              width: 202,
                              child: ListView.builder(
                                shrinkWrap: true, // Only takes up as much space as necessary
                                itemCount: widget.selectionSchemaTable!.columnModelClass.length,
                                itemBuilder: (context, index) {
                                  return Container(
                                    height: 36,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.only(right:4,top:4,bottom: 4.0),
                                          child:  Container(
                                            height: 8.0,
                                            width: 8.0,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle, // Makes it a dot
                                              color: ColorConstants.transparent, // Use the same color as before
                                            ),
                                          ),
                                        ),
                                        //SizedBox(width: 5,),
                                        Expanded(
                                          child:  Container(
                                            decoration: BoxDecoration(
                                              color: ColorConstants.transparent,
                                              borderRadius: BorderRadius.circular(4),
                                            ),
                                            child: Row(
                                              children: [
                                                RSVGIcon(
                                                  imageName: "",
                                                  imagePath: "svg",
                                                  height: 24.0,
                                                  width: 24.0,
                                                  color: ColorConstants.white13, // Custom icon color
                                                ),
                                                SizedBox(width: 10,),
                                                Expanded(
                                                  child: Padding(
                                                    padding: const EdgeInsets.only(bottom: 2.0),
                                                    child: RText(
                                                      text: widget.selectionSchemaTable!.columnModelClass[index].columnName,
                                                      style: TextStyleTypography.typoNormalStyle12.copyWith(
                                                        color: ColorConstants.white15, // Custom text color
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 12,
                                                      ),
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        //SizedBox(width: 5,),
                                        Container(
                                          padding: EdgeInsets.only(left:4,top:4,bottom: 4.0),
                                          child: Container(
                                            height: 8.0,
                                            width: 8.0,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle, // Makes it a dot
                                              color: ColorConstants.transparent, // Use the same color as before
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ]
                      ),
                    ),
                  ),
                ),
                Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 3.0),
                        child: Container(
                          height: 45,
                          width: 196,
                          decoration: BoxDecoration(
                              color: widget.selectionSchemaTable!.bg_color=="" || widget.selectionSchemaTable!.bg_color==null  ?ColorConstants.colorB310CA:hexToColor(widget.selectionSchemaTable!.bg_color.toString()),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(4), // Top-left corner radius
                                topRight: Radius.circular(4), // Top-right corner radius
                              ),
                              border: isSelected
                                  ? const Border(
                                  left: BorderSide(
                                    color: ColorConstants.information0,
                                    width: 2.0,
                                  ),
                                  right: BorderSide(
                                    color: ColorConstants.information0,
                                    width: 2.0,
                                  ),
                                  top: BorderSide(
                                    color: ColorConstants.information0,
                                    width: 2.0,
                                  )
                              )
                                  :
                              const Border(
                                  left: BorderSide(
                                    color: ColorConstants.white15,
                                    width: 0.2,
                                  ),
                                  right: BorderSide(
                                    color: ColorConstants.white15,
                                    width: 0.2,
                                  ),
                                  top: BorderSide(
                                    color: ColorConstants.white15,
                                    width: 0.2,
                                  )
                              )
                          ),
                          child:  Center(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 10.0, right: 10.0, top:6.0,bottom: 6.0),
                              child: RText(
                                text: widget.selectionSchemaTable!.tableName,
                                style: TextStyleTypography.typoNormalStyle16.copyWith(
                                  color: ColorConstants.white15, // Custom text color
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        color: ColorConstants.transparent,
                        width: 202,
                        child: ListView.builder(
                          physics: NeverScrollableScrollPhysics(),
                          shrinkWrap: true, // Only takes up as much space as necessary
                          itemCount: widget.selectionSchemaTable!.columnModelClass.length,
                          itemBuilder: (context, index) {
                            rowKeys[index] = GlobalKey();
                            leftDotRowKeys[index] = GlobalKey();
                            rightDotRowKeys[index] = GlobalKey();
                            return MouseRegion(
                              onEnter: (_) {
                                hoveredIndex.value = index;

                                // Get the row's global offset
                                final key = rowKeys[index];
                                if (key != null && key.currentContext != null) {
                                  final renderBox = key.currentContext!.findRenderObject() as RenderBox;
                                  final offset = renderBox.localToGlobal(Offset.zero);
                                  endSchemaIndex=widget.schemaIndex;
                                  endNodeIndex=index;
                                  endLeftDotPosition=Offset(offset.dx,offset.dy);
                                  endRightDotPosition=Offset(offset.dx+202,offset.dy);

                                }
                              },
                              onExit: (_){
                                hoveredIndex.value = null; // Reset hover index
                                endSchemaIndex = -1;
                                endNodeIndex = -1;
                                endLeftDotPosition = Offset.zero;
                                endRightDotPosition = Offset.zero;
                              },


                              child: ValueListenableBuilder<int?>(
                                valueListenable: hoveredIndex,
                                builder: (context, value, child) {
                                  bool isHovered = value == index;
                                  return Container(
                                    height: 36,
                                    child: Row(
                                      key: rowKeys[index],
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        isSelected || isHovered || (state.selectedRowId != null && state.selectedRowId == int.tryParse(widget.selectionSchemaTable!.columnModelClass[index].columnId)) ?
                                        GestureDetector(
                                          onPanStart: (details) {
                                            endSchemaIndex = -1;
                                            endNodeIndex = -1;
                                            endLeftDotPosition = Offset.zero;
                                            endRightDotPosition = Offset.zero;
                                            if(isSelected){
                                              if (widget.onDotPanStart != null) {
                                                // Get global position of the dot
                                                RenderBox renderBox = context.findRenderObject() as RenderBox;
                                                Offset globalPosition = renderBox.localToGlobal(details.localPosition);
                                                // Trigger the callback with the updated left position
                                                widget.onDotPanStart!(globalPosition,"left", widget.schemaIndex, index);
                                              }
                                            }
                                          },
                                          onPanUpdate: (details) {
                                            if(isSelected){
                                              if (widget.onDotPanUpdate != null) {
                                                // Get global position of the dot
                                                RenderBox renderBox = context.findRenderObject() as RenderBox;
                                                Offset globalPosition = renderBox.localToGlobal(details.localPosition);
                                                // Trigger the callback with the updated left position
                                                widget.onDotPanUpdate!(globalPosition,"left", widget.schemaIndex, index, widget.selectionSchemaTable!.tableId, widget.selectionSchemaTable!.columnModelClass[index].columnId);
                                              }
                                            }
                                          },
                                          onPanEnd: (details) {
                                            if (widget.onDotPanEnd != null && endSchemaIndex != -1) {
                                              widget.onDotPanEnd!(
                                                "draw",
                                                endSchemaIndex,
                                                endNodeIndex,
                                                endLeftDotPosition,
                                                endRightDotPosition,
                                                widget.allTable![endSchemaIndex].tableId,
                                                widget.allTable![endSchemaIndex].columnModelClass[endNodeIndex].columnId,
                                                widget.selectionSchemaTable!.tableId,
                                                widget.selectionSchemaTable!.columnModelClass[index].columnId
                                              );
                                            }else{
                                              widget.onDotPanEnd!(
                                                "clear",
                                                endSchemaIndex,
                                                endNodeIndex,
                                                endLeftDotPosition,
                                                endRightDotPosition,
                                                widget.selectionSchemaTable!.tableId,
                                                widget.selectionSchemaTable!.columnModelClass[index].columnId,
                                                widget.selectionSchemaTable!.tableId,
                                                widget.selectionSchemaTable!.columnModelClass[index].columnId
                                              );
                                            }
                                          },
                                          child: Container(
                                            padding: EdgeInsets.only(right:4,top:4,bottom: 4.0),
                                            child: Container(
                                              key: leftDotRowKeys[index],
                                              height: 8.0,
                                              width: 8.0,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle, // Makes it a dot
                                                color: ColorConstants.information0, // Use the same color as before
                                              ),
                                            )
                                          ),
                                        ):
                                        Container(
                                          padding: EdgeInsets.only(right:4,top:4,bottom: 4.0),
                                          child: Container(
                                            key: leftDotRowKeys[index],
                                            height: 8.0,
                                            width: 8.0,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle, // Makes it a dot
                                              color: ColorConstants.transparent, // Use the same color as before
                                            ),
                                          ),
                                        ),
                                        //SizedBox(width: 5,),

                                        Expanded(
                                          child:  GestureDetector(
                                            onTap: (){
                                              BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(int.tryParse(widget.selectionSchemaTable!.columnModelClass[index].columnId), widget.selectionSchemaTable));
                                              final key = rowKeys[index];
                                              if (key != null && key.currentContext != null) {
                                                final renderBox = key.currentContext!.findRenderObject() as RenderBox;
                                                final offset = renderBox.localToGlobal(Offset.zero);
                                                widget.onNodeTap!("both",widget.schemaIndex,index,Offset(offset.dx,offset.dy),Offset(offset.dx+202,offset.dy),widget.allTable![widget.schemaIndex].tableId,widget.allTable![widget.schemaIndex].columnModelClass[index].columnId);
                                              }
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: isHovered || (state.selectedRowId != null && state.selectedRowId == int.tryParse(widget.selectionSchemaTable!.columnModelClass[index].columnId))?Theme.of(context).colorScheme.surface:ColorConstants.transparent,
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                              child: Row(
                                                children: [
                                                  RSVGIcon(
                                                    imageName: "",
                                                    imagePath: "svg",
                                                    height: 24.0,
                                                    width: 24.0,
                                                    color: Theme.of(context).unselectedWidgetColor, // Custom icon color
                                                  ),
                                                  SizedBox(width: 10,),
                                                  Expanded(
                                                    child: Padding(
                                                      padding: const EdgeInsets.only(bottom: 2.0),
                                                      child: RText(
                                                        text: widget.selectionSchemaTable!.columnModelClass[index].columnName,
                                                        style: TextStyleTypography.typoNormalStyle12.copyWith(
                                                          color: Theme.of(context).unselectedWidgetColor, // Custom text color
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 12,
                                                        ),
                                                        overflow: TextOverflow.ellipsis,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),


                                        //SizedBox(width: 5,),
                                        isSelected || isHovered || (state.selectedRowId != null && state.selectedRowId == int.tryParse(widget.selectionSchemaTable!.columnModelClass[index].columnId))?
                                        GestureDetector(
                                          behavior: HitTestBehavior.opaque,
                                          dragStartBehavior: DragStartBehavior.down,
                                          onPanUpdate: (details) {
                                            if(isSelected){
                                              if (widget.onDotPanUpdate != null) {
                                                // Get global position of the dot
                                                RenderBox renderBox = context.findRenderObject() as RenderBox;
                                                Offset globalPosition = renderBox.localToGlobal(details.localPosition);
                                                // Trigger the callback with the updated right position
                                                widget.onDotPanUpdate!(globalPosition, "right", widget.schemaIndex, index, widget.selectionSchemaTable!.tableId, widget.selectionSchemaTable!.columnModelClass[index].columnId);
                                              }
                                            }
                                          },

                                          onPanStart: (details) {
                                            endSchemaIndex = -1;
                                            endNodeIndex = -1;
                                            endLeftDotPosition = Offset.zero;
                                            endRightDotPosition = Offset.zero;
                                            if(isSelected){
                                              if (widget.onDotPanStart != null) {
                                                // Get global position of the dot
                                                RenderBox renderBox = context.findRenderObject() as RenderBox;
                                                Offset globalPosition = renderBox.localToGlobal(details.localPosition);
                                                // Trigger the callback with the updated left position
                                                widget.onDotPanStart!(globalPosition,"right", widget.schemaIndex, index);
                                              }
                                            }
                                          },
                                          onPanEnd: (details) {
                                            if (widget.onDotPanEnd != null && endSchemaIndex != -1) {
                                              widget.onDotPanEnd!(
                                                "draw",
                                                endSchemaIndex,
                                                endNodeIndex,
                                                endLeftDotPosition,
                                                endRightDotPosition,
                                                widget.allTable![endSchemaIndex].tableId,
                                                widget.allTable![endSchemaIndex].columnModelClass[endNodeIndex].columnId,
                                                widget.selectionSchemaTable!.tableId,
                                                widget.selectionSchemaTable!.columnModelClass[index].columnId
                                              );
                                            }else{
                                              widget.onDotPanEnd!(
                                                "clear",
                                                endSchemaIndex,
                                                endNodeIndex,
                                                endLeftDotPosition,
                                                endRightDotPosition,
                                                widget.selectionSchemaTable!.tableId,
                                                widget.selectionSchemaTable!.columnModelClass[index].columnId,
                                                widget.selectionSchemaTable!.tableId,
                                                widget.selectionSchemaTable!.columnModelClass[index].columnId
                                              );
                                            }

                                          },
                                          child: Container(
                                            padding: EdgeInsets.only(left:4,top:4,bottom: 4.0),
                                            child: Container(
                                              key: rightDotRowKeys[index],
                                              height: 8.0,
                                              width: 8.0,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle, // Makes it a dot
                                                color: ColorConstants.information0, // Use the same color as before
                                              ),
                                            )
                                          ),
                                        ):Container(
                                          padding: EdgeInsets.only(left:4,top:4,bottom: 4.0),
                                          child: Container(
                                            key: rightDotRowKeys[index],
                                            height: 8.0,
                                            width: 8.0,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle, // Makes it a dot
                                              color: ColorConstants.transparent, // Use the same color as before
                                            ),
                                          )
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      ),
                    ]
                ),
              ],
            ),
          );
        }
    );
  }
  Color hexToColor(String hexCode) {
    return Color(int.parse(hexCode.replaceFirst('#', '0xFF')));
  }



}