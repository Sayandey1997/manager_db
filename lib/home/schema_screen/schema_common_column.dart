import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_diagram/constants/constants.dart';
import 'package:quick_diagram/home/bloc/home_bloc.dart';
import 'package:quick_diagram/home/bloc/home_event.dart';
import 'package:quick_diagram/home/bloc/home_state.dart';
import 'package:quick_diagram/home/schema_screen/model/hover_dot_model.dart';
import 'package:quick_diagram/home/editor_dashboard/dashboard/model/table_model_class.dart';
import 'package:quick_diagram/home/schema_screen/model/table_details_model.dart';
import 'package:quick_diagram/home/theme/data.dart';
import 'package:quick_diagram/r_widget/r_svgicon.dart';
import 'package:quick_diagram/r_widget/r_text.dart';


int endSchemaIndex = -1;
int endNodeIndex = -1;
Offset endLeftDotPosition = Offset.zero;
Offset endRightDotPosition = Offset.zero;

class SchemaCommonColumn extends StatefulWidget {
  final TableDetails? selectionSchemaTable;
  final int schemaIndex;
  final List<TableDetails>? allTable;
  final String? dbId;
  final Function({required Offset dotPosition,required String dotType,required int schemaIndex,required int nodeIndex,
    required String tableId,required String columnId,required String dbId, required String tableName, required String columnName}) onDotPanStart;
  final Function({required Offset dotPosition,required String dotType,required int schemaIndex,required int nodeIndex,
    required String tableId,required String columnId,required String dbId, required String tableName, required String columnName}) onDotPanUpdate;
  final Function({required String dotType,required  int schemaIndex,required  int nodeIndex,required Offset leftDotPosition,
    required Offset rightDotPosition,required  String tableId,required String columnId, required String firstTableId,
    required  String firstColumnId,required String dbId,required String tableName, required String columnName,
    required String firstTableName, required String firstColumnName}) onDotPanEnd;
  final Function({required String dotType, required int schemaIndex, required int nodeIndex,
    required Offset leftDotPosition, required Offset rightDotPosition, required String tableId,
    required String columnId, required String dbId,required String tableName, required String columnName}) onNodeTap;

  const SchemaCommonColumn({super.key, required this.selectionSchemaTable, required this.onDotPanUpdate,
    required this.schemaIndex, required this.onDotPanEnd, required this.onNodeTap, required this.onDotPanStart, required this.allTable, required this.dbId});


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
              state.selectedSchemaTableModel!.id == widget.selectionSchemaTable!.id;

          return InkWell(
            splashColor: ColorConstants.transparent,
            highlightColor: ColorConstants.transparent,
            hoverColor: ColorConstants.transparent,
            onTap: (){
              for(int i=0; i<widget.allTable!.length; i++){
                if(widget.allTable![i].columns!=null){
                  for(int j=0; j<widget.allTable![i].columns!.length; j++){
                    BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable("-1", widget.allTable![i]));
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
                      color: AppThemes.color3,
                      border: isSelected
                          ?
                      Border.all(
                        color: AppThemes.appBlueColor,
                        width: 2, // Border width
                      ): Border.all(
                        color: AppThemes.color8, // Border color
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
                                    color:ColorConstants.colorB310CA,
                                    //color: widget.selectionSchemaTable!.bg_color=="" || widget.selectionSchemaTable!.bg_color==null  ?ColorConstants.colorB310CA:hexToColor(widget.selectionSchemaTable!.bg_color.toString()),
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(4), // Top-left corner radius
                                      topRight: Radius.circular(4), // Top-right corner radius
                                    ),
                                    border: isSelected
                                        ? const Border(
                                        left: BorderSide(
                                          color: AppThemes.appBlueColor,
                                          width: 2.0,
                                        ),
                                        right: BorderSide(
                                          color:AppThemes.appBlueColor,
                                          width: 2.0,
                                        ),
                                        top: BorderSide(
                                          color: AppThemes.appBlueColor,
                                          width: 2.0,
                                        )
                                    )
                                        :
                                    Border(
                                        left: BorderSide(
                                          color: AppThemes.color8,
                                          width: 0.2,
                                        ),
                                        right: BorderSide(
                                          color: AppThemes.color8,
                                          width: 0.2,
                                        ),
                                        top: BorderSide(
                                          color: AppThemes.color8,
                                          width: 0.2,
                                        )
                                    )
                                ),
                                child:  Center(
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 10.0, right: 10.0, top:6.0,bottom: 6.0),
                                    child: RText(
                                      text: widget.selectionSchemaTable!.table_name??"",
                                      style: TextStyleTypography.typoNormalStyle16.copyWith(
                                        color: AppThemes.color9, // Custom text color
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
                                shrinkWrap: true,
                                itemCount: widget.selectionSchemaTable!.columns != null ? widget.selectionSchemaTable!.columns!.length : 0,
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
                                                  color: AppThemes.color8, // Custom icon color
                                                ),
                                                SizedBox(width: 10,),
                                                Expanded(
                                                  child: Padding(
                                                    padding: const EdgeInsets.only(bottom: 2.0),
                                                    child: RText(
                                                      text: widget.selectionSchemaTable!.columns![index].name??'',
                                                      style: TextStyleTypography.typoNormalStyle12.copyWith(
                                                        color: AppThemes.color8, // Custom text color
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
                            /*widget.selectionSchemaTable!.columns != null ? widget.selectionSchemaTable!.columns!.length>10?
                            Padding(
                              padding: const EdgeInsets.only(left: 3.0),
                              child: Container(
                                height: 35,
                                width: 196,
                                decoration: BoxDecoration(
                                    borderRadius: const BorderRadius.only(
                                      bottomLeft: Radius.circular(4), // Bottom-left corner radius
                                      bottomRight: Radius.circular(4), // Bottom-right corner radius
                                    ),

                                ),
                                child:  Center(
                                  child: RText(
                                    text: widget.selectionSchemaTable!.table_name??"",
                                    style: TextStyleTypography.typoNormalStyle16.copyWith(
                                      color: AppThemes.color9, // Custom text color
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ):
                            Container():
                            Container()*/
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
                              color:ColorConstants.colorB310CA,
                              //color: widget.selectionSchemaTable!.bg_color=="" || widget.selectionSchemaTable!.bg_color==null  ?ColorConstants.colorB310CA:hexToColor(widget.selectionSchemaTable!.bg_color.toString()),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(4), // Top-left corner radius
                                topRight: Radius.circular(4), // Top-right corner radius
                              ),
                              border: isSelected
                                  ? Border(
                                  left: BorderSide(
                                    color: AppThemes.appBlueColor,
                                    width: 2.0,
                                  ),
                                  right: const BorderSide(
                                    color: AppThemes.appBlueColor,
                                    width: 2.0,
                                  ),
                                  top: const BorderSide(
                                    color: AppThemes.appBlueColor,
                                    width: 2.0,
                                  )
                              )
                                  :
                              Border(
                                  left: BorderSide(
                                    color: AppThemes.color8,
                                    width: 0.2,
                                  ),
                                  right: BorderSide(
                                    color: AppThemes.color8,
                                    width: 0.2,
                                  ),
                                  top: BorderSide(
                                    color: AppThemes.color8,
                                    width: 0.2,
                                  )
                              )
                          ),
                          child:  Center(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 10.0, right: 10.0, top:6.0,bottom: 6.0),
                              child: RText(
                                text: widget.selectionSchemaTable!.table_name??"",
                                style: TextStyleTypography.typoNormalStyle16.copyWith(
                                  color: AppThemes.color9, // Custom text color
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
                          shrinkWrap: true,
                          itemCount: widget.selectionSchemaTable!.columns != null ? widget.selectionSchemaTable!.columns!.length : 0,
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
                                        isSelected || isHovered || (state.selectedRowId != null && state.selectedRowId == widget.selectionSchemaTable!.columns![index].id) ?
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
                                                widget.onDotPanStart(dotPosition:globalPosition,dotType:"left",schemaIndex: widget.schemaIndex,nodeIndex: index,
                                                    tableId: widget.selectionSchemaTable!.id??"",columnId: widget.selectionSchemaTable!.columns![index].id??"",
                                                    dbId: widget.dbId??"", tableName:widget.selectionSchemaTable!.table_name??"",columnName: widget.selectionSchemaTable!.columns![index].name??""
                                                );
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
                                                widget.onDotPanUpdate(dotPosition:globalPosition,dotType:"left",schemaIndex: widget.schemaIndex,nodeIndex: index,
                                                    tableId: widget.selectionSchemaTable!.id??"",columnId: widget.selectionSchemaTable!.columns![index].id??"",
                                                    dbId: widget.dbId??"", tableName:widget.selectionSchemaTable!.table_name??"",columnName: widget.selectionSchemaTable!.columns![index].name??"" );
                                              }
                                            }
                                          },
                                          onPanEnd: (details) {
                                            if (widget.onDotPanEnd != null && endSchemaIndex != -1) {
                                              widget.onDotPanEnd(
                                              dotType:"draw",
                                              schemaIndex:endSchemaIndex,
                                              nodeIndex:endNodeIndex,
                                              leftDotPosition:endLeftDotPosition,
                                              rightDotPosition:endRightDotPosition,
                                              tableId: widget.allTable![endSchemaIndex].id??"",
                                              columnId: widget.allTable![endSchemaIndex].columns![endNodeIndex].id??"",
                                              firstTableId: widget.selectionSchemaTable!.id??"",
                                              firstColumnId:widget.selectionSchemaTable!.columns![index].id??"",
                                              dbId:widget.dbId??"",
                                              tableName:  widget.allTable![endSchemaIndex].table_name??"",
                                              columnName: widget.allTable![endSchemaIndex].columns![endNodeIndex].name??"",
                                              firstTableName: widget.selectionSchemaTable!.table_name??"",
                                              firstColumnName: widget.selectionSchemaTable!.columns![index].name??"",
                                              );
                                            }else{
                                              widget.onDotPanEnd(
                                                dotType:"clear",
                                                schemaIndex:endSchemaIndex,
                                                nodeIndex:endNodeIndex,
                                                leftDotPosition:endLeftDotPosition,
                                                rightDotPosition:endRightDotPosition,
                                                tableId:widget.selectionSchemaTable!.id??"",
                                                columnId:widget.selectionSchemaTable!.columns![index].id??"",
                                                firstTableId: widget.selectionSchemaTable!.id??"",
                                                firstColumnId:widget.selectionSchemaTable!.columns![index].id??"",
                                                dbId:widget.dbId??"",
                                                tableName: widget.selectionSchemaTable!.table_name??"",
                                                columnName: widget.selectionSchemaTable!.columns![index].name??"",
                                                firstTableName: widget.selectionSchemaTable!.table_name??"",
                                                firstColumnName: widget.selectionSchemaTable!.columns![index].name??"",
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
                                                color: AppThemes.appBlueColor, // Use the same color as before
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
                                              BlocProvider.of<HomeBloc>(context).add(SelectBothColumnAndTable(widget.selectionSchemaTable!.columns![index].id, widget.selectionSchemaTable));
                                              final key = rowKeys[index];
                                              if (key != null && key.currentContext != null) {
                                                final renderBox = key.currentContext!.findRenderObject() as RenderBox;
                                                final offset = renderBox.localToGlobal(Offset.zero);
                                                widget.onNodeTap(dotType:"both",schemaIndex:widget.schemaIndex,nodeIndex:index,leftDotPosition:Offset(offset.dx,offset.dy),
                                                    rightDotPosition:Offset(offset.dx+202,offset.dy),tableId:widget.allTable![widget.schemaIndex].id??"",
                                                    columnId:widget.allTable![widget.schemaIndex].columns![index].id??"",dbId:widget.dbId??"",
                                                  tableName:widget.allTable![widget.schemaIndex].table_name??"", columnName:widget.allTable![widget.schemaIndex].columns![index].name??"");
                                              }
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: isHovered || (state.selectedRowId != null && state.selectedRowId == widget.selectionSchemaTable!.columns![index].id)?AppThemes.color7:ColorConstants.transparent,
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                              child: Row(
                                                children: [
                                                  RSVGIcon(
                                                    imageName: (widget.selectionSchemaTable != null &&
                                                        widget.selectionSchemaTable!.primaryKeys != null &&
                                                        widget.selectionSchemaTable!.columns != null &&
                                                        widget.selectionSchemaTable!.columns!.length > index &&
                                                        widget.selectionSchemaTable!.primaryKeys!.isNotEmpty &&
                                                        widget.selectionSchemaTable!.primaryKeys![0].columnName == widget.selectionSchemaTable!.columns![index].name )
                                                        ? "column_id_icon"
                                                        : "",
                                                    imagePath: "svg",
                                                    height: 24.0,
                                                    width: 24.0,
                                                    color: AppThemes.color8, // Custom icon color
                                                  ),
                                                  SizedBox(width: 10,),
                                                  Expanded(
                                                    child: Padding(
                                                      padding: const EdgeInsets.only(bottom: 2.0),
                                                      child: RText(
                                                        text: widget.selectionSchemaTable!.columns![index].name??"",
                                                        style: TextStyleTypography.typoNormalStyle12.copyWith(
                                                          color: AppThemes.color8, // Custom text color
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
                                        isSelected || isHovered || (state.selectedRowId != null && state.selectedRowId == widget.selectionSchemaTable!.columns![index].id)?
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
                                                widget.onDotPanUpdate(dotPosition:globalPosition,dotType: "right",schemaIndex: widget.schemaIndex,nodeIndex: index,
                                                    tableId: widget.selectionSchemaTable!.id??"",columnId: widget.selectionSchemaTable!.columns![index].id??"",
                                                    dbId: widget.dbId??"",tableName:widget.selectionSchemaTable!.table_name??"",columnName:widget.selectionSchemaTable!.columns![index].name??"");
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
                                                widget.onDotPanStart(dotPosition:globalPosition,dotType:"right",schemaIndex: widget.schemaIndex,nodeIndex: index,
                                                    tableId: widget.selectionSchemaTable!.id??"",columnId: widget.selectionSchemaTable!.columns![index].id??"",
                                                    dbId: widget.dbId??"",tableName:widget.selectionSchemaTable!.table_name??"",columnName:widget.selectionSchemaTable!.columns![index].name??""
                                                );
                                              }
                                            }
                                          },
                                          onPanEnd: (details) {
                                            if (widget.onDotPanEnd != null && endSchemaIndex != -1) {
                                              widget.onDotPanEnd(
                                                dotType:"draw",
                                                schemaIndex:endSchemaIndex,
                                                nodeIndex:endNodeIndex,
                                                leftDotPosition:endLeftDotPosition,
                                                rightDotPosition:endRightDotPosition,
                                                tableId:widget.allTable![endSchemaIndex].id??"",
                                                columnId:widget.allTable![endSchemaIndex].columns![endNodeIndex].id??"",
                                                firstTableId:widget.selectionSchemaTable!.id??"",
                                                firstColumnId:widget.selectionSchemaTable!.columns![index].id??"",
                                                dbId:widget.dbId??"",
                                                tableName: widget.allTable![endSchemaIndex].table_name??"",
                                                columnName: widget.allTable![endSchemaIndex].columns![endNodeIndex].name??"",
                                                firstTableName: widget.selectionSchemaTable!.table_name??"",
                                                firstColumnName: widget.selectionSchemaTable!.columns![index].name??"",
                                              );
                                            }else{
                                              widget.onDotPanEnd(
                                                dotType:"clear",
                                                schemaIndex:endSchemaIndex,
                                                nodeIndex:endNodeIndex,
                                                leftDotPosition:endLeftDotPosition,
                                                rightDotPosition:endRightDotPosition,
                                                tableId:widget.selectionSchemaTable!.id??"",
                                                columnId:widget.selectionSchemaTable!.columns![index].id??"",
                                                firstTableId:widget.selectionSchemaTable!.id??"",
                                                firstColumnId:widget.selectionSchemaTable!.columns![index].id??"",
                                                dbId:widget.dbId??"",
                                                tableName: widget.selectionSchemaTable!.table_name??"",
                                                columnName: widget.selectionSchemaTable!.columns![index].name??"",
                                                firstTableName: widget.selectionSchemaTable!.table_name??"",
                                                firstColumnName: widget.selectionSchemaTable!.columns![index].name??"",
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
                                                color: AppThemes.appBlueColor, // Use the same color as before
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
                      /*widget.selectionSchemaTable!.columns != null ? widget.selectionSchemaTable!.columns!.length>10?
                      Padding(
                        padding: const EdgeInsets.only(left: 3.0),
                        child: Container(
                          height: 35,
                          width: 196,
                          decoration: BoxDecoration(
                            //color:AppThemes.color5,
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(4), // Bottom-left corner radius
                              bottomRight: Radius.circular(4), // Bottom-right corner radius
                            ),
                          ),
                          child:  Center(
                            child: RText(
                              text: "Show More",
                              style: TextStyleTypography.typoNormalStyle16.copyWith(
                                color: AppThemes.color9, // Custom text color
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ):
                      Container():
                      Container()*/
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